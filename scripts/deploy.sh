#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
site_dir="/srv/www/lchserver.com"
caddy_source="$repo_dir/deploy/Caddyfile"
caddy_target="/etc/caddy/Caddyfile"

sudo install -d -o deus -g caddy -m 0750 "$site_dir"
sudo install -o deus -g caddy -m 0644 "$repo_dir/site/index.html" "$site_dir/index.html"
sudo install -o root -g caddy -m 0640 "$caddy_source" "$caddy_target"
sudo caddy validate --config "$caddy_target" --adapter caddyfile
sudo systemctl reload caddy

printf 'Deployed: https://lchserver.com\n'
