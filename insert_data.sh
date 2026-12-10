#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

$PSQL "TRUNCATE TABLE games, teams RESTART IDENTITY;"

declare -A TEAM_IDS

while IFS="," read -r year round winner opponent winner_goals opponent_goals
do
  if [[ $year != "year" ]]
  then
    for team in "$winner" "$opponent"
    do
      if [[ -z ${TEAM_IDS[$team]+x} ]]
      then
        team_id=$($PSQL "SELECT team_id FROM teams WHERE name='$team'")
        if [[ -z $team_id ]]
        then
          $PSQL "INSERT INTO teams(name) VALUES('$team')" > /dev/null
          team_id=$($PSQL "SELECT team_id FROM teams WHERE name='$team'")
        fi
        TEAM_IDS[$team]=$team_id
      fi
    done

    winner_id=${TEAM_IDS[$winner]}
    opponent_id=${TEAM_IDS[$opponent]}
    $PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($year, '$round', $winner_id, $opponent_id, $winner_goals, $opponent_goals)" > /dev/null
  fi
done < games.csv
