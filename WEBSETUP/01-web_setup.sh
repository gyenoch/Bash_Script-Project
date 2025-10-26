#!/bin$SVC

# Variable Declaration
PACKAGE="httpd wget unzip"
SVC="httpd"
# URL="https://www.tooplate.com/zip-templates/2098_health.zip"
# ART_NAME="2098_health"
TEMPDIR="/temp/webfiles"

# Installing Dependencies
echo "#########################################"
echo "Installing packages"
echo "#########################################"
# sudo apt install wget unzip nginx -y > /dev/null
sudo yum $PACKAGE -y > /dev/null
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

wget $1 > /dev/null
unzip $2.zip > /dev/null
sudo cp -r $2/* /var/www/html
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
sudo systemctl status $SVC
ls /var/www/html
echo "#########################################"
