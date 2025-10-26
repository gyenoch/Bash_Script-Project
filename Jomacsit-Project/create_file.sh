#!/bin/bash

# This Bash Script creates files by passing the name of the file as an argument
# It will also input in the new file the Shebang line, the Author, Date and Time the file was created
# When file is created successfully, it will open the file in your editor you are using
# You can change the name of the author to your name for personal usage

# Check if the correct number of arguments is provided
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

# Get the filename from the arguments
FILENAME=$1

# Define the author
AUTHOR="gyenoch"

# Get the current date and time
DATE=$(date "+%Y-%m-%d")
TIME=$(date "+%H:%M:%S")

# Check if the file already exists
if [ -f "$FILENAME" ]; then
    echo "File '$FILENAME' already exists. Ignoring creation."
else
    # Create the file and add the shebang, author, date created, and time created
    {
        echo "#!/bin/bash"
        echo ""
        echo "# Author: $AUTHOR"
        echo "# Date Created: $DATE"
        echo "# Time Created: $TIME"
    } > "$FILENAME"

    # Make the file executable
    chmod +x "$FILENAME"

    echo "File '$FILENAME' created successfully."
    code "$FILENAME"
fi
