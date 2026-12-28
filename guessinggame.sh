#!/usr/bin/env bash
# Guess the number of files in the current directory

count_files() {
    ls -p | grep -v / | wc -l
}

answer=$(count_files)

echo "Welcome to the guessing game!"
echo "How many files are in the current directory?"

while true
do
    read -r -p "Enter your guess: " guess || exit 1

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Please enter a whole number."
    elif (( 10#$guess < answer ))
    then
        echo "Too low. Try again."
    elif (( 10#$guess > answer ))
    then
        echo "Too high. Try again."
    else
        echo "Congratulations, you guessed it!"
        break
    fi
done
