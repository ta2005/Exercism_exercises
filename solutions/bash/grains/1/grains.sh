#!/bin/bash

if [[ $1 == "total" ]]
then
    echo 18446744073709551615
    exit 0
fi

if (( $1 > 64 || $1 < 1))
then 
    echo "Error: invalid input" 
    exit 1
fi 
printf "%u" $((2**($1 - 1)))