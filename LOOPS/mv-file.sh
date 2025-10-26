#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-20
# Time Created: 18:15:27

files="*.txt"

for file in ${files}
do
    mv ${file} Loop_Dir
done