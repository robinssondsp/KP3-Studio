# 06 — Mapear el KORG KP3 como Controlador MIDI en FL Studio

Este es el núcleo de la guía: cómo descubrir **qué mensaje MIDI real envía cada control de tu KP3** y enlazarlo a cualquier parámetro del canal de YouTube o efectos en FL Studio.

## Paso 1: Descubrir tus mensajes MIDI reales (sin adivinar)

Cada unidad puede tener asignaciones diferentes según la configuración guardada en el KP3. Usa el registro integrado de FL Studio:

1. En FL Studio abre **`Options → Debugging log`**.
2. Mueve un solo control físico del KP3 (por ejemplo, toca el **XY Pad** horizontalmente).
3. Observa la línea que aparece en el log: te mostrará el **canal**, el tipo (**Control Change / Note**) y el **número exacto**.
4. Anota cada resultado en la tabla de abajo.

## Paso 2: Enlazar el control a FL Studio (*Link to controller*)

1. En FL Studio, coloca un efecto en el canal **"YouTube IN"** del Mixer (por ejemplo, un filtro como *Fruity Love Philter*, *Fruity Free Filter*, *Delay* o el propio fader de volumen).
2. Haz **clic derecho** en la perilla o fader que quieras controlar → **`Link to controller...`**.
3. Asegúrate de que **`Auto detect`** esté marcado.
4. Toca/mueve el control físico del KP3 (ej. eje X del XY Pad, FX Depth o slider).
5. La ventana se cerrará automáticamente y el parámetro responderá al movimiento del KP3.

> **Truco para el XY Pad:** como tocar el pad suele enviar **X e Y al mismo tiempo**, si `Auto detect` captura el eje equivocado, desmarca *Auto detect*, elige el **Channel** y el **CC exacto** que anotaste en el *Debugging log*, y pulsa `Accept`.

## Tabla de mapeo (por completar con tus lecturas reales)

> **Nota:** los valores se dejan sin rellenar hasta confirmarlos directamente en tu KP3 con *Debugging log* para no publicar números incorrectos.

| Control físico KP3 | Canal MIDI | Tipo (CC / Note) | Número | Uso sugerido en canal YouTube |
|---|---|---|---|---|
| Touch Pad — Eje X | *Por confirmar* | CC | *Por confirmar* | Cutoff de filtro / Panning |
| Touch Pad — Eje Y | *Por confirmar* | CC | *Por confirmar* | Resonance / Wet de Delay o Reverb |
| Touch Pad — On/Off | *Por confirmar* | CC | *Por confirmar* | Bypass / Mute del efecto |
| FX Depth | *Por confirmar* | CC | *Por confirmar* | Mezcla Wet/Dry global |
| Slider | *Por confirmar* | CC | *Por confirmar* | Volumen del canal YouTube |
| Hold | *Por confirmar* | CC | *Por confirmar* | Congelar / activar Loop o Bypass |

## Paso 3: Guardar tu mapa para otros usuarios

Cuando compruebes tu mapeo:

- Guarda tus exportaciones/notas dentro de `hardware/kp3/midi-maps/` (por ejemplo: `kp3_flstudio_cc_map.v1.json`).
- Actualiza la tabla superior y documenta en `05_FLStudio.md` qué plugins usaste.
