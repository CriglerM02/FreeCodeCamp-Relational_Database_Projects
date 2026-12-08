#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# script that generates random numbers for users to guess

login (){
  if [[ $1 ]]
  then
    echo -e "\n$1"
  fi

  # prompt for username
  echo -e "Enter your username:"
  read -n 22 USERNAME

  # get user
  USER=$($PSQL "SELECT username,games_played,best_score FROM users WHERE username='$USERNAME'")
  # if doesn't exist
  if [[ -z $USER ]]
  then
    # attempt insert
    NEW_USER=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")

    # if insert fails, re-prompt username
    # if [[ $NEW_USER != "INSERT 0 1" ]]
    # then
    #   login "Username invalid, please enter a username with a maximum of 22 characters"
    # fi
    
    # new user message
    game_start "\nWelcome, $USERNAME! It looks like this is your first time here." $USERNAME
  else
    # returning user message
    PLAYED=$($PSQL "SELECT games_played FROM users WHERE username='$USERNAME'")
    BEST=$($PSQL "SELECT best_score FROM users WHERE username='$USERNAME'")
    
    game_start "\nWelcome back, $USERNAME! You have played $PLAYED games, and your best game took $BEST guesses." $USERNAME
    
  fi
}

game_start() {
  echo -e $1

  # generate number
  NUMBER=$((1 + $RANDOM % 1000))

  # get user
  PLAYER=$2

  # pass user and generated number to loop
  game_loop $PLAYER $NUMBER
}

game_loop() {
  # game info
  if [[ $3 ]]
  then
    SCORE=$3
  else
    SCORE=0
  fi
  NUMBER=$2
  
  # player info
  PLAYER=$1
  
  # make guess
  echo -e "\nGuess the secret number between 1 and 1000: " 
  read GUESS 
  
  # if not number
  if [[ $GUESS =~ [^0-9]+ ]]
  then
    echo -e "\nThat is not an integer, guess again: "
    game_loop $PLAYER $NUMBER
  elif [[ $GUESS -ne $NUMBER ]]
  then
    # high/low hint
  if [[ $GUESS -gt $NUMBER ]]
  then
    echo -e "\nIt's lower than that, guess again:"
    game_loop $PLAYER $NUMBER $(($SCORE+1))
  elif [[ $GUESS -lt $NUMBER ]]
  then
      echo -e "\nIt's higher than that, guess again:"
      game_loop $PLAYER $NUMBER $(($SCORE+1))
    fi
  else
    echo -e "\nYou guessed it in $SCORE tries. The secret number was $NUMBER. Nice job!"
    # update games played and best score
    
    # Get games played
    PLAYED=$($PSQL "SELECT games_played FROM users WHERE username='$1'")
    # increment
    PLAYED=$(( $PLAYED + 1 ))
    # get best score
    BEST=$($PSQL "SELECT best_score FROM users WHERE username='$1'")
    # if highscore
    if [[ $SCORE -lt $BEST || $BEST -eq 0 ]]
    then
      # update table
      SCORE_UPDATE=$($PSQL "UPDATE users SET best_score=$SCORE, games_played=$PLAYED WHERE username='$1'")
    else
      SCORE_UPDATE=$($PSQL "UPDATE users SET games_played=$PLAYED WHERE username='$1'")
    fi
    
  fi

}

login
