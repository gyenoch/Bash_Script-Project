#!/bin/bash

# Author: gyenoch


# Function to perform addition
add() {
    # Prompt the user for two numbers
    read -p "Enter the first number: "  num1
    read -p "Enter the second number: " num2
    sleep 1

    result=$(echo "$num1 + $num2" | bc)
    echo "Result: $result"
}

# Function to perform subtraction
subtract() {
    # Prompt the user for two numbers
    read -p "Enter the first number: "  num1
    read -p "Enter the second number: " num2
    sleep 1

    result=$(echo "$num1 - $num2" | bc)
    echo "Result: $result"
}

# Function to perform multiplication
multiply() {
    # Prompt the user for two numbers
    read -p "Enter the first number: "  num1
    read -p "Enter the second number: " num2
    sleep 1

    result=$(echo "$num1 * $num2" | bc)
    echo "Result: $result"
}

# Function to perform division
divide() {
    # Prompt the user for two numbers
    read -p "Enter the first number: "  num1
    read -p "Enter the second number: " num2
    sleep 1

    if [ "$num2" -eq 0 ]; then
        echo "Error: Cannot divide by zero."
    else
        result=$(echo "scale=2; $num1 / $num2" | bc)
        echo "Result: $result"
    fi
}

# Main script
while true; do
        echo "Welcome to the Calculator Script!"
        echo -e "\nOperations Menu"
        echo "1. Add"
        echo "2. Subtract"
        echo "3. Mutiply"
        echo "4. Divide"
        echo "5. Quit"

        # Prompt the user for the operation
        read -p "Choose an operation (1 - 5): " operation
        sleep 1


        # Perform the selected operation
        case $operation in
                1)
                        add
                        ;;
                2)
                        subtract
                        ;;
                3)
                        multiply
                        ;;
                4)
                        divide
                        ;;
                5)
                        echo "Exiting the script. Goodbye!"
                        exit 0
                        ;;
                *)
                        echo "Invalid operation. Please choose from 1 - 5."
                        ;;
        esac
done

