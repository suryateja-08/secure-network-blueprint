#!/bin/bash
# Update package lists
apt-get update -y
# Install NGINX web server
apt-get install -y nginx
# Start and enable NGINX service
systemctl start nginx
systemctl enable nginx