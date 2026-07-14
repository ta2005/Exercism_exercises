#!/bin/bash

declare -A length=(
    [Mercury]='0.2408467'
    [Venus]='0.61519726'
    [Earth]='1.0'
    [Mars]='1.8808158'
    [Jupiter]='11.862615'
    [Saturn]='29.447498'
    [Uranus]='84.016846'
    [Neptune]='164.79132'
)

shopt -s extglob 


if ! [[ $1 = @(Mercury|Venus|Earth|Mars|Jupiter|Saturn|Uranus|Neptune|) ]]
then
    echo "$1 is not a planet"
    exit 1
fi

year=31557600
printf "%.2f" "$(echo "$2 /$year / ${length[$1]}" | bc -l)"
