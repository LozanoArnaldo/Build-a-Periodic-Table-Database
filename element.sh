#!/bin/bash

if [[ -z $1 ]]; then
  echo "Please provide an element as an argument."
  exit
fi

ELEMENT=$(psql -U freecodecamp -d periodic_table -t --no-align -c "
SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
FROM elements e
JOIN properties p ON e.atomic_number = p.atomic_number
JOIN types t ON p.type_id = t.type_id
WHERE e.atomic_number::text = '$1' OR e.symbol = '$1' OR e.name = '$1';
")

if [[ -z $ELEMENT ]]; then
  echo "I could not find that element in the database."
else
  IFS="|" read -r number name symbol type mass melt boil <<< "$ELEMENT"
  echo "The element with atomic number $number is $name ($symbol). It's a $type, with a mass of $mass amu. $name has a melting point of $melt celsius and a boiling point of $boil celsius."
fi