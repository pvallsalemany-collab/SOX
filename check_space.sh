#!/bin/bash
if [ $# -eq 0 ]; then
    echo "Error: Cal indicar un directori." 
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: El directori indicat no existeix."
    exit 1
else
    espai=$(df -h "$1")
    echo "Espai disponible al directori $1: $espai"
fi

if [ $# -eq 2 ]; then
    du -sh "$1" && 
    echo "Espai ocupat al directori $1"
    exit 0
