#!/bin/bash

read -sp "Enter your password: " password

if [[ -n ${password} ]];
then
    echo "Password invalid. Password length must be more than 8"
else
    echo "Password accepted"
fi