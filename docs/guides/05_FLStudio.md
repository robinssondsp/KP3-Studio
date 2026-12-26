# 05 — Configurar FL Studio (Audio YouTube + Entrada MIDI KP3)

## Plantilla base incluida

- Archivo: [`daw/flstudio/templates/KP3_Master_Template_v0.1.flp`](../../daw/flstudio/templates/KP3_Master_Template_v0.1.flp)
- Versión detectada en cabecera: **FL Studio `25.2.5.5319`** (`FLhd`).

## Paso 1: Confirmar `Voicemeeter Virtual ASIO` en estado `Open`

1. Abre FL Studio y ve a `Options → Audio Settings`.
2. Selecciona Device: **`Voicemeeter Virtual ASIO`** y Sample rate: **`48000 Hz`**.
3. Confirma que el estado pase de `Status: Disabled` (rojo) a verde:
   - Referencia real verificada: **`Status: Open at 48000Hz, Float32LSB, 4x2 outputs, 4x2 inputs available`**
   - Latencia observada: **`Latency: input: 512smp, output: 1536smp, output + plugins: 1536smp (32ms)`**
   - *(Si aparece `Disabled`, consulta [08 — Pruebas reales y complicaciones](../runbooks/08_Field_Tests.md).)*

## Paso 2: Recibir el audio de YouTube en el Mixer

1. Pulsa **`F9`** para abrir el **Mixer**.
2. Selecciona **`Insert 1`** (renómbralo a **`Youtube in`**).
3. Arriba a la derecha, en el selector **Input**, elige **`VM-VAIO 1 - VM-VAIO 2`** (entrada estéreo de **`Voicemeeter Virtual ASIO`**).
4. Reproduce un video en YouTube *(recarga la pestaña con `F5` si acabas de cambiar la salida de Windows)* y verifica que el vúmetro de `Youtube in` se mueva.

## Paso 3: Habilitar el KP3 como controlador MIDI

1. Asegúrate de que **`KP3 Editor` esté cerrado**.
2. Ve a `Options → MIDI Settings` y pulsa **`Refresh device list`**.
3. En **Input**, selecciona tu **KP3** (puerto KORG USB-MIDI) y activa **Enable**.
4. Continúa con **[06 — Mapear el KP3 como controlador MIDI](06_MIDI.md)**.
