# acordesEsp32 — Web Flasher

Página para flashear el módulo Eurorack de acordes (ESP32-S3) desde el navegador,
con [ESP Web Tools](https://esphome.github.io/esp-web-tools/). Pensado para que
**jko** (o cualquiera) actualice la placa sin instalar nada.

## Para flashear (jko)
1. Abre la página publicada en **Chrome o Edge de escritorio**.
2. Conecta el módulo por USB.
3. Pulsa **Instalar / Flash**, elige el puerto y espera. La placa se reinicia sola.

> Requiere HTTPS + navegador con WebSerial (Chrome/Edge). No funciona en móvil ni Safari.

## Para publicar una versión nueva (Daniel)
Tras compilar el sketch en el proyecto, ejecuta el script de actualización:

```bash
./actualizar.sh
```

Copia el `merged.bin` recién compilado, lo commitea y lo sube. GitHub Pages
se actualiza solo en ~1 minuto.

## Contenido
- `index.html` — la página con el botón de flasheo.
- `manifest.json` — apunta al binario (`ESP32-S3`, offset 0).
- `firmware/acordesEsp32.bin` — imagen completa (`merged.bin`) del firmware actual.
- `actualizar.sh` — refresca el binario y publica.
