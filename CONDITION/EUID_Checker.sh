#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-19

if (( $EUID == 0 )); then
    echo "Please do not run as root"
    exit
fi