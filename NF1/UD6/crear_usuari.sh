#!/bin/bash
nom: pva27
contrasenya: pva27
if [[ $(uid -u) -ne 0 ]]; then
    echo "Error: Aquest script requereix privilegis de superusuari"

else
    exit 0
fi

if [[ $# -ne 2 ]]; then
    echo "Error: S'han de passar dos paràmetres"
    exit 1
else
    echo "Usuari:" "$1"
    echo "Contrasenya:" "$2"
fi

id "$1" &>/dev/null
if [[ $? -eq 0 ]]; then
    echo "Usuari trobat"
else
    useradd -m -s /bin/bash "$1" && echo "$1:$2" | chpasswd
    echo "Usuari creat correctament: $1"
    exit 0
fi

