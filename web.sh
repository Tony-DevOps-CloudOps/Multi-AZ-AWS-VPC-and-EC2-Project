#!/bin/bash

# Update Amazon Linux packages
sudo dnf update -y

# Install Apache HTTP Server
sudo dnf install httpd -y

# Enable Apache to start automatically on boot
sudo systemctl enable httpd

# Start Apache
sudo systemctl start httpd

# Create the website homepage
echo "<h1>Welcome to Teflon Don's world!</h1>" | sudo tee /var/www/html/index.html

# Verify Apache is running
sudo systemctl status httpd --no-pager
