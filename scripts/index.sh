#!/usr/bin/env bash
# Despliegue simulado: valida la estructura del proyecto
CARPETA="Quespaz-Roberto"
SUBCARPETAS=("controladores" "modelos" "servicios")
ARCHIVOS=(
  "controladores/principal.md" "controladores/secundario.md"
  "modelos/usuario.md" "modelos/producto.md"
  "servicios/autenticacion.md" "servicios/notificaciones.md"
)
ERRORES=0

echo "=== Comprobación 1: existencia de las 3 carpetas ==="
for d in "${SUBCARPETAS[@]}"; do
  if [ -d "$CARPETA/$d" ]; then
    echo "[OK]    $CARPETA/$d"
  else
    echo "[ERROR] Falta $CARPETA/$d"
    ERRORES=$((ERRORES+1))
  fi
done

echo ""
echo "=== Comprobación 2: existencia de los 6 archivos .md ==="
for f in "${ARCHIVOS[@]}"; do
  if [ -f "$CARPETA/$f" ]; then
    echo "[OK]    $CARPETA/$f"
  else
    echo "[ERROR] Falta $CARPETA/$f"
    ERRORES=$((ERRORES+1))
  fi
done

echo ""
echo "=== Comprobación 3: Bash y acceso al directorio ==="
if command -v bash >/dev/null 2>&1; then
  echo "[OK]    Bash disponible (versión $BASH_VERSION)"
else
  echo "[ERROR] Bash no disponible"
  ERRORES=$((ERRORES+1))
fi

if (cd "$CARPETA") 2>/dev/null; then
  echo "[OK]    Acceso al directorio $CARPETA"
else
  echo "[ERROR] No se puede acceder a $CARPETA"
  ERRORES=$((ERRORES+1))
fi

echo ""
echo "=== RESULTADO FINAL ==="
if [ "$ERRORES" -eq 0 ]; then
  echo "DESPLIEGUE SIMULADO EXITOSO: todas las validaciones pasaron."
  exit 0
else
  echo "DESPLIEGUE FALLIDO: $ERRORES validación(es) con error."
  exit 1
fi
