
#!/bin/bash

# Stop execution if a command fails
set -euo pipefail

# Find the project directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

# Website configuration
WEB_ROOT="/var/www/cloud-dashboard"
NGINX_CONFIG="/etc/nginx/sites-available/cloud-dashboard"

echo "Starting Linux server setup..."

# Update package information
echo "Updating Ubuntu packages..."
sudo apt-get update

# Install Nginx
echo "Installing Nginx..."
sudo apt-get install -y nginx

# Create website directory
echo "Creating website directory..."
sudo mkdir -p "$WEB_ROOT"

# Copy website files
echo "Deploying website..."
sudo cp "$PROJECT_DIR/website/index.html" "$WEB_ROOT/index.html"

# Install Nginx configuration
echo "Configuring Nginx..."
sudo cp "$PROJECT_DIR/nginx/nginx.conf" "$NGINX_CONFIG"

# Enable the custom Nginx configuration
sudo ln -sfn "$NGINX_CONFIG" /etc/nginx/sites-enabled/cloud-dashboard

# Disable the default Nginx website
sudo rm -f /etc/nginx/sites-enabled/default

# Validate Nginx configuration
echo "Testing Nginx configuration..."
sudo nginx -t

# Enable and start Nginx
echo "Starting Nginx..."
sudo systemctl enable nginx
sudo systemctl restart nginx

echo "-----------------------------------"
echo "Server setup completed successfully!"
echo "Website directory: $WEB_ROOT"
echo "Web server: Nginx"
echo "-----------------------------------"
