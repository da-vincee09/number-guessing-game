#!/bin/bash

# Use quiet psql so it doesn't print unwanted text
PSQL="psql --username=freecodecamp --dbname=number_guess --no-align --tuples-only -q -c"

# Ask for username
echo "Enter your username:"
read USERNAME

# Trim username to 22 characters
USERNAME=$(echo "$USERNAME" | cut -c1-22)

# Check if user exists
USER_INFO=$($PSQL "SELECT username,games_played,best_game FROM users WHERE username='$USERNAME';")

if [[ -z $USER_INFO ]]; then
  # New user
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  $PSQL "INSERT INTO users(username,games_played,best_game) VALUES('$USERNAME',0,NULL);"
  GAMES_PLAYED=0
  BEST_GAME=0
else
  # Returning user — parse the DB fields
  IFS="|" read DB_USERNAME GAMES_PLAYED BEST_GAME <<< "$USER_INFO"
  echo "Welcome back, $DB_USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# Generate secret number
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
GUESS_COUNT=0

echo "Guess the secret number between 1 and 1000:"

# Main guessing loop
while true; do
  read GUESS

  # Count every guess (including non‑integer)
  ((GUESS_COUNT++))

  # Validate integer input
  if ! [[ $GUESS =~ ^[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
    continue
  fi

  if (( GUESS < SECRET_NUMBER )); then
    echo "It's higher than that, guess again:"
  elif (( GUESS > SECRET_NUMBER )); then
    echo "It's lower than that, guess again:"
  else
    # Correct guess
    echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET_NUMBER. Nice job!"

    # Update stats in DB
    if [[ -z $USER_INFO ]]; then
      # First game
      NEW_GAMES=1
      NEW_BEST=$GUESS_COUNT
    else
      NEW_GAMES=$(( GAMES_PLAYED + 1 ))
      if [[ $BEST_GAME -eq 0 || $GUESS_COUNT -lt $BEST_GAME ]]; then
        NEW_BEST=$GUESS_COUNT
      else
        NEW_BEST=$BEST_GAME
      fi
    fi

    $PSQL "UPDATE users SET games_played=$NEW_GAMES,best_game=$NEW_BEST WHERE username='$USERNAME';"

    break
  fi
done