#!/bin/bash


counter=0

while [ $counter -lt 5 ];
do
    echo "Looping......."
    echo "Value of counter is $counter."
    echo
    sleep 2
    counter=$(( $counter + 1 ))
    if [ $counter -eq 5 ];
    then
        echo "Looping Ends"
        sleep 2
        echo "Exiting"
        exit
    fi
done