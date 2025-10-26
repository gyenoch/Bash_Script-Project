#!/bin/bash

read -p "Enter your firstname: " fname
read -sp "Enter your password: " password

if [ ${#password} -lt 8 ];
then
    echo "Password must be 8 or more. Please enter a valid password"
else
    echo "Your Password is accepted"
fi