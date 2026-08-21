#!/bin/bash
# REQUIRES ACCESS TO CLUSTER
# For use with sealed-secrets
# Run this in a directory with a sealed-secret.yaml 
# Type in file name yaml of sealed secret
# Runs the key across every single sealed secret in the cluster 
# If sucessful it returns a decrypted.yaml which is a JSON encoded in base 64
# You can then answer if you want that converted to a environment file

confirmation() {
    if [[ "$answer" == "y" ]]; then
        echo "Continuing..."
        printf "\n"
    elif [[ "$answer" == "n" ]]; then
        echo "Exiting script."
        exit 0
    else
        echo "Invalid input. Please type y or n."
        exit 1
    fi
}

read -p "Do you want to decrypt *-sealed-secret.yaml? (y/n): " answer
confirmation

read -p "Type in name of yaml file that has sealed-secret (must include extension): " filename
sealed_file_name=$filename

read -p "You typed in '$sealed_file_name' is that correct? (y/n): " answer
confirmation

for key in $(kubectl get secrets -n kube-system -l sealedsecrets.bitnami.com/sealed-secrets-key -o jsonpath='{.items[*].metadata.name}'); do
    echo "Testing key: $key..."
    if kubeseal --recovery-unseal --recovery-private-key <(kubectl get secret -n kube-system "$key" -o yaml) < $sealed_file_name > decrypted.yaml 2>/dev/null; then
        echo "SUCCESS! Decrypted using key: $key"
        echo The decrypted output is located in decrypted.yaml
        printf "\n"
        break
    else
        echo "Key $key failed."
    fi
done

read -p "Do you want to convert decrypted.yaml into env file? (y/n): " answer
confirmation

echo Converting decrypted.yaml into secrets.env
kubectl patch -f decrypted.yaml -p '{"spec":{}}' --dry-run=client -o json | \
jq -r '.data | to_entries | .[] | "\(.key)=\(.value | @base64d)"' > secrets.env

echo Environment file created as 'secrets.env'!
echo Exiting...
