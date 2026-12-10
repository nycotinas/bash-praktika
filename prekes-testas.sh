#!/bin/bash

PASS=0
FAIL=0

# 1 patikra: dvi prekes
rezultatas=$(./prekes.sh Knyga Puodelis)
kodas=$?

tikimasi=$(printf "Prekė: Knyga\nPrekė: Puodelis")

if [[ "$rezultatas" == "$tikimasi" && "$kodas" -eq 0 ]]; then
    echo "✅ Dvi prekės"
    ((PASS++))
else
    echo "❌ Dvi prekės"
    ((FAIL++))
fi

# 2 patikra: be prekių, stdout turi būti tuščias
rezultatas=$(./prekes.sh 2>/dev/null)
kodas=$?

if [[ -z "$rezultatas" && "$kodas" -eq 2 ]]; then
    echo "✅ Be prekių"
    ((PASS++))
else
    echo "❌ Be prekių"
    ((FAIL++))
fi

# 3 patikra: instrukcija turi būti stderr
klaida=$(./prekes.sh 2>&1 >/dev/null)
kodas=$?

tikimasi="Naudojimas: pateik bent vieną prekę"

if [[ "$klaida" == "$tikimasi" && "$kodas" -eq 2 ]]; then
    echo "✅ Naudojimo instrukcija"
    ((PASS++))
else
    echo "❌ Naudojimo instrukcija"
    ((FAIL++))
fi

echo "Išlaikyta $PASS / $((PASS + FAIL))"

if [[ "$FAIL" -gt 0 ]]; then
    exit 1
fi

exit 0
