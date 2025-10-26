#!/bin/bash

# Check if the correct number of arguments are provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <filename> <author>"
    exit 1
fi

# Get the filename and author from the arguments
FILENAME=$1
AUTHOR=$2

# Get the current date
DATE=$(date "+%Y-%m-%d")

# Create the file and add the shebang, author, and date created
{
    echo "#!/bin/bash"
    echo "# Author: $AUTHOR"
    echo "# Date Created: $DATE"
} > "$FILENAME"

# Make the file executable
chmod +x "$FILENAME"

echo "File '$FILENAME' created successfully."
