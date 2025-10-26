#!/bin/bash

# Author: gyenoch

# Function to list files in the current directory
list_files() {
    echo -e "\nList of Files in the Current Directory:"
    ls
}

# Function to create a new directory
create_directory() {
    read -p "Enter the name of the new directory: " new_dir

    if [ -d "$new_dir" ]; then
            echo "Directory '$new_dir' already exist. Do you want to proceed? (y/n)"
            read confirm

            if [ "$confirm" != "y" ]; then
                    echo "Operation canceled."
                    exit 0
            else
                    mkdir -p "$new_dir"1
                    echo "Directory '$new_dir' created successfully."
            fi
    else
            mkdir "$new_dir"
            echo "Directory '$new_dir' created successfully."
    fi

}

# Function to display the current date and time
display_date_time() {
    current_datetime=$(date)
    echo "Current Date and Time: $current_datetime"
}

# Function to exit the script
exit_script() {
    echo "Exiting the script. Goodbye!"
    exit 0
}

# Main menu
while true; do
    echo -e "\nMenu Operations:"
    echo "1. List Files"
    echo "2. Create Directory"
    echo "3. Display Date and Time"
    echo "4. Quit"

    read -p "Enter your choice (1-4): " choice

    case $choice in
        1)
            list_files
            ;;
        2)
            create_directory
            ;;
        3)
            display_date_time
            ;;
        4)
            exit_script
            ;;
        *)
            echo "Invalid choice. Please enter a number between 1 and 4."
            ;;
    esac
done
