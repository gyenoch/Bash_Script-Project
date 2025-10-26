#!/bin/bash


num1=300

if [ ! $num1 -eq 200 ]; then
	echo "The condition is true"
else
	echo "condition is false"
fi

if [ -f ~/Documents/Automobile.txt ]; then
	echo "file exit"
else
	echo "file does not exit"
fi

if [ -d ~/myfolder ]; then
        echo "Directory exit"
else
        echo "Directory not exit"
fi


command=htop

if command -v $command  
then
	echo "$command is available"
else
	echo "$command is NOT available, installing it... "
	sudo apt update && sudo pt install -y $command
fi

$command
