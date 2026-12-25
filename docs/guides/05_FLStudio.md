# 05 — Configurar FL Studio (Audio YouTube + Entrada MIDI KP3)

## Plantilla base incluida

- Archivo: [`daw/flstudio/templates/KP3_Master_Template_v0.1.flp`](../../daw/flstudio/templates/KP3_Master_Template_v0.1.flp)
- Versión detectada en cabecera: **FL Studio `25.2.5.5319`** (`FLhd`).

## Paso 1: Recibir el audio de YouTube

1. Abre FL Studio y ve a `Options → Audio Settings`.
2. Selecciona Device: **`Voicemeeter Virtual ASIO`**.
3. Comprueba Sample rate: **`48000 Hz`**.
4. Abre el **Mixer**, elige un canal dedicado (por ejemplo, **"YouTube IN"**) y selecciona en su menú desplegable **Input** la entrada estéreo de Voicemeeter Virtual ASIO.
5. Reproduce un video en YouTube y verifica que el vúmetro de ese canal se mueva en el Mixer.

> Tip: si escuchas eco o señal duplicada, desactiva el envío directo **A1** de VAIO en Voicemeeter y deja que solo FL Studio reproduzca hacia tus altavoces/auriculares.

## Paso 2: Habilitar el KP3 como controlador MIDI

1. Asegúrate de que **KP3 Editor esté cerrado**.
2. Ve a `Options → MIDI Settings`.
3. En la lista **Input**, busca tu **KP3** (puerto KORG USB-MIDI).
4. Activa el botón **Enable** (luz verde) y deja *Controller type* en **`(generic controller)`** si vas a mapear manualmente con *Link to controller*.
5. Si quieres que FL Studio envíe reloj/tempo o feedback al KP3, asigna el mismo **Port** en *Input* y *Output*.

## Siguiente paso

Continúa con **[06 — Mapear el KP3 como controlador MIDI](06_MIDI.md)** para capturar cada control real y enlazarlo a los efectos/mezcla del canal de YouTube.
