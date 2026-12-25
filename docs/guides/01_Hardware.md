# 01 — Hardware

## Equipamiento actual (Modo Solo Laptop)

| Componente | Rol | Estado |
|---|---|---|
| **Laptop Windows** | Host principal (YouTube, Voicemeeter, FL Studio) | ✅ Base |
| **Altavoces / auriculares del laptop (Realtek)** | Salida principal de monitoreo | ✅ Base |
| **KORG KAOSS PAD KP3** | Controlador MIDI (XY Pad / FX / botones) y futura unidad FX externa | 🔄 USB MIDI verificado |

## Equipamiento opcional (Escalamiento)

| Componente | Rol | Perfil asociado |
|---|---|---|
| **TV LG (HDMI / Intel Display Audio)** | Salida/monitor externo opcional | [`config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml`](../../config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml) |
| **Interfaz de audio externa** | Futuro Send/Return de audio hacia KP3 | Pendiente (v3.0) |

## Notas de conexión

- Conecta el **KP3 por USB** antes de abrir **KP3 Editor** o **FL Studio** para que Windows enumere correctamente el puerto MIDI.
- En modo solo laptop no se requieren cables de audio externos para el mapeo MIDI.
