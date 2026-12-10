#!/bin/bash

echo "Tikrinamas esamas README.md"

./failai/failo-patikra.sh README.md
if [ $? -ne 0 ]; then
    echo "README.md testas nepavyko"
    exit 1
fi

echo "Tikrinamas neegzistuojantis failas"

./failai/failo-patikra.sh failai/neegzistuoja.txt
if [ $? -ne 1 ]; then
    echo "Neegzistuojancio failo testas nepavyko"
    exit 1
fi

echo "Visi testai pavyko"
exit 0
