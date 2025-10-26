#!/bin/bash

# Author: gyenoch
# Date Modified: 1/03/2024

# Prompt for first name
read -p "Enter your first name: " fname
sleep 1s

# Prompt for last name
read -p "Enter your last name: " lname
sleep 1s

# Check the current time
current_hour=$(date +"%H")

# Greeting message base on time
if [ $current_hour -ge 5 -a $current_hour -lt 12 ];
then
        greeting="Good morning!"
elif [ $current_hour -ge 12 -a $current_hour -lt 18 ];
then
        greeting="Good afternoon!"
elif [ $current_hour -ge 18 -a $current_hour -lt 24 ];
then
        greeting="Good evening!"
else
        greeting="Good midnight!"
fi

# Output the greeting message
echo "$greeting, $fname $lname!"
sleep 1s
echo "Have a lovely day!"
