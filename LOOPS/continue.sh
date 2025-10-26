#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-20

# Looping through numbers 1 .. 10
for i in {1..10}
do 
    echo "Looping ....."
    if [ $i -eq 3 ] || [ $i -eq 5 ];
    then
        echo "Skipping at i=$i"
        continue
    fi
    echo "i = $i"
done