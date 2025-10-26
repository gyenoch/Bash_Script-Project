#!/bin/bash

read -p "Please enter your filename: " filename



# create filename
touch ${filename}.sh

# Make filename executable
chmod u+x ${filename}.sh

# input "#!/bin/bash" in filename
echo "#!/bin/bash" > ${filename}.sh

echo "File ${filename}.sh created"