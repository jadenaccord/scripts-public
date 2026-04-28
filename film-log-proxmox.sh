#!/usr/bin/env bash
set -euo pipefail

apt update && apt install -y git

# check if GITHUB_TOKEN is set
if [[ -z "${GITHUB_TOKEN:-}" ]]; then
    echo "error: GITHUB_TOKEN not set" >&2
    exit 1
fi

git clone "https://x-access-token:$GITHUB_TOKEN@github.com/jadenaccord/film-log.git" /app
cd /app
chmod +x setup.sh
./setup.sh
