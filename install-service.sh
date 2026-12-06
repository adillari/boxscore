#!/usr/bin/env bash
# Installs boxscore as a systemd service that starts on boot. Run from the repo: sudo bash install-service.sh
# Safe to re-run: after a git pull it rebuilds and restarts; the database is kept.
set -eu

DIR="$(cd "$(dirname "$0")" && pwd)"
DOCKER="$(command -v docker)" || { echo "docker not found" >&2; exit 1; }
"$DOCKER" compose version >/dev/null || { echo "docker compose plugin not found" >&2; exit 1; }

sed -e "s|__DIR__|$DIR|g" \
    -e "s|__DOCKER__|$DOCKER|g" \
    "$DIR/systemd/boxscore.service" > /etc/systemd/system/boxscore.service

systemctl daemon-reload
systemctl enable boxscore
systemctl restart boxscore

echo "boxscore running on 127.0.0.1:8080"
