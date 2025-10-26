#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-20
# Time Created: 19:23:37

file_owner=$(ls -l $1 | awk '{print $3}')
echo "The file is owned by $file_owner"