#!/bin/bash


# create filename
touch $1.sh

# Make filename executable
chmod u+x $1.sh

# input "#!/bin/bash" in filename
echo "#!/bin/bash" > $1.sh
echo
echo "Author: Gyenoch" >> $1.sh
echo "Date Modified:  `date`" >> $1.sh

echo "File $1.sh created"
