#!/usr/bin/env bash
set -euo pipefail
cd /var/www/unas/dspace/dspace-analitics

echo "==> git pull"
git pull --ff-only

echo "==> rebuild & up"
docker compose up -d --build

echo "==> estado"
docker compose ps
