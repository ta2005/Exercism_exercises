#!/bin/bash

SENTNSE=${*,,}
SENTNSE=${SENTNSE//[^a-z]/}

IFS=''
RES=$(echo "$SENTNSE" | fold -w1 | sort | uniq | wc -l)
if [[ $RES == 26 ]] ;then
    echo "true"
else
    echo "false"
fi
