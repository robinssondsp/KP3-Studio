# 06 — Mapeo MIDI (KP3 ↔ FL Studio)

## Objetivo

Centralizar el mapeo MIDI del **KORG KAOSS PAD KP3** en FL Studio para controlar efectos, mezcla y automatizaciones desde el **XY Pad**, botones y potenciómetros en modo solo laptop.

## Estado actual

- **Carpeta preparada:** `hardware/kp3/midi-maps/` (pendiente de primeros archivos exportados).
- En el XML heredado de Voicemeeter (`hdmi-lg-tv.v0.1.xml`), los mapeos MIDI están vacíos (`00`).

## Tabla base por completar

Completa esta tabla conforme verifiques los mensajes MIDI reales de tu unidad con `KP3 Editor` o la ventana *Debug* de FL Studio (`Options → Debugging log`):

| Control físico KP3 | Canal MIDI | Tipo (CC / Note) | Número CC / Note | Parámetro destino en FL Studio |
|---|---|---|---|---|
| Touch Pad — Eje X | *Por confirmar* | CC | *Por confirmar* | *Por asignar* |
| Touch Pad — Eje Y | *Por confirmar* | CC | *Por confirmar* | *Por asignar* |
| Touch Pad — On/Off | *Por confirmar* | CC | *Por confirmar* | *Por asignar* |
| FX Depth | *Por confirmar* | CC | *Por confirmar* | *Por asignar* |
| Slider | *Por confirmar* | CC | *Por confirmar* | *Por asignar* |
| Hold | *Por confirmar* | CC | *Por confirmar* | *Por asignar* |

## Convención de archivos

Guarda futuras exportaciones o scripts MIDI de FL Studio dentro de `hardware/kp3/midi-maps/` con nombres claros, por ejemplo:

- `kp3_flstudio_cc_map.v1.json`
- `kp3_editor_midi_config.v1.kpa` (o el formato exportado por KP3 Editor)
