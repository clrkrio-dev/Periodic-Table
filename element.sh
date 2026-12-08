#!/bin/bash

PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only -c"

# Check for an argument
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

# Search database
ELEMENT=$($PSQL "SELECT elements.atomic_number, elements.name, elements.symbol, types.type, properties.atomic_mass, properties.melting_point_celsius, properties.boiling_point_celsius FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) WHERE elements.atomic_number::VARCHAR = '$1' OR elements.symbol = '$1' OR elements.name = '$1';")

# Check if element exists
if [[ -z $ELEMENT ]]
then
  echo "I could not find that element in the database."
  exit
fi

# Read database results
echo "$ELEMENT" | while IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING BOILING
do
  ATOMIC_NUMBER=$(echo $ATOMIC_NUMBER | xargs)
  NAME=$(echo $NAME | xargs)
  SYMBOL=$(echo $SYMBOL | xargs)
  TYPE=$(echo $TYPE | xargs)
  MASS=$(echo $MASS | xargs)
  MELTING=$(echo $MELTING | xargs)
  BOILING=$(echo $BOILING | xargs)

  echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
done
