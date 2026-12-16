#!/bin/bash


if [ $(uid -u) -ne 0 ]; then
    echo "Error: Aquest script requereix privilegis de superusuari"
    exit 1
fi
 
function processar_usuari {
usuari= "prova"
    if id "$usuari" &>/dev/null; then
        echo "L'usuari $usuari ja existeix. Saltant..."
    else
        useradd -m "$usuari"
        echo "L'usuari $usuari s'ha creat correctament."
    fi
}
contrasenya="Contrasenya123"
    if [ $2 = true ]; then
        echo "$usuari:$contrasenya" | chpasswd
        echo "S'ha establert la contrasenya per a l'usuari $usuari."
    fi

while read -r usuari; do
    processar_usuari "$usuari"
done < "$1"
