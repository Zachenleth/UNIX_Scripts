#!/bin/bash

archivo="alumnos.txt"

# Crear archivo si existe
if [ ! -f $archivo ]; then
        touch &archivo
fi

# --------- REPORTES ---------
echo "=== REPORTES ==="
echo "1. Total de alumnos"
echo "2. Mostrar mayores de edad (>18)"
echo "3. Listar nombres"
read -p "Opcion: " op

case $op in
	1) echo "Total: $(wc -l < $archivo)" ;;
	2) awk -F"|" '$3 > 18' $archivo ;;
	3) cut -d"|" -f2 $archivo ;;
	*) echo "Opcion invalida" ;;
esac
