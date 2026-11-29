#!/bin/sh

set -eu

until rc alias set airbyte "$RUSTFS_ENDPOINT" "$RUSTFS_ACCESS_KEY" "$RUSTFS_SECRET_KEY" >/dev/null 2>&1; do
  sleep 2
done

for bucket in airbyte-bucket state-storage airbyte-dev-logs; do
  rc bucket create --ignore-existing "airbyte/$bucket"
done
