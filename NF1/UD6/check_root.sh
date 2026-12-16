#!/bin/bash
if [ $(uid -u) -ne 0 ]; then
    echo "Error: Aquest script requereix privilegis de superusuari"
    exit 1

else
    echo "El script s'està executant des de: $(PWD)"
    exit 0
fi


