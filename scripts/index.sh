#!/usr/bin/env bash
# Despliegue simulado con validaciones reales
BASE="${1:-Ramon-Gina}"
ERRORES=0

echo "=== Comprobacion 1: existencia de las 3 carpetas ==="
for d in controladores modelos servicios; do
  if [ -d "$BASE/$d" ]; then
    echo "[OK]    Carpeta encontrada: $BASE/$d"
  else
    echo "[FALLO] Carpeta no encontrada: $BASE/$d"
    ERRORES=$((ERRORES + 1))
  fi
done

echo ""
echo "=== Comprobacion 2: existencia de los 6 archivos .md ==="
for f in controladores/principal.md controladores/secundario.md \
         modelos/usuario.md modelos/producto.md \
         servicios/autenticacion.md servicios/notificaciones.md; do
  if [ -f "$BASE/$f" ]; then
    echo "[OK]    Archivo encontrado: $BASE/$f"
  else
    echo "[FALLO] Archivo no encontrado: $BASE/$f"
    ERRORES=$((ERRORES + 1))
  fi
done

echo ""
echo "=== Comprobacion 3: Bash y acceso al directorio ==="
if command -v bash >/dev/null 2>&1; then
  echo "[OK]    Bash disponible: $(bash --version | head -n 1)"
else
  echo "[FALLO] Bash no disponible"
  ERRORES=$((ERRORES + 1))
fi
if [ -d "$BASE" ] && [ -r "$BASE" ] && [ -x "$BASE" ]; then
  echo "[OK]    Acceso al directorio $BASE"
else
  echo "[FALLO] Sin acceso al directorio $BASE"
  ERRORES=$((ERRORES + 1))
fi

echo ""
if [ "$ERRORES" -eq 0 ]; then
  echo "RESULTADO FINAL: DESPLIEGUE SIMULADO EXITOSO"
  exit 0
else
  echo "RESULTADO FINAL: DESPLIEGUE FALLIDO ($ERRORES errores)"
  exit 1
fi