#! /bin/bash

# Update Ubuntu package lists
sudo apt-get update -y

# Upgrade installed packages
sudo apt-get upgrade -y

# Install Apache HTTP Server
sudo apt-get install apache2 -y

# Enable Apache to start automatically on boot
sudo systemctl enable apache2

# Start Apache
sudo systemctl start apache2

# Create the website homepage
echo "<h1>Welcome to Teflon Don's world, We will make it, believe that!</h1>" | sudo tee /var/www/html/index.html

# Verify Apache is running
sudo systemctl status apache2 --no-pager
