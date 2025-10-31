#!/usr/bin/env bash
# File: guessinggame.sh
# This function prompts the user and validates the input
function get_guess {
    local guess_input=""

    # Loop until a valid integer is entered
    while true; do
        read -p "How many files are in the current directory? Enter your guess: " guess_input

        # Check if input is a non-negative integer
        if [[ "$guess_input" =~ ^[0-9]+$ ]]; then
            # Valid input, break the loop
            echo $guess_input
            return 0
        else
            # Invalid input
            echo "Invalid input. Please enter a number."
        fi
    done
}
# Get the actual number of files (files only, not directories)
# -maxdepth 1: limits find to the current directory
# -type f: selects only regular files
actual_files=$(find . -maxdepth 1 -type f | wc -l)
# Main game loop
echo "--- Welcome to the Guessing Game! ---"
echo ""
# Initialize guess to a value that won't match
guess=-1 
while [[ $guess -ne $actual_files ]]; do
    # Call the function to get and validate user input
    guess=$(get_guess)

    # The 'if' statement block to check the guess
    if [[ $guess -lt $actual_files ]]; then
        echo "Your guess ($guess) is too low. Try again."
        echo ""
    elif [[ $guess -gt $actual_files ]]; then
        echo "Your guess ($guess) is too high. Try again."
        echo ""
    fi
done
# Congratulation message
echo "Congratulations! You guessed correctly."
echo "There are $actual_files files in this directory."