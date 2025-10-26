#!/bin/bash

# Author: gyenoch

# function to prompt user for input
function ask_integer() {
read -p "Enter first number: " num1
sleep 1s

read -p "Enter second number: " num2
}

ask_integer

# Function to calculate and output result
function result() {
        sum=$((num1 + num2))
        echo "The sum of $num1 and $num2 is: $sum"
}

# Check if inputs are valid integers
if [[ $num1 =~ ^[0-9]+$ && $num2 =~ ^[0-9]+$ ]];
then
        result
else
        echo "Invalid input. Please enter valid integers!"
        ask_integer
        result
fi

