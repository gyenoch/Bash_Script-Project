#!/bin/bash

# Author: gyenoch

# Prompt user to enter integer
read -p "Please enter an integer: " num
sleep 2s


if [[ $num =~ ^[0-9]+$ ]];    # [[ "$num" =~ ^[0-9]+$ ]]
then
        # Modulo operator to check if the number is odd or even
        if [ $((num % 2)) == 0 ];   # [ $((num % 2)) -eq 0 ]
        then
                echo "The number you entered ($num) is an even number."
        else
                echo "The number you entered ($num) is an odd number."
        fi
else
        echo "Invalid input. Please enter a valid integer."
        echo "Exiting with 1"
        exit 1
fi
