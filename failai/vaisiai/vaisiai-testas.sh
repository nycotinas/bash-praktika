#!/bin/bash

PASS=0
FAIL=0

rezultatas=$(./vaisiai.sh Obuolys Burokas)
kodas=$?

tikimasi=$(printf "Vaisius: Obuolys\nVaisius: Burokas")

if [[ "$rezultatas" == "$tikimasi" && "$kodas" -eq 0 ]]; then
    echo "✅ Du vaisiai"
    ((PASS++))
else
    echo "❌ Du vaisiai"
    ((FAIL++))
fi

echo "Išlaikyta $PASS / $((PASS + FAIL))"

if [[ "$FAIL" -gt 0 ]]; then
    exit 1
fi

exit 0
