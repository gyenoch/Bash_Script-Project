#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-20

# Looping through numbers 1 .. 10
for i in {1..10}
do 
    echo "Looping ....."
    if [ $i -eq 4 ];
    then
        echo
        echo "Skipping number $i"
        echo
        continue
    fi

    if [ $i -eq 7 ];
    then
        echo "Breaking at i = $i"
        break
    fi
    echo "i = $i"
    echo
done