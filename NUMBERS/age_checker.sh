#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-19

read -p "Please enter your age: " age

if [[ $age -lt 5 ]];
then 
    echo "You are an infant"
elif [[ $age -lt 10 ]];
then
    echo "You are a child"
elif [[ $age -lt 20 ]];
then
    echo "You are a teenager"
else
    echo "You are a full grown person"
fi