#!/bin/bash
PSQL="psql -X --username=freecodecamp --dbname=periodic_table -t --no-align -c"


if [[ $1 ]]
then
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    WHERE="atomic_number = $1"
  else
    WHERE="name = '$1' or symbol = '$1'"
  fi
  FIND_INPUT="$($PSQL "select atomic_number, type, atomic_mass, melting_point_celsius, boiling_point_celsius, name, symbol from properties inner join elements using(atomic_number) inner join types using(type_id) where $WHERE")"
  if [[ -z $FIND_INPUT ]]
  then
    echo "I could not find that element in the database."
  else
    echo "$FIND_INPUT" | while IFS="|" read -r ATNUM TYPE MASS MPC BPC NAME SYM
    do
      echo "The element with atomic number $ATNUM is $NAME ($SYM). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MPC celsius and a boiling point of $BPC celsius."
    done
  fi
else
 echo "Please provide an element as an argument."
fi
