#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-19

#Check if the script is ran by root
SYSTEM_USER_NAME=$(id -un)
if [[ "${SYSTEM_USER_NAME}" == 'root'  ]]
then
    echo 'You are running the script as root'
    exit 1
else
    echo "You are not running the script as root"
fi