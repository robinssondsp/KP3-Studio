<p align="center">
  <img src="docs/assets/banner-kp3studio.jpg" alt="KP3 Studio Banner" width="100%">
</p>

# KP3-Studio — Guía KP3 como Controlador MIDI en FL Studio

> Guía práctica y documentada para **convertir tu KORG KAOSS PAD KP3 en un controlador MIDI para FL Studio**, trayendo el audio de **YouTube** al Mixer en tiempo real desde un **laptop con Windows** (con opción de escalar la salida a **TV LG por HDMI**).

**Versión:** `2.0.0-alpha.1` (`refactor/v2-foundation`) · **Archivo histórico:** tag `v1-archive`

---

## ¿Para quién es esta guía?

Esta guía **no** busca diseñar un estudio de producción completo. Está hecha específicamente para personas que:

- Ya tienen un **KORG KAOSS PAD KP3**, pero todavía no han logrado **mapearlo como controlador MIDI en FL Studio**.
- Quieren **usar el canal de YouTube** (beats, pistas de referencia, stems o jams) dentro del Mixer de FL Studio para controlarlo y procesarlo en vivo desde el KP3.
- Quieren empezar **solo con un laptop y cable USB**, sin comprar una interfaz de audio externa.

---

## Cómo funciona (Audio + Control MIDI)

```mermaid
flowchart LR
    subgraph Audio["Ruta de audio sin eco (48 kHz)"]
        YT["Windows / YouTube"] --> CI["CABLE Input<br/>(VB-Audio Virtual Cable)"]
        CI --> SI1["Voicemeeter Standard<br/>Stereo Input 1 (WDM, B ON / A OFF)"]
        SI1 --> ASIO["Voicemeeter Virtual ASIO<br/>Status: Open 48 kHz"]
        ASIO --> MIX["FL Studio 25.2<br/>Mixer: Youtube in -> Master"]
        MIX --> VI["Voicemeeter Standard<br/>VIRTUAL INPUT (A ON / B OFF)"]
        VI --> A1["A1: Realtek (MME, 48 kHz)<br/>Reloj maestro"]
        VI --> A2["A2: Headphones P47 (MME)<br/>Salida Bluetooth"]
        A1 -.->|"Opcional (HDMI)"| TV["TV LG (Intel Display Audio)"]
    end

    subgraph Control["Ruta de control MIDI (USB)"]
        KP3["KORG KP3 (EXT.CTRL)<br/>SHIFT + PROG 8"] -->|"CC #049-#056, #093-#095<br/>Notas C2-D#2 (+ XY Pad)"| MIDI["FL Studio MIDI Settings<br/>& Link to Controller"]
        MIDI --> MIX
    end
```

Detalle técnico completo en [docs/architecture/pipeline.md](docs/architecture/pipeline.md).

---

## Ruta de lectura paso a paso

Sigue la guía en orden para dejar funcionando YouTube + FL Studio + KP3 como controlador:

1. **[Hardware y requisitos](docs/guides/01_Hardware.md)** — qué necesitas en modo solo laptop (y qué es opcional para TV LG).
2. **[Preparar Windows y driver KORG](docs/guides/02_Windows.md)** — frecuencia **48 kHz**, dispositivo predeterminado y USB-MIDI.
3. **[Enrutar YouTube con Voicemeeter](docs/guides/03_Voicemeeter.md)** — enviar YouTube hacia FL Studio sin latencia excesiva.
4. **[Preparar y respaldar tu KP3](docs/guides/04_KP3.md)** — verificar conexión con `KP3 Editor` y proteger tu `.kpa` antes de mapear.
5. **[Configurar FL Studio](docs/guides/05_FLStudio.md)** — `Voicemeeter Virtual ASIO`, canal de YouTube en el Mixer y habilitación MIDI.
6. **[Mapear el KP3 como controlador MIDI](docs/guides/06_MIDI.md)** — cómo leer tus mensajes MIDI reales en FL Studio (`Debugging log`), usar *Link to controller* y documentar tu mapa.
7. **[Restauración y solución de problemas](docs/runbooks/07_Restore.md)** — fallos comunes al mapear el KP3 o traer YouTube.
8. **[Registro de pruebas reales y complicaciones](docs/runbooks/08_Field_Tests.md)** — bitácora completa de nuestra puesta en marcha real (`Status: Disabled`, `WDM` vs `MME`, Bluetooth `44.1 kHz`, Mute `M` de `MAIN OUT`, etc.).

