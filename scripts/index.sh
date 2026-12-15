
#!/usr/bin/env bash

errores=0
BASE="Cornejo-Dante"

echo "DESPLIEGUE SIMULADO - DANTE CORNEJO"
echo "------------------------------------"

echo "1. Verificando las carpetas..."

for carpeta in controladores modelos servicios; do
    if [ -d "$BASE/$carpeta" ]; then
        echo "OK: $carpeta existe"
    else
        echo "ERROR: falta $carpeta"
        errores=$((errores + 1))
    fi
done

echo ""
echo "2. Verificando archivos Markdown..."

archivos=(
    "controladores/principal.md"
    "controladores/secundario.md"
    "modelos/nave.md"
    "modelos/asteroide.md"
    "servicios/puntuacion.md"
    "servicios/colisiones.md"
)

for archivo in "${archivos[@]}"; do
    if [ -f "$BASE/$archivo" ]; then
        echo "OK: $archivo existe"
    else
        echo "ERROR: falta $archivo"
        errores=$((errores + 1))
    fi
done

echo ""
echo "3. Verificando Bash y directorio..."

if command -v bash >/dev/null 2>&1; then
    echo "OK: Bash disponible"
else
    echo "ERROR: Bash no disponible"
    errores=$((errores + 1))
fi

if [ -d "$BASE" ] && [ -r "$BASE" ] && [ -x "$BASE" ]; then
    echo "OK: directorio accesible"
else
    echo "ERROR: directorio no accesible"
    errores=$((errores + 1))
fi

echo ""
if [ "$errores" -eq 0 ]; then
    echo "RESULTADO FINAL: DESPLIEGUE SIMULADO EXITOSO"
    exit 0
else
    echo "RESULTADO FINAL: DESPLIEGUE FALLIDO"
    echo "Errores encontrados: $errores"
    exit 1
fi
