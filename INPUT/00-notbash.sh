#!/bin/bash

read -p "Enter your firstname: " fname

until [ -n "$fname" ];
do
    echo "Enter your First name. It can not be empty"
    read -p "Enter your firstname: " fname
done

echo "Your first name is $fname"

read -sp "Enter your password: " password

until [ "${#password}" -ge 8 ];
do
    echo "Password must be 8 or more. Please enter a valid password"
    read -sp "Enter your password: " password
done

echo -n "Your Password is accepted"

