#!/bin/bash

count_files() {
    local count=$(ls -1 | wc -l)
    echo "$count"
}

prompt_user() {
    echo "How many files are in the current directory?"
    read -p "Please enter your guess: " user_guess
}

actual_files=$(count_files)

while true; do
    prompt_user

    if [ "$user_guess" -lt "$actual_files" ]; then
        echo "Your guess is too low. Please try again."
        echo "----------------------------------------"
    elif [ "$user_guess" -gt "$actual_files" ]; then
        echo "Your guess is too high. Please try again."
        echo "----------------------------------------"
    else
        echo "Congratulations! You guessed the correct number."
        break
    fi
done
