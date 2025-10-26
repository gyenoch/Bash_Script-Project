#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-20
# Time Created: 19:21:07

number_of_lines=$(wc -l < $1)
echo "The file has ${number_of_lines} lines."