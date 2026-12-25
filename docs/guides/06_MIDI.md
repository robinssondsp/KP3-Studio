# 06 — Mapear el KORG KP3 como Controlador MIDI en FL Studio

Este es el núcleo de la guía: qué mensajes envía realmente un **KORG KAOSS PAD KP3** en modo **`EXT.CTRL`**, cómo verificarlos en tu unidad y cómo enlazarlos a FL Studio (*Link to controller*).

---

## Mapa real verificado en `KP3 Editor` (`EXT.CTRL`, `Pattern 1`)

Datos leídos directamente de **`KP3 Editor → EXT.CTRL & GLOBAL → EXT.CTRL`** (archivo estructurado en [`hardware/kp3/midi-maps/kp3_ext_ctrl_pattern1.v1.json`](../../hardware/kp3/midi-maps/kp3_ext_ctrl_pattern1.v1.json)):

| Control físico KP3 | Canal MIDI | Tipo | Valor real | Notas / Uso sugerido en `Youtube in` |
|---|---|---|---|---|
| **Program Memory `1`** | `1` | CC | **`#049`** | `Off: 0`, `On: 127`, `Toggle` (activar/desactivar efecto) |
| **Program Memory `2`** | `1` | CC | **`#050`** | Botón asignable en FL Studio |
| **Program Memory `3`** | `1` | CC | **`#051`** | Botón asignable en FL Studio |
| **Program Memory `4`** | `1` | CC | **`#052`** | Botón asignable en FL Studio |
| **Program Memory `5`** | `1` | CC | **`#053`** | Botón asignable en FL Studio |
| **Program Memory `6`** | `1` | CC | **`#054`** | Botón asignable en FL Studio |
| **Program Memory `7`** | `1` | CC | **`#055`** | Botón asignable en FL Studio |
| **Program Memory `8`** | `1` | CC | **`#056`** | Botón asignable en FL Studio |
| **`LEVEL` (Slider)** | `1` | CC | **`#093`** | Fader de volumen del canal `Youtube in` |
| **`FX DEPTH`** | `1` | CC | **`#094`** | Mezcla Wet/Dry o Cutoff de filtro |
| **`HOLD`** | `1` | CC | **`#095`** | Bypass / Freeze / Loop |
| **Sample Bank `A`** | `1` | Note | **`C2`** | Disparar cue / mute / clip |
| **Sample Bank `B`** | `1` | Note | **`C#2`** | Disparar cue / mute / clip |
| **Sample Bank `C`** | `1` | Note | **`D2`** | Disparar cue / mute / clip |
| **Sample Bank `D`** | `1` | Note | **`D#2`** | Disparar cue / mute / clip |
| **Touch Pad (`Pad Assign` — Eje X / Y)** | `1` | CC | *Por confirmar* | Abrir `Pad Assign` en `KP3 Editor` o leer en `Debugging log` |
| **Touch Pad (`Pad Touch` — On/Off)** | `1` | CC | *Por confirmar* | Abrir `Pad Touch` en `KP3 Editor` o leer en `Debugging log` |

---

## Paso 1: Activar el modo controlador en el KP3 físico

1. En `KP3 Editor`, tras revisar o editar tus asignaciones, pulsa **`TRANSMIT`**.
2. **Cierra `KP3 Editor`** para liberar el puerto USB-MIDI en Windows.
3. En el **KP3 físico**, mantén pulsado **`SHIFT`** y presiona **`PROGRAM MEMORY 8` (`EXT. CTRL`)**.
   - *(Para salir después y volver al modo sampler normal, pulsa **`SHIFT`**.)*

## Paso 2: Verificar tus mensajes en FL Studio (`Debugging log`)

1. Abre **`Options → Debugging log`** en FL Studio.
2. Mueve un solo control físico (por ejemplo, el XY Pad en eje X y luego en eje Y).
3. Anota el **canal**, **tipo** (`CC` / `Note`) y **número exacto**.

## Paso 3: Enlazar controles (*Link to controller*)

1. En el canal **`Youtube in`** del Mixer, inserta un efecto (por ejemplo, *Fruity Free Filter* o *Fruity Love Philter*).
2. Haz **clic derecho** en la perilla o fader → **`Link to controller...`**.
3. Con **`Auto detect`** marcado, mueve el control físico del KP3 (ej. `LEVEL` → `CC #093` o `FX DEPTH` → `CC #094`).
4. **Truco para el XY Pad:** como tocar el pad suele enviar **X e Y al mismo tiempo**, si `Auto detect` captura el eje equivocado, desmarca *Auto detect*, escribe el **Channel** y **CC** leídos en `Debugging log`, y pulsa **`Accept`**.
