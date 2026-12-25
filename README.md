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
    subgraph Audio["Ruta de audio (48 kHz)"]
        YT["Windows / YouTube"] --> VAIO["Voicemeeter Input (VAIO)"]
        VAIO --> ASIO["Voicemeeter Virtual ASIO"]
        ASIO --> MIX["FL Studio 25.2 (Mixer)"]
        MIX --> OUT["Altavoces / Auriculares del Laptop"]
        OUT -.->|"Opcional (HDMI)"| TV["TV LG (Intel Display Audio)"]
    end

    subgraph Control["Ruta de control MIDI (USB)"]
        KP3["KORG KAOSS PAD KP3"] -->|"USB MIDI (XY Pad / botones / fader)"| MIDI["FL Studio MIDI Settings<br/>& Link to Controller"]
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

---

## Estado actual de la guía

| Estado | Paso / Recurso | Detalle |
|---|---|---|
| ✅ | Audio de YouTube → Voicemeeter → FL Studio (**48 kHz**) | Pipeline documentado para laptop |
| ✅ | Driver KORG USB-MIDI y `RECEIVE` en KP3 Editor | Verificado en la base v1 |
| ✅ | Respaldo `.kpa` (`KP3F`) y plantilla `.flp` (`25.2.5.5319`) | Protegidos con SHA-256 en [manifests/checksums.sha256](manifests/checksums.sha256) |
| 🔄 | Mapeo MIDI real verificado control por control | Tabla lista para completar en [docs/guides/06_MIDI.md](docs/guides/06_MIDI.md) |
| 🔄 | Exportación de perfil Voicemeeter solo laptop | Pendiente guardar `laptop-default.xml` ([config/voicemeeter/README.md](config/voicemeeter/README.md)) |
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
