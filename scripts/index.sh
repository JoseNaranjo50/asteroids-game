#!/usr/bin/env bash
set -u

BASE_DIR="Chimbo-Julian"
DIRS=("$BASE_DIR/controladores" "$BASE_DIR/modelos" "$BASE_DIR/servicios")
FILES=(
  "$BASE_DIR/controladores/principal.md"
  "$BASE_DIR/controladores/secundario.md"
  "$BASE_DIR/modelos/usuario.md"
  "$BASE_DIR/modelos/producto.md"
  "$BASE_DIR/servicios/autenticacion.md"
  "$BASE_DIR/servicios/notificaciones.md"
)

ERRORS=0

echo "=== [3] Comprobación de Bash y acceso al directorio ==="
if [ -n "${BASH_VERSION:-}" ]; then
  echo "OK: Bash disponible (versión ${BASH_VERSION})"
else
  echo "ERROR: Bash no disponible"
  ERRORS=$((ERRORS + 1))
fi

if [ -d "$BASE_DIR" ] && [ -r "$BASE_DIR" ] && [ -x "$BASE_DIR" ]; then
  echo "OK: Acceso de lectura/ejecución verificado en '$BASE_DIR'"
else
  echo "ERROR: Sin acceso adecuado a '$BASE_DIR'"
  ERRORS=$((ERRORS + 1))
fi

echo "=== [1] Comprobación de las 3 carpetas ==="
for d in "${DIRS[@]}"; do
  if [ -d "$d" ]; then
    echo "OK: Carpeta encontrada -> $d"
  else
    echo "FALLO: Falta carpeta -> $d"
    ERRORS=$((ERRORS + 1))
  fi
done

echo "=== [2] Comprobación de los 6 archivos .md ==="
for f in "${FILES[@]}"; do
  if [ -f "$f" ] && [ -s "$f" ]; then
    echo "OK: Archivo válido -> $f"
  else
    echo "FALLO: Falta o está vacío -> $f"
    ERRORS=$((ERRORS + 1))
  fi
done

echo "=== Resultado final del despliegue simulado ==="
if [ "$ERRORS" -eq 0 ]; then
  echo "ESTADO FINAL: ÉXITO (0 errores). Simulación de despliegue aprobada."
  exit 0
else
  echo "ESTADO FINAL: FALLO ($ERRORS error(es) detectado(s))."
  exit 1
fi
