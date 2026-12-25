# 07 — Runbook de Restauración y Verificación

## 1. Verificar integridad del repositorio

Desde la raíz de `KP3-Studio` en PowerShell 7:

```powershell
./scripts/verify.ps1
```

Este comando comprueba la estructura de carpetas, cabeceras binarias (`KP3F`, `FLhd`), checksums SHA-256, JSON del manifiesto, XML de Voicemeeter (contemplando su tag duplicado), enlaces Markdown y presupuesto de tamaño de imágenes.

## 2. Restauración guiada (Dry-Run por defecto)

```powershell
# Solo muestra qué archivos se copiarían
./scripts/restore.ps1 -TargetDir "$env:USERPROFILE\Documents\KP3-Studio-Restore"

# Ejecuta la copia real de los activos verificados
./scripts/restore.ps1 -TargetDir "$env:USERPROFILE\Documents\KP3-Studio-Restore" -Apply
```

## 3. Pasos manuales tras copiar los activos

1. **Windows:** fija **Voicemeeter Input (VAIO)** como reproducción predeterminada a **48000 Hz**.
2. **Voicemeeter:** carga tu perfil de solo laptop (o `hdmi-lg-tv.v0.1.xml` si usas TV LG).
3. **FL Studio:** abre `KP3_Master_Template_v0.1.flp`, selecciona **Voicemeeter Virtual ASIO** a **48000 Hz** y habilita el KP3 en *MIDI Settings*.
4. **KP3:** si necesitas restaurar programas/bancos, usa **KP3 Editor → Send** con `KP3_Backup_2026-07-05.kp3.kpa`.

## 4. Solución rápida de problemas

| Síntoma | Causa probable | Acción |
|---|---|---|
| Sin audio de YouTube en FL Studio | Dispositivo predeterminado incorrecto o mismatch de Hz | Verifica `Voicemeeter Input (VAIO)` y **48000 Hz** en Windows/Voicemeeter/FL Studio. |
| Error de inicialización ASIO | Control exclusivo activo u otro DAW bloqueando el driver | Cierra apps de audio, desactiva modo exclusivo y reinicia `Audio Engine` en Voicemeeter. |
| KP3 no aparece en FL Studio | `KP3 Editor` abierto o cable USB desconectado | Cierra `KP3 Editor`, reconecta USB y pulsa `Refresh device list` en FL Studio. |
| Fallo en checksums | Un archivo `.flp`, `.kpa` o `.xml` fue editado intencionalmente | Confirma el cambio y ejecuta `./scripts/verify.ps1 -UpdateChecksums`. |
