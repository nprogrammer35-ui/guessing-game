#!/bin/bash

# Count regular files in the current directory, including hidden files
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Store the number of files to guess
correct_number=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Keep asking until the answer is correct
guess=""

while [ "$guess" != "$correct_number" ]; do
    read -r -p "Enter your guess: " guess

    # Validate the user's input
    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid positive number."
    elif [ "$guess" -lt "$correct_number" ]; then
        echo "Your guess is too low. Try again!"
    elif [ "$guess" -gt "$correct_number" ]; then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed the correct number!"
    fi
done

echo "Thank you for playing!"
