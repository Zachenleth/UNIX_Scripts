#!/bin/bash

archivo="alumnos.txt"

# Crear archivo si existe
if [ ! -f $archivo ]; then
        touch &archivo
fi

# --------- MODIFICAR ---------
echo "=== MODIFICAR ==="
read -p "ID a modificar: " id

if grep -q "^$id|" $archivo; then
	read -p "Nuevo nombre: " nombre
	read -p "Nueva edad: " edad

	grep -v "^$id|" $archivo > temp.txt
	echo "$id|$nombre|$edad" >> temp.txt
	mv temp.txt $archivo

	echo "Registro modificado"
else
	echo "No encontrado"
fi
