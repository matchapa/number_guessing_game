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
  NEW_USER=$($PSQL "INSERT INTO users(name, games_played, best_game) VALUES ('$USERNAME', 0, 0)")
  GAMES_PLAYED=0
  BEST_GAME=0
else
  echo $USER_DATA | while read GAMES_PLAYED BAR BEST_GAME
  do
    echo -e "\nWelcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  done
fi

echo -e "\nGuess the secret number between 1 and 1000:"
GUESSES=0
while
do
  read GUESS

  if [[ ! $GUESS =~ ^[0-9]+$ ]] # if not a number
  then
    echo -e "\nThat is not an integer, guess again:"
  else
    (( GUESSES++ ))
    if [[ $GUESS -eq $RANDOM_NUMBER ]] # are equal
    then
      echo -e "You guessed it in $GUESSES tries. The secret number was $RANDOM_NUMBER. Nice job!!"
      (( GAMES_PLAYED++ ))
      if [[ $BEST_GAME -eq 0 || $BEST_GAME -gt $GUESSES]]
      then
        BEST_GAME=$GUESSES
      fi
      NEW_ENTRY=$($PSQL "UPDATE users SET games_played = $GAMES_PLAYED, best_game = $BEST_GAME ")
    else
      if [[ $GUESS -gt $RANDOM_NUMBER ]]
      then
        echo -e "It's lower than that, guess again:"
      else
        echo -e "It's higher than that, guess again:"
    fi
  fi
done