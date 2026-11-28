#!/usr/bin/env bash
# One-time setup of the SpyFall backend on this home server. Run with: sudo bash deploy/setup.sh
set -euo pipefail
cd "$(dirname "$0")/.."
REPO_DIR="$(pwd)"
RUN_USER="${RUN_USER:-$(stat -c %U .)}"

echo "==> Installing Node.js"
command -v node >/dev/null || apt-get install -y nodejs npm

echo "==> Installing dependencies"
sudo -u "$RUN_USER" npm ci --omit=dev

echo "==> Installing systemd service"
sed -e "s#^User=.*#User=$RUN_USER#" -e "s#^Group=.*#Group=$RUN_USER#" \
    -e "s#^WorkingDirectory=.*#WorkingDirectory=$REPO_DIR#" \
    deploy/spyfall.service > /etc/systemd/system/spyfall.service
systemctl daemon-reload
systemctl enable --now spyfall
systemctl restart spyfall

echo "==> Adding Caddy site"
if ! grep -q "spyfall-api.dannyoppenheimer.com" /etc/caddy/Caddyfile; then
	cp /etc/caddy/Caddyfile "/etc/caddy/Caddyfile.bak.$(date +%s)"
	printf '\n' >> /etc/caddy/Caddyfile
	cat deploy/Caddyfile.spyfall >> /etc/caddy/Caddyfile
fi
caddy validate --config /etc/caddy/Caddyfile --adapter caddyfile
systemctl reload caddy

sleep 2
systemctl --no-pager status spyfall | head -5
curl -fsS -o /dev/null -w "local backend: HTTP %{http_code}\n" http://127.0.0.1:3000/
