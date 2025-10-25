#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

echo $($PSQL "TRUNCATE teams, games")

cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do

  if [[ $YEAR != year ]]
  then
  # get team_id
  TEAM_ID1=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
    # if not found
    if [[ -z $TEAM_ID1 ]]
    then
    # insert major + print new nicer sentece instead "INSERT 0 1"
    INSERT_WINNER_RESULT=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER')")
      if [[ $INSERT_WINNER_RESULT == "INSERT 0 1" ]]
      then
      echo "Inserted into teams, $WINNER"
      fi
    # get new major_id
    TEAM_ID1=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
    fi

   # get team_id
  TEAM_ID2=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
    # if not found
    if [[ -z $TEAM_ID2 ]]
    then
    # insert major + print new nicer sentece instead "INSERT 0 1"
    INSERT_OPPONENT_RESULT=$($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')")
      if [[ $INSERT_OPPONENT_RESULT == "INSERT 0 1" ]]
      then
      echo "Inserted into teams, $OPPONENT"
      fi
    # get new major_id
    TEAM_ID2=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
    fi





  fi 
done  

cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $YEAR != year ]]
  then
  # get team_id
  TEAM_ID1=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
  echo $TEAM_ID1
    # if not found
    if [[ -z $TEAM_ID1 ]]
    then
    # set to null
    TEAM_ID1=null
    fi

  TEAM_ID2=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
  echo $TEAM_ID2
    # if not found
    if [[ -z $TEAM_ID2 ]]
    then
    # set to null
    TEAM_ID2=null
    fi

  # insert games
  INSERT_GAMES_RESULT=$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES('$YEAR', '$ROUND', '$TEAM_ID1', '$TEAM_ID2', '$WINNER_GOALS', '$OPPONENT_GOALS')")
    if [[ $INSERT_GAMES_RESULT == "INSERT 0 1" ]]
    then
    echo "Inserted into games, $WINNER $OPPONENT"
    fi
  fi
done