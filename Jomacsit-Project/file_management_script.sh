#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-22
# Time Created: 10:58:41
# Description: Requirements: 1. File Management Script:
               # Write a script to move files on a server not accessed 
               # in the last 90 days to an "archives" folder, ignoring .sh files.

current_date=$(date +%Y-%m-%d)
search_dir="/home/ubuntu/"
backup_dir="${search_dir}/backup"
backup_name="back_up_${current_date}.tar.gz"
backup_path="${search_dir}/${backup_name}"

# Check if Directory exist and Create
if [ ! -d "$backup_dir" ]; 
then
    echo "Creating Directory $backup_dir now ..."
    mkdir -p "$backup_dir"
else
    echo "Directory $backup_dir already exists."
fi


# Find files not accessed in the last 90 days, excluding .sh files
files=$(find ${search_dir} -type f -atime -2 ! -name "*.sh" ! -path "*/.*")

# Loop through each file
for file in $files; do
  # Perform actions on each file
  echo "Moving ${file}"
  mv ${file} ${backup_dir}
  echo
done

# Compress Backup Files
tar -czvf  ${backup_path} -C ${search_dir} "backup" >> /dev/null

# Remove backup directory if compression successful
if [ $? -eq 0 ];
then
    rm -rf ${backup_dir}
    echo "Compression was successful"
else
    echo "Compression wasn't successful" >&2 
    exit
fi

echo "Files were archived successfully"