#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ $1 ]]
  then
  if [[ ! $1 =~ ^[0-9]+$ ]]
    then
    ELEMENT_VALUES=$($PSQL "SELECT atomic_number, atomic_mass, melting_point_celsius, boiling_point_celsius, symbol, name, type FROM properties JOIN elements USING(atomic_number) JOIN types USING(type_id) WHERE elements.name LIKE '$1' OR elements.symbol LIKE '$1' ORDER BY atomic_number LIMIT 1")
    else
    ELEMENT_VALUES=$($PSQL "SELECT atomic_number, atomic_mass, melting_point_celsius, boiling_point_celsius, symbol, name, type FROM properties JOIN elements USING(atomic_number) JOIN types USING(type_id) WHERE elements.atomic_number = $1")
  fi
  if [[ -z $ELEMENT_VALUES ]]
    then
      echo "I could not find that element in the database."
    else
    echo "$ELEMENT_VALUES" | while IFS=\| read ATOMIC_NUM ATOMIC_MASS MP_CELSIUS BP_CELSIUS SYMBOL NAME TYPE
    do
      echo "The element with atomic number $ATOMIC_NUM is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MP_CELSIUS celsius and a boiling point of $BP_CELSIUS celsius."
    done
    fi
  else
  echo "Please provide an element as an argument."
fi