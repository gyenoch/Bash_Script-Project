#!/bin/bash

# Variable Declaration
PACKAGE="apache2 wget unzip"
SVC="apache2"
URL="https://www.tooplate.com/zip-templates/2098_health.zip"
ART_NAME="2098_health"
TEMPDIR="/temp/webfiles"

# Update System
echo "#########################################"
echo "Updating System"
echo "#########################################"
sudo apt update -y > /dev/null
sudo apt upgrade -y > /dev/null
echo

# Installing Dependencies
echo "#########################################"
echo "Installing packages"
echo "#########################################"
sudo apt install $PACKAGE -y > /dev/null
#sudo yum $PACKAGE -y > /dev/null
echo

# Start and Enable Service
echo "#########################################"
echo "Starting and Enabling Services"
echo "#########################################"
sudo systemctl start $SVC
sudo systemctl enable $SVC
echo

# Creating Temp Directory
echo "#########################################"
echo "Starting Artifact Deployment"
echo "#########################################"
mkdir -p $TEMPDIR
cd $TEMPDIR
echo

wget $URL > /dev/null
unzip $ART_NAME.zip > /dev/null
sudo cp -r $ART_NAME/* /var/www/html
echo

# Bounce Service
echo "#########################################"
echo "Restarting Services"
echo "#########################################"
sudo systemctl restart $SVC
echo

# Clean Up
echo "#########################################"
echo "Removing Temporary Files"
echo "#########################################"
rm -rf $TEMPDIR
echo

# Check Service Status
echo "#########################################"
ls /var/www/html
sudo systemctl status $SVC
echo "#########################################"
