#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-19

counter=1
until [ $counter -eq 10 ]
do
   echo $counter
   ((counter++))
done

echo ALL DONE!