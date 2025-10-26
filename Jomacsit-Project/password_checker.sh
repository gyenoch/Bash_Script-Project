#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-23
# Time Created: 09:39:05

# List of real users who need to change their passwords
real_users=("enoch" "mic" "josh")

# Get the current date minus 90 days in seconds since epoch
two_days_ago=$(date -d '-90 days' +%s)
users=$(cut -d: -f1 /etc/passwd)

# Loop through each user
for user in $users; do
  # Check if the user is in the list of real users
  if [[ " ${real_users[@]} " =~ " ${user} " ]]; then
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

    # Compare the last password change date to 90 days ago
    if [ "$last_change_sec" -lt "$two_days_ago" ]; then
      # Print user information
      echo "User: $user"
      echo "Last password change: $last_change"
      echo "Prompting to change password on next login..."
      echo "-----------------------------"
      sleep 1
      echo

      # Force password change on next login
      sudo chage -d 0 "$user"
      echo "Done! $user will be asked to reset password at next login"
      sleep 1
      echo
    fi
  else
    #echo "User $user not found in the list of real users."
    continue
  fi
done

