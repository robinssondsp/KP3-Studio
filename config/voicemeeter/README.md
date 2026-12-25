# Perfiles de Voicemeeter

## Modo principal (actual): Solo Laptop

El flujo base de `KP3-Studio v2` prioriza una configuración portátil de solo laptop:

- **Entrada virtual:** `Voicemeeter Input (VB-Audio Voicemeeter VAIO)` como dispositivo predeterminado de reproducción en Windows (captura YouTube y apps del sistema).
- **Puente ASIO:** `Voicemeeter Virtual ASIO` hacia FL Studio.
- **Salida física A1:** altavoces integrados o auriculares del laptop (`Realtek`), **48 kHz**.
- **Pendiente de exportar:** una vez guardes la configuración activa en Voicemeeter (`Menu → Save Settings...`), colócala como:
  - `config/voicemeeter/profiles/laptop-default.xml`

## Perfil opcional / escalable: TV LG (HDMI)

- [`profiles/hdmi-lg-tv.v0.1.xml`](profiles/hdmi-lg-tv.v0.1.xml): snapshot original migrado desde `v1-archive` (`backups/voicemeeter/Voicemeeter_v0.1.xml`).
  - `OutputDev index='1'`: `LG TV (Intel(R) Display Audio)`.
  - `MIDIDevIn` / `MIDIDevOut`: sin asignar (`"-"`).
  - **Nota técnica del XML:** Voicemeeter exportó la etiqueta `<VoiceMeeterParameters>` duplicada al inicio del bloque (líneas 12–13). El script [`scripts/verify.ps1`](../../scripts/verify.ps1) contempla esta particularidad al validar el archivo sin modificar el XML original.

## Cómo alternar entre Laptop y TV LG

1. Abre Voicemeeter.
2. En **Hardware Out A1**, selecciona el dispositivo de salida (`Realtek` para modo laptop o `LG TV (Intel(R) Display Audio)` para HDMI).
3. Verifica que Windows, Voicemeeter y FL Studio mantengan **48 kHz**.
4. Si deseas conservar el perfil, guárdalo en `profiles/` y ejecuta `./scripts/verify.ps1 -UpdateChecksums`.
