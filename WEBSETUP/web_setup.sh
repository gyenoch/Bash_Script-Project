#!/bin/bash

# Installing Dependencies
echo "#########################################"
echo "Installing packages"
echo "#########################################"
sudo apt install wget unzip nginx -y > /dev/null
# sudo yum install wget unzip httpd -y > /dev/null
echo

# Start and Enable Service
echo "#########################################"
echo "Starting and Enabling Services"
echo "#########################################"
sudo systemctl start httpd
sudo systemctl enable httpd
echo

# Creating Temp Directory
echo "#########################################"
echo "Starting Artifact Deployment"
echo "#########################################"
mkdir -p /tmp/webfiles
cd /tmp/webfiles
echo

webfiles <url> > /dev/null
unzip <folder>.zip > /dev/null
sudo cp -r <folder>/* /var/www/html
echo

# Bounce Service
echo "#########################################"
echo "Restarting Services"
echo "#########################################"
sudo systemctl restart httpd
echo

# Clean Up
echo "#########################################"
echo "Removing Temporary Files"
echo "#########################################"
rm -rf /tmp/webfiles
echo

# Check Service Status
echo "#########################################"
sudo systemctl status httpd
ls /var/www/html
echo "#########################################"
