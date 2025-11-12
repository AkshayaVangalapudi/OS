#!/usr/bin/env bash
# ----------------------------------------------------
# Title: Guessing Game Project
# Description: A simple Bash program that asks the user
#              to guess how many files are in the current directory.
# Author: [Your Name]
# ----------------------------------------------------

function guess_files {
    # Get the count of files in the current directory
    local count=$(ls -1 | wc -l)
    local guess=0

    echo "-------------------------------------------"
    echo " Welcome to the Guessing Game! "
    echo "-------------------------------------------"
    echo "Can you guess how many files are in the current directory?"

    # Loop until user guesses correctly
    while true
    do
        read -p "Enter your guess: " guess

        # Check if input is a valid number
        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "⚠  Please enter a valid number."
            continue
        fi

        if [[ $guess -lt $count ]]; then
            echo "📉 Too low! Try again."
        elif [[ $guess -gt $count ]]; then
            echo "📈 Too high! Try again."
        else
            echo "🎉 Congratulations! You guessed it right!"
            echo "✅ There are $count files in this directory."
            break
        fi
    done
}

# Run the function
guess_files
