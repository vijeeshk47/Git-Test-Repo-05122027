
#!/bin/bash

set -e

echo "Updating Ubuntu packages..."
sudo apt update -y

echo "Installing Git..."
sudo apt install git -y

echo "Installing Nginx..."
sudo apt install nginx -y

echo "Starting Nginx..."
sudo systemctl enable nginx
sudo systemctl start nginx

echo "Deploying Frozen Yogurt Shop website..."

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SITE_DIR="$SCRIPT_DIR/frozenyogurtshop"

if [ ! -f "$SITE_DIR/index.html" ]; then
    echo "ERROR: Website index.html not found!"
    exit 1
fi

sudo cp -r "$SITE_DIR"/* /var/www/html/

echo "Restarting Nginx..."
sudo systemctl restart nginx

echo "Checking Nginx..."
sudo systemctl is-active nginx

echo "Deployment completed successfully!"

