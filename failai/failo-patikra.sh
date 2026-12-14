#!/bin/bash

if [ -f "$1" ]; then
    echo "Failas yra"
    exit 1
else
    echo "Failo nėra"
    exit 0
fi
