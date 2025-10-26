#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-20

# Looping through numbers 1 .. 5
for i in {1..5}
do 
    echo "Looping ....."
    #echo $i
    if [ $i -eq 3 ];
    then
        echo "Breaking at i=$i"
        break
    fi
done