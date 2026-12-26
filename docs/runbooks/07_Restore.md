# 07 — Restauración de archivos base y solución de problemas

## 1. Verificar integridad del repositorio

Desde la raíz de `KP3-Studio` en PowerShell 7:

```powershell
./scripts/verify.ps1
```

Comprueba cabeceras binarias (`KP3F`, `FLhd`), checksums SHA-256, JSON del manifiesto, XML de Voicemeeter, enlaces Markdown y peso de imágenes.

## 2. Copiar o restaurar los archivos de referencia (Dry-Run por defecto)

```powershell
# Simular qué archivos se copiarían
./scripts/restore.ps1 -TargetDir "$env:USERPROFILE\Documents\KP3-Studio-Restore"

# Ejecutar la copia real
./scripts/restore.ps1 -TargetDir "$env:USERPROFILE\Documents\KP3-Studio-Restore" -Apply
```

## 3. Problemas comunes al mapear KP3 y enrutar YouTube

| Síntoma | Causa probable | Solución |
|---|---|---|
| FL Studio no detecta el KP3 | `KP3 Editor` abierto o USB desconectado | Cierra `KP3 Editor`, reconecta el USB y pulsa `Refresh device list` en `MIDI Settings`. |
| El KP3 aparece pero no mueve controles | Falta activar *Enable* o no está enlazado | Activa **Enable** en `MIDI Settings` y revisa la entrada en `Options → Debugging log`. |
| `Link to controller` enlaza el eje equivocado del XY Pad | X e Y se envían simultáneamente al tocar | Desmarca *Auto detect* y escribe manualmente el **CC** y **Channel** leídos en `Debugging log`. |
| No llega audio de YouTube al Mixer | Dispositivo predeterminado o mismatch de Hz | Selecciona `Voicemeeter Input (VAIO)` y verifica **48000 Hz** en Windows, Voicemeeter y FL Studio. |
| Se escucha eco / audio duplicado | Monitoreo activo en Voicemeeter y FL Studio a la vez | Desactiva **A1** en la tira VAIO de Voicemeeter cuando monitorees desde FL Studio. |
| Error al inicializar `Voicemeeter Virtual ASIO` | Control exclusivo activo en Windows | Desactiva el control exclusivo y reinicia `Menu → Restart Audio Engine` en Voicemeeter. |
| Fallo en checksums de `verify.ps1` | Actualizaste `.flp`, `.kpa` o `.xml` | Si el cambio es intencional, ejecuta `./scripts/verify.ps1 -UpdateChecksums`. |
| `CABLE Output` en rojo con `MME` | Nombre truncado / fallo al abrir en MME | Cambia **`Stereo Input 1`** a **`WDM: CABLE Output (VB-Audio Virtual Cable)`** y revisa [08_Field_Tests.md](08_Field_Tests.md). |
| Bluetooth `P47` baja Voicemeeter a `44.1 kHz` | `P47` en `A1` fija el reloj a `44.1 kHz` | Pon **`Realtek` (`48 kHz`) en `A1`** y **`P47` en `A2`**; baja `Realtek` a `0` en `mmsys.cpl` (ver [08_Field_Tests.md](08_Field_Tests.md)). |
| Auriculares Bluetooth sin sonido tras reconectarse (barras activas) | Voicemeeter conserva la sesión anterior del Bluetooth | Ejecuta **`Menu → Restart Audio Engine`** en Voicemeeter (ver [08_Field_Tests.md](08_Field_Tests.md)). |
