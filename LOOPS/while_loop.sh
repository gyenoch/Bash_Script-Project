#!/bin/bash
#
var=1

while [ $var -le 10 ]
do 
	echo $var
	var=$(( $var +1 ))
	sleep 0.5
done


while [ -f ~/testfile ]
do
	echo "The test file exit"
done

echo "The file no longer exits. Exiting..."

