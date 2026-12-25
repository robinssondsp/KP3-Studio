# Configuración base de audio — Windows (48 kHz)

## Objetivo

Mantener un reloj de muestreo unificado de **48000 Hz** para evitar chasquidos, errores de inicialización ASIO o cambios de tono entre YouTube, Voicemeeter y FL Studio.

## Lista de verificación

1. **Reproducción predeterminada:** `Voicemeeter Input (VB-Audio Voicemeeter VAIO)`.
2. **Formato de dispositivos (Sonido → Propiedades → Opciones avanzadas):**
   - `Voicemeeter Input`: **24 bit, 48000 Hz**.
   - Altavoces/auriculares del laptop (`Realtek`): **24 bit, 48000 Hz**.
   - *(Opcional TV LG)*: `LG TV (Intel(R) Display Audio)` a **48000 Hz** cuando se use HDMI.
3. **Modo exclusivo:** desactivar *"Permitir que las aplicaciones tomen el control exclusivo de este dispositivo"* en salidas compartidas para evitar bloqueos con navegadores o FL Studio.
4. **Controlador KORG USB-MIDI:** instalado y verificado con `KP3 Editor`.
