#!/bin/bash
ruta=$(pwd)

if [ $(uid -u) -ne 0 ]; then
    echo "Error: Aquest script requereix privilegis de superusuari"
    exit 1
fi