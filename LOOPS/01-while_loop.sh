#!/bin/bash


counter=1

while true;
do
    echo "Looping......."
    echo "Value of counter is $counter."
    echo
    sleep 2
    #counter=$(( $counter + 1 ))
    counter=$(( $counter * 2 ))
    if [ $counter -eq 64 ];
    then
        echo "Looping Ends"
        sleep 1
        echo "Exiting"
        exit
    fi
done