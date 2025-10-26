#!/bin/bash

letters=( "A""B""C""D""E" )

echo ${letters[0]}

b=${letters:0:2}
echo "${b}"

b=${letters::5}
echo "${b}"

b=${letters:3}
echo "${b}"

numbers=( "1""2""3""4""5" )
x=${numbers:0:3}
echo "$x"

my_arrays=( "Enoch" "Jessie" "Giovani" "Chris" "Shirley" )
a=${my_arrays:0:5}
echo "${a}"

# Select the first two elements using slicing
first_two_elements=("${my_arrays[@]:0:2}")

# Print the first two elements
echo "${first_two_elements[@]}"

# Select the first two elements using slicing
first_two_elements=("${my_arrays[@]:0:3}")

# Print the first two elements
echo "The first two elements are: ${first_two_elements[@]}"