#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source /etc/os-release
[[ "$ID" == ubuntu && "$VERSION_ID" == 24.04 ]] || { echo "Expected Ubuntu 24.04"; exit 1; }
if ! command -v docker >/dev/null; then
  sudo apt-get update
  sudo apt-get install -y docker.io docker-compose-v2 curl
fi
sudo service docker start
sudo docker compose config -q
sudo docker compose up -d
sudo docker compose ps
for port in 8080 3001; do
  curl -fsS --retry 20 --retry-delay 3 --retry-all-errors "http://127.0.0.1:$port/" -o /dev/null
  echo "HTTP response received on $port"
done
