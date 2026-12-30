#!/bin/sh
# Copies /old to /new once. Used when moving an app to a new volume.
set -e

if [ -f /new/.migrated ]; then
  echo "Already migrated, skipping"
  exit 0
fi

echo "Copying /old to /new"
cp -a /old/. /new/
touch /new/.migrated
echo "Done"
