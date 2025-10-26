#!/bin/bash


fname="Enoch"

if [[ -v ${fname} ]];
then
    echo "Variable is set"
else 
    echo "Variable do not exist"
fi