#!/bin/bash

echo "Tikrinamas paleidimas be argumentu"
./projekto-patikra.sh
if [ $? -ne 1 ]; then
    echo "Testas nepavyko"
    exit 1
fi

echo "Tikrinamas paruoštas projektas"
./projekto-patikra.sh projektas README.md config.txt
if [ $? -ne 0 ]; then
    echo "Testas nepavyko"
    exit 1
fi

echo "Tikrinamas trukstamas failas"
./projekto-patikra.sh projektas README.md neegzistuoja.txt
if [ $? -ne 1 ]; then
    echo "Testas nepavyko"
    exit 1
fi

echo "Visi projekto patikros testai pavyko"
exit 0
