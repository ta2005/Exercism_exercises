#!/bin/bash

if [[ $# != 1 ]]
then 
    echo "Nbr of args diff from one"
fi

if ! [[ $1 =~ ^[0-9]+$ ]] 
then 
    echo "$1 is not a nbr"
fi

nbr=$1

ACC="0"
for ((i=0 ; i<${#nbr};i++))
do
    ((ACC+=(${nbr:i:1})**(${#nbr})))
done 


if (( ACC == nbr ))
then 
    echo "true"
else 
    echo "false"
fi
