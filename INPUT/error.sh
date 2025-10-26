#!/bin/bash

package=""
install="sudo apt install"

read -p "What package would you like to install: " package

$install $package

if [[ $? -eq 0 ]];
then
    echo "Package Installation Successfull"
else
    echo "Package Installation Failed"
fi