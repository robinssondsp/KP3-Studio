# 02 — Preparar Windows y driver KORG

Antes de abrir FL Studio, deja listos dos puntos en Windows: la **ruta de YouTube** a **48 kHz** y el **driver USB-MIDI del KP3**.

Consulta el resumen técnico en [`config/windows/audio-baseline.md`](../../config/windows/audio-baseline.md).

## Paso 1: Configurar la frecuencia y la salida predeterminada

1. Abre la configuración de **Sonido** en Windows.
2. Selecciona como dispositivo de reproducción predeterminado:
   - **`Voicemeeter Input (VB-Audio Voicemeeter VAIO)`**
   *(Esto envía automáticamente el audio de YouTube y del navegador hacia Voicemeeter.)*
3. En **Propiedades → Opciones avanzadas**, ajusta ambos dispositivos a **24 bit, 48000 Hz**:
   - `Voicemeeter Input`
   - Altavoces/auriculares del laptop (`Realtek`)
   - *(Solo si usas TV LG por HDMI)*: `LG TV (Intel(R) Display Audio)`
4. Desactiva *"Permitir que las aplicaciones tomen el control exclusivo de este dispositivo"* en las salidas compartidas para evitar bloqueos entre navegador y FL Studio.

## Paso 2: Verificar el driver KORG USB-MIDI

1. Instala el driver oficial **KORG USB-MIDI** para Windows.
2. Conecta el KP3 por USB y enciéndelo.
3. Confirma en el **Administrador de dispositivos** (o al abrir `KP3 Editor`) que Windows reconoce el KP3 sin advertencias.

## Comprobación rápida

- Reproduce un video en **YouTube**: deberías ver actividad en el medidor de entrada **VAIO** dentro de Voicemeeter.
- Si abres `KP3 Editor`, cierra primero FL Studio para que no compitan por el mismo puerto USB-MIDI.
