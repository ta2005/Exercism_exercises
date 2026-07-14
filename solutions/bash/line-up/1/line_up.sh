#!/bin/bash

if [[ ! $# -eq 2 || ! $2 =~ [1-9][0-9]* ]]; then
    echo "usage:<line_up>customer nbr"
    exit 1
fi

suffix="th"

case $2 in
    *11 | *12 | *13) suffix="th" ;;
    *1) suffix="st" ;;
    *2) suffix="nd" ;;
    *3) suffix="rd" ;;
esac

echo "$1, you are the ${2}${suffix} customer we serve today. Thank you!" 
