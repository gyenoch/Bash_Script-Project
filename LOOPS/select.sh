#/bin/bash

PS3="Please enter your choice: " # Prompt string for select

options=("option 1" "option 2" "option 3" "Quit")

select opt in "${options[@]}";
do
    case $opt in
        "option 1")
            echo "You choose option 1"
            ;;
        "option 2")
            echo "You choose option 2"
            ;;
        "option 3")
            echo "You choose option 3"
            ;;
        "Quit")
            break
            ;;
        *)
            echo "Invalid option $REPLY"
            ;;
    esac
done