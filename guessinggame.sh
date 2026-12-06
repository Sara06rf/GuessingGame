#!/bin/bash

# Function to count files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Get the number of files
total_files=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Keep asking until the answer is correct
while true
do
    echo -n "Enter your guess: "
    read guess

    # Check if input is a valid number
    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid positive number."

    # Check if the guess is too low
    elif (( 10#$guess < total_files ))
    then
        echo "Too low! Try again."

    # Check if the guess is too high
    elif (( 10#$guess > total_files ))
    then
        echo "Too high! Try again."

    # Correct answer
    else
        echo "Congratulations! You guessed correctly!"
        break
    fi
done

