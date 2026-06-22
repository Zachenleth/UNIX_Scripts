#!/bin/bash

archivo="alumnos.txt"

# Crear archivo si existe
if [ ! -f $archivo ]; then
        touch &archivo
fi

# --------- BAJA ---------
echo "=== BAJA DE ALUMNO ==="
read -p "ID a eliminar: " id

if grep -q "^$id|" $archivo; then
	grep -v "^$id|" $archivo > temp.txt
	mv temp.txt $archivo
	echo "Registro eliminado"
else
	echo "No encontrado"
fi
