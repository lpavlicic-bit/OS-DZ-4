#!/bin/bash

dozvoljene_zastavice=("-b" "-d" "-g" "-p" "-s" "-t" "-w" "-y")

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    echo "Greška: Skripta prima minimalno 1 (poruka), a maksimalno 2 argumenta (poruka + zastavica)!"
    exit 1
fi

poruka="$1"
zastavica=""

if [ "$#" -eq 2 ]; then
    zastavica="$2"
    ispravna_zastavica=false
    
    for z in "${dozvoljene_zastavice[@]}"; do
        if [ "$zastavica" == "$z" ]; then
            ispravna_zastavica=true
            break
        fi
    done
    
    if [ "$ispravna_zastavica" = false ]; then
        echo "Greška: Neispravna zastavica '$zastavica'! Dozvoljene su: ${dozvoljene_zastavice[*]}"
        exit 1
    fi
fi

if [ -n "$zastavica" ]; then
    /usr/games/cowsay "$zastavica" "$poruka"
else
    /usr/games/cowsay "$poruka"
fi
