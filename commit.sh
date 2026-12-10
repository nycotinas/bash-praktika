
#!/bin/bash

git status

read -r -p "Ar tikrai norite tęsti? (taip/ne): " atsakymas

if [[ "$atsakymas" != "taip" ]]; then
    echo "Siuntimas nutrauktas."
    exit 0
fi

read -r -p "Įveskite commit žinutę: " zinute

git add . && git commit -m "$zinute" && git push

#!/bin/bash

git status

read -r -p "Ar tikrai norite tęsti? (taip/ne): " atsakymas

if [[ "$atsakymas" != "taip" ]]; then
    echo "Siuntimas nutrauktas."
    exit 0
fi

if [[ -n "$1" ]]; then
    zinute="$1"
else
    read -r -p "Įveskite commit žinutę: " zinute
fi

git add . && git commit -m "$zinute" && git push

