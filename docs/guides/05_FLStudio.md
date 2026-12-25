# 05 — FL Studio

## Plantilla maestra

- Archivo actual: [`daw/flstudio/templates/KP3_Master_Template_v0.1.flp`](../../daw/flstudio/templates/KP3_Master_Template_v0.1.flp)
- Versión detectada en cabecera: **FL Studio `25.2.5.5319`** (`FLhd`).

## Configuración recomendada (Solo Laptop)

1. `Options → Audio Settings`:
   - Device: **Voicemeeter Virtual ASIO**.
   - Sample rate: **48000 Hz**.
2. `Options → MIDI Settings`:
   - Verifica que **KP3** aparezca en *Input* y *Output*, con el mismo **Port** si usas envío bidireccional.
   - Activa **Enable** en la entrada del KP3.
3. Evita subir subcarpetas `Backup/` o archivos `.wav` temporales al repositorio (ya están bloqueados en `.gitignore`).

## Pendiente por documentar

- Asignación exacta de canales del Mixer (YouTube/VAIO input, monitoreo, master).
- Efectos/plugins cargados en la plantilla base para garantizar reproducibilidad en otra PC.
