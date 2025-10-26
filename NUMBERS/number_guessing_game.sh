#!/bin/bash

# Author: gyenoch

# Generate a random number between 1 and 10
random_num=$(( (RANDOM % 10) + 1 ))


# Function to provide feedback on the user's guess
function feedback() {
        if [ $1 -eq $random_num ];
        then
                echo "Congratulations! You guessed the correct number: $random_num"
        elif [ $1 -lt $random_num ];
        then
                echo "Number too low. Try again please"
        else
                echo "Number too high. Try again please"
        fi
}


# Main loop
while true; do
        # Prompt the user to guess the number
        read -p "Please guess the number (Enter between 1 and 10): " guess


        # Check if the input is a valid number
        if [[ "$guess" =~ ^[0-9]+$ ]];
        then
                feedback $guess


                # Check if the guess is correct
                if [ $guess -eq $random_num ];
                then
                        break  # Exit loop if the guess is correct
                fi

        else
                echo "Invalid input. Please enter a valid number."
        fi
done
