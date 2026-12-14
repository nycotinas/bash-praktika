#!/bin/bash

echo "Tikrinamas aplankas su abiem failais"
./projekto-patikra.sh projektas README.md config.txt

if [ $? -ne 0 ]; then
    echo "Pirmas testas nepavyko"
    exit 1
fi

echo "Tikrinamas neegzistuojantis aplankas"
./projekto-patikra.sh neegzistuojantis-aplankas README.md config.txt

if [ $? -ne 1 ]; then
    echo "Antras testas nepavyko"
    exit 1
fi

echo "Visi testai pavyko"
exit 0
