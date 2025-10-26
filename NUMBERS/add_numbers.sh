#!/bin/bash

# Author: gyenoch

read -p "Enter first number: " num1
sleep 1s

read -p "Enter second number: " num2

# Check if input are numbers
if [[ $num1 =~ ^[0-9]+$ && $num2 =~ ^[0-9]+$ ]];
then
        sum=$((num1 + num2))
        echo "$sum"
else
        echo "Invalid input. Please enter valid numbers!"
fi
