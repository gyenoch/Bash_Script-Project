#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-23
# Time Created: 10:05:23

# Get the current date minus two days in seconds since epoch
two_days_ago=$(date -d '-2 days' +%s)

users=$(cut -d: -f1 /etc/passwd)

# Loop through each user
for user in $users; do
  # Get the last password change date
  last_change=$(sudo chage -l "$user" | grep "Last password change" | awk -F": " '{print $2}')

  # Skip users with no recorded password change date
  if [ -z "$last_change" ]; then
    continue
  fi

  # Convert the last password change date to seconds since epoch
  last_change_sec=$(date -d "$last_change" +%s 2>/dev/null)

  # Skip if the date conversion fails
  if [ $? -ne 0 ]; then
    continue
  fi

  # Compare the last password change date to two days ago
  if [ "$last_change_sec" -lt "$two_days_ago" ]; then
    echo "User: $user"
    echo "Last password change: $last_change"
    echo "-----------------------------"
  fi
done
