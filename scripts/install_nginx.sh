#!/bin/bash
set -e

echo "Updating package index and installing Nginx..."
apt-get update -y
apt-get install -y nginx

echo "Ensuring web root directory exists..."
mkdir -p /usr/share/nginx/html

echo "Ensuring Nginx points to /usr/share/nginx/html..."
if [ -f /etc/nginx/sites-available/default ]; then
  sed -i 's|root /var/www/html;|root /usr/share/nginx/html;|g' /etc/nginx/sites-available/default
fi

systemctl enable nginx
echo "BeforeInstall (install_nginx.sh) completed successfully."
