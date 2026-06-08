#!/usr/bin/env bash
# Actualiza el web flasher con el firmware recién compilado y lo publica.
# Uso: ./actualizar.sh   (desde la carpeta del web flasher)
set -euo pipefail

PROY="/home/dll/Documentos/Proyectos Electrònica/acordesEsp32/acordesEsp32"
MERGED="$PROY/build/acordesEsp32.ino.merged.bin"
WF="$(cd "$(dirname "$0")" && pwd)"

if [ ! -f "$MERGED" ]; then
  echo "No encuentro $MERGED — compila primero el sketch (arduino-cli compile ... --output-dir build)."
  exit 1
fi

cp "$MERGED" "$WF/firmware/acordesEsp32.bin"
FWVER=$(grep -m1 -oE 'FW_VER[^"]*"[^"]*"' "$PROY/acordesEsp32.ino" | sed 's/FW_VER: //; s/"//g')
echo "Firmware: $FWVER  ($(stat -c%s "$WF/firmware/acordesEsp32.bin") bytes)"

cd "$WF"
git add -A
git commit -m "fw: actualizar binario ($FWVER)" || { echo "Sin cambios."; exit 0; }
git push
echo "Listo. GitHub Pages se actualiza en ~1 min."
