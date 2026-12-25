# 01 — Hardware y requisitos mínimos

Para convertir tu **KORG KAOSS PAD KP3** en controlador MIDI de FL Studio **no necesitas interfaz de audio externa ni cables RCA**.

## Equipo mínimo (Modo Solo Laptop)

| Elemento | Para qué sirve |
|---|---|
| **Laptop con Windows** | Ejecuta YouTube, Voicemeeter y FL Studio |
| **KORG KAOSS PAD KP3** | Actúa como superficie de control MIDI (XY Pad, fader, perilla FX Depth, botones) |
| **Cable USB (tipo A a B)** | Conecta el KP3 al laptop para enviar/recibir MIDI |
| **Altavoces o auriculares del laptop** | Monitoreo directo del audio procesado (`Realtek`) |

## Software necesario

- **Driver KORG USB-MIDI** (para que Windows detecte el KP3).
- **KORG KP3 Editor** (opcional pero recomendado para respaldo `.kpa` y verificar/editar canal MIDI).
- **VB-Audio Voicemeeter** (para capturar el audio de YouTube y pasarlo a FL Studio vía Virtual ASIO).
- **FL Studio** (plantilla de referencia guardada con la versión `25.2.5.5319`).

## Opcional: salida por TV LG (HDMI)

Si en algún momento quieres escuchar o proyectar por un **TV LG conectado por HDMI**, puedes conservar y activar el perfil [`config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml`](../../config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml). Para el mapeo inicial en laptop no hace falta.

## Consejo práctico

Conecta el KP3 por USB **antes** de abrir `KP3 Editor` o `FL Studio` para que Windows asigne correctamente el puerto MIDI.
