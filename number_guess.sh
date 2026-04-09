#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=guessing_game -t -c"

RANDOM_NUMBER=$((RANDOM % 1000 + 1 ))
# echo -e "\nThe number is: $RANDOM_NUMBER"

# Ask for username
echo -e "\nEnter your username:"
read USERNAME

# Search if user already played
USER_DATA=$($PSQL "SELECT games_played, best_game FROM users WHERE name = '$USERNAME';")
if [[ -z $USER_DATA ]]
then
  echo -e "\nWelcome, $USERNAME! It looks like this is your first time here."
else
  echo $USER_DATA | while read GAMES_PLAYED BAR BEST_GAME
  do
    echo -e "\nWelcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  done
fi

echo -e "\nGuess the secret number between 1 and 1000:"
GUESS_NUMBER=$(( 0 ))
echo $GUESS_NUMBER
while
do
  read GUESS
  GUESS_NUMBER=$(( 0 ))

  if [[ ! $GUESS =~ ^[0-9]+$ ]] # if not a number
  then
    echo -e "\nThat is not an integer, guess again:"
  else
    if [[ $GUESS -eq $RANDOM_NUMBER ]] # are equal
    then
      echo -e "You guessed it in <number_of_guesses> tries. The secret number was $RANDOM_NUMBER. Nice job!!"
    else
      if [[ $GUESS -gt $RANDOM_NUMBER ]]
      then
        echo -e "It's lower than that, guess again:"
      else
        echo -e "It's higher than that, guess again:"
    fi
  fi
done