---

## Estado actual de la guía

| Estado | Paso / Recurso | Detalle |
|---|---|---|
| ✅ | Audio YouTube → `WDM: CABLE Output` → Voicemeeter Standard → FL Studio (**`Status: Open` 48 kHz**) | Verificado en [docs/runbooks/08_Field_Tests.md](docs/runbooks/08_Field_Tests.md) |
| ✅ | Driver KORG USB-MIDI, `KP3 Editor` (`RECEIVE`/`TRANSMIT`) y FL Studio MIDI | Verificado |
| ✅ | Mapa real `EXT.CTRL` (`CC #049–#056`, `#093–#095`, `C2–D#2`) | [hardware/kp3/midi-maps/kp3_ext_ctrl_pattern1.v1.json](hardware/kp3/midi-maps/kp3_ext_ctrl_pattern1.v1.json) |
| ✅ | Salida Bluetooth `Headphones (P47)` en `A2` manteniendo `A1` en `48 kHz` | [docs/guides/03_Voicemeeter.md](docs/guides/03_Voicemeeter.md) |
| ✅ | Respaldo `.kpa` (`KP3F`) y plantilla `.flp` (`25.2.5.5319`) | Protegidos con SHA-256 en [manifests/checksums.sha256](manifests/checksums.sha256) |
| 🔄 | Lectura exacta de `Pad Assign` (X/Y) y `Pad Touch` en `KP3 Editor` / `Debugging log` | Pendiente en [docs/guides/06_MIDI.md](docs/guides/06_MIDI.md) |
| 🔄 | Exportación del perfil Voicemeeter Standard funcional (`laptop-cable-bt-p47.xml`) | Pendiente en [config/voicemeeter/README.md](config/voicemeeter/README.md) |
| 🟡 | Perfil opcional **TV LG (HDMI)** | Conservado en [config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml](config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml) |

---

## Estructura del repositorio

```text
KP3-Studio/
├── .github/workflows/ci.yml           # Validación automática (integridad, scripts y Markdown)
├── config/
│   ├── voicemeeter/                   # README + profiles/ (opcional hdmi-lg-tv.v0.1.xml)
│   └── windows/                       # Checklist base de audio 48 kHz
├── hardware/
│   └── kp3/
│       ├── backups/                   # KP3_Backup_2026-07-05.kp3.kpa
│       └── midi-maps/                 # Tus futuros mapeos y presets MIDI del KP3
├── daw/
│   └── flstudio/
│       └── templates/                 # KP3_Master_Template_v0.1.flp
├── docs/
│   ├── architecture/                  # Diagrama Mermaid de audio + control MIDI
│   ├── guides/                        # Guía paso a paso (01_Hardware .. 06_MIDI)
│   ├── runbooks/                      # 07_Restore y troubleshooting
│   └── assets/                        # Banner optimizado
├── manifests/
│   ├── studio.manifest.json           # Metadatos y activos protegidos
│   └── checksums.sha256               # Integridad SHA-256
├── scripts/
│   ├── verify.ps1                     # Valida cabeceras, checksums, XML, enlaces e imágenes
│   ├── backup.ps1                     # Copia de seguridad (dry-run por defecto)
│   └── restore.ps1                    # Restauración segura (dry-run por defecto)
├── tests/
│   └── Studio.Integrity.Tests.ps1     # Pruebas Pester 5
├── CHANGELOG.md
├── CONTRIBUTING.md
└── README.md
```

---

## Verificación rápida

En PowerShell 7 desde la raíz del repositorio:

```powershell
./scripts/verify.ps1
```

---

## Contribuciones y referencias

Si tienes un **KP3** y ya probaste mapeos específicos (canal MIDI, CC del XY Pad, botones o scripts para FL Studio), revisa [CONTRIBUTING.md](CONTRIBUTING.md) para compartir tus hallazgos y ayudar a otros usuarios.

- [Historial de cambios](CHANGELOG.md)
- **Autor:** Robinsson De Sousa Pérez — Uruguay
