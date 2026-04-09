#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=guessing_game -t --no-align -c"

RANDOM_NUMBER=$((RANDOM % 1000 + 1 ))
echo -e "\nThe number is: $RANDOM_NUMBER"

echo -e "\nEnter your username:"
read USERNAME

USER=$($PSQL "SELECT * FROM users WHERE username = '$USERNAME';")
if [[ -z $USER ]]
then
  echo -e "\nWelcome, $USERNAME! It looks like this is your first time here."
else
  echo -e "\nWelcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

echo -e "\nGuess the secret number between 1 and 1000:"
while
do
  read GUESS

  if [[ ! $GUESS =~ ^[0-9]+$ ]] # if not a number
  then
    echo -e "\nThat is not an integer, guess again:"
  else
    if [[ $GUESS -eq $RANDOM_NUMBER ]] # are equal
    then
      echo -e "You win!"
    else
      if [[ $GUESS -gt $RANDOM_NUMBER ]]
      then
        echo -e "It's lower than that, guess again:"
      else
        echo -e "It's higher than that, guess again:"
    fi
  fi
done