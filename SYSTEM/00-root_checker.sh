#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-19

admin=${USERNAME}

read -p "Please enter your username: " username
echo
sleep 2

# Check if the username provided is the admin

if [[ "${username}" != "${admin}" ]] || [[ $EUID != 0 ]] ; then
    echo "You are not the admin or root user, but please be safe!"
else
    echo "You are the admin user! This could be very destructive!"
fi