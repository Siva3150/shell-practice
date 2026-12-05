#!/bin/bash 

# everything in shell is considerd as string
NUMBER1=100
NUMBER2=200
NAME=DevOps 

SUM=$(($NUMBER1+$NUMBER2+$NAME))

echo "SUM is: ${SUM}"

# Size = 4, Max index = 3
PERSONS=("Ram" "Lakshman" "Seetha" "Hanuman")

echo "All Persons: ${PERSONS[@]}"
echo "FIRST PERSON: ${PERSONS[0]}"
echo "LAST PERSON: ${PERSONS[3]}"
echo "LAST PERSON: ${PERSONS[10]}"