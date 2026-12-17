#!/bin/bash
set -e

echo "Setting proper permissions on deployed web files..."
chmod -R 755 /usr/share/nginx/html

echo "Validating Nginx configuration..."
nginx -t

echo "Restarting Nginx service..."
systemctl restart nginx

echo "AfterInstall (restart_nginx.sh) completed successfully."
