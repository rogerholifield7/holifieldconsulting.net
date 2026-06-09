#!/usr/bin/env bash
# Deploy Holifield Consulting website to webserver
# Usage: ./deploy.sh [user@host]
#
# Default: roger@192.168.86.25
# Requires: sshpass (for password auth), or SSH key access

set -euo pipefail

TARGET="${1:-roger@192.168.86.25}"
HOST=$(echo "$TARGET" | cut -d@ -f2)
SITE_DIR="/var/www/holifieldconsulting.net"
NGINX_CONF="holifieldconsulting.net.conf"

echo "==> Deploying to $TARGET"

# Upload files
echo "==> Uploading index.html..."
scp -o ConnectTimeout=10 index.html "${TARGET}:/tmp/index.html"

echo "==> Uploading nginx config..."
scp -o ConnectTimeout=10 "nginx/${NGINX_CONF}" "${TARGET}:/tmp/${NGINX_CONF}"

# Remote setup
echo "==> Configuring server..."
ssh -o ConnectTimeout=10 "$TARGET" << 'REMOTE'
    set -e

    # Create web root
    sudo mkdir -p /var/www/holifieldconsulting.net

    # Deploy site
    sudo cp /tmp/index.html /var/www/holifieldconsulting.net/
    sudo chown -R www-data:www-data /var/www/holifieldconsulting.net
    sudo chmod 644 /var/www/holifieldconsulting.net/index.html

    # Deploy nginx config
    sudo cp /tmp/holifieldconsulting.net.conf /etc/nginx/sites-available/
    sudo ln -sf /etc/nginx/sites-available/holifieldconsulting.net /etc/nginx/sites-enabled/

    # Test and reload
    sudo nginx -t
    sudo systemctl reload nginx

    echo "==> Deployment complete!"
    echo "==> Site: http://holifieldconsulting.net"
REMOTE
