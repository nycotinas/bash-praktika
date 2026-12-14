#!/bin/bash

if [ "$#" -ne 3 ]; then
    echo "Naudojimas: ./projekto-patikra.sh <aplankas> <failas1> <failas2>"
    exit 1
fi

APLANKAS="$1"
FAILAS1="$2"
FAILAS2="$3"

if [ -d "$APLANKAS" ] && [ -f "$APLANKAS/$FAILAS1" ] && [ -f "$APLANKAS/nustatymai.txt" ]; then
    echo "Projektas paruoštas"
    exit 0
else
    echo "Trūksta projekto aplanko arba failų"
    exit 1
fi
