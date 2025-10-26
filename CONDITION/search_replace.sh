#!/bin/bash

# Author: gyenoch

# Check if the correct number of arguments is provided
if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <filename> <search_word> <replacement_word>"
    exit 1
fi

# Assign arguments to variables
filename="$1"
search_word="$2"
replacement_word="$3"

# Check if the file exists
if [ ! -f "$filename" ]; then
    echo "Error: File '$filename' not found."
    exit 1
fi

# Perform search and replace
sed -i "s/$search_word/$replacement_word/g" "$filename"

echo "Search and replace completed successfully."

