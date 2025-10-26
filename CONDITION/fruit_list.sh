#!/bin/bash

# Author: gyenoch


# Declare an array of favorite fruits
fruits=("Soursop" "Gauva" "Pineapple" "Pomegranate" "Papaye")


# Function to output the current list of fruits
list_fruits() {
    echo "Current List of Fruits: ${fruits[@]}"
}

# Function to add a new fruit to the array
add_fruit() {
    read -p "Enter the name of the new fruit: " new_fruit

    if [[ " ${fruits[@]} " =~ " $new_fruit " ]]; then
            echo "$new_fruit is already in the list. Please enter a new fruit"
    else
            fruits+=("$new_fruit")
            echo "New fruit '$new_fruit' has been added to the list successfully."
            echo "Current List of Fruits: ${fruits[@]}"
    fi

}

# Function to remove a fruit from the array
remove_fruit() {
    read -p "Enter the name of the fruit to remove: " remove_fruit
    if [[ " ${fruits[@]} " =~ " $remove_fruit " ]]; then
        fruits=("${fruits[@]/$remove_fruit}")
        echo "Fruit '$remove_fruit' removed successfully."
        echo "Current List of Fruits: ${fruits[@]}"

    else
        echo "Fruit '$remove_fruit' not found in the list!!"
        sleep 1
        echo "Please try again"
    fi
}

# Main menu
while true; do
    echo -e "\nArray Operations Menu:"
    echo "1. Display Fruits"
    echo "2. Add a New Fruit"
    echo "3. Remove a Fruit"
    echo "4. Quit"

    read -p "Enter your choice (1-4): " choice

    case $choice in
        1)
            list_fruits
            ;;
        2)
            add_fruit
            ;;
        3)
            remove_fruit
            ;;
        4)
            echo "I hope you enjoyed the game. Goodbye!"
            exit 0
            ;;
        *)
            echo "Invalid choice. Please enter a number between 1 and 4."
            ;;
    esac
done

