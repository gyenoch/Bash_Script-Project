#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-20
# Time Created: 19:18:31

if [[ $(whoami) == "root" ]]; then
      echo "You are the root user."
else
      echo "You are not the root user."
fi