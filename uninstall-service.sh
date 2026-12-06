#!/usr/bin/env bash
# Removes the boxscore systemd service. Stops the containers but keeps their data.
# To delete the data as well, run `docker compose down -v` afterwards.
set -eu

systemctl disable --now boxscore 2>/dev/null || true
rm -f /etc/systemd/system/boxscore.service
systemctl daemon-reload

echo "boxscore service removed"
