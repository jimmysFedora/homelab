#!/usr/bin/env bash
# Restore the docker-compose Gitea (prx-demo) into the k8s Helm release.
#
# Inputs, made on the docker host (see docker-compose/gitea/compose.yaml):
#   docker exec gitea-db-1 sh -c 'pg_dump -U "$POSTGRES_USER" -d "$POSTGRES_DB" -Fc' > gitea-db.dump
#   sudo tar --numeric-owner -cpzf gitea-files.tar.gz -C /mnt/docker-nfs/volumes/gitea-data data config
#
# Usage: scripts/gitea-restore.sh gitea-db.dump gitea-files.tar.gz
set -euo pipefail

DUMP=${1:?usage: $0 <gitea-db.dump> <gitea-files.tar.gz>}
FILES=${2:?usage: $0 <gitea-db.dump> <gitea-files.tar.gz>}
NS=default
APP_DIR=$(cd "$(dirname "$0")/.." && pwd)/apps/production/gitea
CHART=oci://docker.gitea.com/charts/gitea
CHART_VERSION=12.7.0

[[ -f $DUMP && -f $FILES ]] || { echo "input file missing"; exit 1; }
if helm status gitea -n "$NS" >/dev/null 2>&1; then
  echo "helm release 'gitea' already exists in $NS; tear it down first"; exit 1
fi

echo "==> CNPG cluster + sealed secrets"
kubectl apply -n "$NS" -f "$APP_DIR/cluster.yaml" -f "$APP_DIR/gitea-secrets-sealed-secret.yaml"
for _ in $(seq 30); do kubectl -n "$NS" get secret gitea-secrets >/dev/null 2>&1 && break; sleep 2; done
kubectl -n "$NS" get secret gitea-secrets >/dev/null
kubectl -n "$NS" wait --for=condition=Ready cluster.postgresql.cnpg.io/gitea-postgres --timeout=300s
PRIMARY=$(kubectl -n "$NS" get cluster.postgresql.cnpg.io gitea-postgres -o jsonpath='{.status.currentPrimary}')

echo "==> Restoring database into $PRIMARY"
# connect as postgres via local socket, create everything as the `gitea` owner;
# single transaction so a failure leaves an empty DB to retry against
kubectl -n "$NS" exec -i "$PRIMARY" -c postgres -- \
  pg_restore -d gitea --no-owner --role=gitea --single-transaction --exit-on-error < "$DUMP"
echo -n "repositories in DB: "
kubectl -n "$NS" exec "$PRIMARY" -c postgres -- psql -d gitea -tAc 'select count(*) from repository'

# the old Flux-managed SSH route (infrastructure/traefik) blocks helm from creating
# the chart's extraDeploy IngressRouteTCP of the same name
if kubectl -n "$NS" get ingressroutetcp gitea-ssh >/dev/null 2>&1 && \
   [[ -z $(kubectl -n "$NS" get ingressroutetcp gitea-ssh -o jsonpath='{.metadata.labels.app\.kubernetes\.io/managed-by}') ]]; then
  echo "==> Removing old IngressRouteTCP gitea-ssh (-> docker host)"
  kubectl -n "$NS" delete ingressroutetcp gitea-ssh
fi

echo "==> Helm install with 0 replicas (creates the PVC, Gitea stays down)"
helm install gitea "$CHART" --version "$CHART_VERSION" -n "$NS" \
  -f "$APP_DIR/values.yaml" --set replicaCount=0 --wait

echo "==> Copying files into gitea-shared-storage"
kubectl -n "$NS" apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: gitea-restore
spec:
  restartPolicy: Never
  containers:
    - name: restore
      image: debian:trixie-slim
      command: ["sleep", "infinity"]
      envFrom:
        - secretRef:
            name: gitea-secrets
      volumeMounts:
        - name: data
          mountPath: /data
  volumes:
    - name: data
      persistentVolumeClaim:
        claimName: gitea-shared-storage
EOF
kubectl -n "$NS" wait --for=condition=Ready pod/gitea-restore --timeout=300s

kubectl -n "$NS" exec -i gitea-restore -- bash -euo pipefail -c '
  if ls -A /data | grep -qv "^lost+found$"; then echo "PVC not empty, refusing"; exit 1; fi
  mkdir -p /restore
  tar --numeric-owner -xpzf - -C /restore
' < "$FILES"

kubectl -n "$NS" exec gitea-restore -- bash -euo pipefail -c '
  shopt -s dotglob
  # rootless /var/lib/gitea maps 1:1 onto the chart'\''s /data
  mv /restore/data/* /data/
  # rootless GITEA_CUSTOM=/var/lib/gitea/custom, chart uses /data/gitea
  mkdir -p /data/gitea/conf
  if [ -d /data/custom ]; then cp -a /data/custom/. /data/gitea/; fi
  # keep prod app.ini (everything except the secrets set from gitea-secrets below)
  cp -p /restore/config/app.ini /data/gitea/conf/app.ini
  sed -i "s#/var/lib/gitea#/data#g" /data/gitea/conf/app.ini
  # the chart ignores injected secrets once app.ini exists, so make app.ini match the
  # sealed gitea-secrets (rotated SECRET_KEY; prod ran with an empty one = public default)
  setkey() { # section key value
    if sed -n "/^\\[$1\\]/,/^\\[/p" /data/gitea/conf/app.ini | grep -qE "^$2 *="; then
      sed -i "/^\\[$1\\]/,/^\\[/ s|^$2 *=.*|$2 = $3|" /data/gitea/conf/app.ini
    else
      sed -i "/^\\[$1\\]/a $2 = $3" /data/gitea/conf/app.ini
    fi
  }
  setkey security SECRET_KEY "$GITEA__SECURITY__SECRET_KEY"
  setkey security INTERNAL_TOKEN "$GITEA__SECURITY__INTERNAL_TOKEN"
  setkey oauth2 JWT_SECRET "$GITEA__OAUTH2__JWT_SECRET"
  setkey server LFS_JWT_SECRET "$GITEA__SERVER__LFS_JWT_SECRET"
  chown -R 1000:1000 /data
  rm -rf /restore
  echo "secrets set in app.ini: $(grep -cE "^(SECRET_KEY|INTERNAL_TOKEN|JWT_SECRET|LFS_JWT_SECRET) *= *[^ ]" /data/gitea/conf/app.ini)/4"
  echo "repo owners on disk: $(ls /data/git/repositories | tr "\n" " ")"
'
kubectl -n "$NS" delete pod gitea-restore --wait

echo "==> Starting Gitea"
helm upgrade gitea "$CHART" --version "$CHART_VERSION" -n "$NS" \
  -f "$APP_DIR/values.yaml" --wait --timeout 10m
kubectl -n "$NS" get pods -l app.kubernetes.io/instance=gitea
echo "done: $(grep -m1 'ROOT_URL' "$APP_DIR/values.yaml" | awk '{print $2}')"
