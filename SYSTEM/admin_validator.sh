#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-19

admin=${USERNAME}

read -p "Please enter your username: " username
echo
sleep 2
# Check if the username provided is the admin

if [[ "${username}" == "${admin}" ]] ; then
    echo "You are the admin user!"
else
    echo "You are NOT the admin user!"
fi