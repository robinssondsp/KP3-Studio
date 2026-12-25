<p align="center">
  <img src="docs/assets/banner-kp3studio.jpg" alt="KP3 Studio Banner" width="100%">
</p>

# KP3-Studio

> Entorno de producción musical reproducible y versionado en Windows: **Solo Laptop (YouTube → Voicemeeter → FL Studio) + KORG KAOSS PAD KP3 (MIDI)**, con opción de escalar a **TV LG (HDMI)**.

**Versión actual:** `2.0.0-alpha.1` (`refactor/v2-foundation`) · **Respaldo previo:** tag `v1-archive`

---

## Arquitectura actual (Modo Solo Laptop)

```mermaid
flowchart LR
    WIN["Windows / YouTube"] --> VAIO["Voicemeeter Input (VAIO)<br/>48 kHz"]
    VAIO --> ASIO["Voicemeeter Virtual ASIO"]
    ASIO --> FL["FL Studio 25.2<br/>Mixer & Routing"]
    FL --> OUT["Altavoces / Auriculares<br/>del Laptop (Realtek)"]

    KP3["KORG KAOSS PAD KP3<br/>(USB MIDI)"] <-->|"MIDI CC / XY Pad / Sync"| FL

    OUT -.->|"Perfil opcional (HDMI)"| TV["TV LG<br/>(Intel Display Audio)"]
```

Detalle completo y evolución en [docs/architecture/pipeline.md](docs/architecture/pipeline.md).

---

## Estado de componentes

| Estado | Componente | Referencia |
|---|---|---|
| ✅ | Estándar de audio **48 kHz** (Windows / Voicemeeter / FL Studio) | [config/windows/audio-baseline.md](config/windows/audio-baseline.md) |
| ✅ | Flujo digital YouTube → Voicemeeter Virtual ASIO → FL Studio | [docs/guides/03_Voicemeeter.md](docs/guides/03_Voicemeeter.md) |
| ✅ | Driver KORG USB-MIDI y `RECEIVE` en KP3 Editor verificados | [docs/guides/04_KP3.md](docs/guides/04_KP3.md) |
| ✅ | Backup KP3 (`KP3F`) y plantilla FL Studio `25.2.5.5319` (`FLhd`) verificados | [manifests/studio.manifest.json](manifests/studio.manifest.json) |
| 🔄 | Exportación del perfil Voicemeeter **solo laptop** (`laptop-default.xml`) | [config/voicemeeter/README.md](config/voicemeeter/README.md) |
| 🔄 | Mapeo MIDI real del KP3 (XY Pad, FX Depth, Hold) | [docs/guides/06_MIDI.md](docs/guides/06_MIDI.md) |
| 🟡 | Perfil opcional **TV LG (HDMI)** conservado y documentado | [config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml](config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml) |
| ⏳ | Enrutamiento de audio Send/Return hacia KP3 (v3.0) | [docs/architecture/pipeline.md](docs/architecture/pipeline.md) |

---

## Estructura del repositorio

```text
KP3-Studio/
├── .github/workflows/ci.yml           # CI: integridad, PSScriptAnalyzer, Pester, markdownlint
├── config/
│   ├── voicemeeter/                   # README + profiles/ (hdmi-lg-tv.v0.1.xml y futuro laptop-default.xml)
│   └── windows/                       # Configuración base de audio 48 kHz
├── hardware/
│   └── kp3/
│       ├── backups/                   # KP3_Backup_2026-07-05.kp3.kpa
│       └── midi-maps/                 # Futuros mapeos MIDI del KP3
├── daw/
│   └── flstudio/
│       └── templates/                 # KP3_Master_Template_v0.1.flp
├── docs/
│   ├── architecture/                  # Diagramas Mermaid y decisiones de diseño
│   ├── guides/                        # Guías 01_Hardware .. 06_MIDI
│   ├── runbooks/                      # 07_Restore y troubleshooting
│   └── assets/                        # Banner y roadmap optimizados
├── manifests/
│   ├── studio.manifest.json           # Inventario versionado del estudio
│   └── checksums.sha256               # Integridad SHA-256 de activos binarios/config
├── scripts/
│   ├── verify.ps1                     # Verificación de integridad, cabeceras, enlaces e imágenes
│   ├── backup.ps1                     # Respaldo controlado hacia una carpeta de destino
│   └── restore.ps1                    # Restauración segura (dry-run por defecto)
├── tests/
│   └── Studio.Integrity.Tests.ps1     # Suite Pester 5
├── CHANGELOG.md
├── CONTRIBUTING.md
└── README.md
```

---

## Inicio rápido y verificación

Requisitos locales: **Windows**, **PowerShell 7 (`pwsh`)** y **Git**.

```powershell
# Verificar integridad de archivos, cabeceras binarias, checksums, enlaces e imágenes
./scripts/verify.ps1

# Simular una restauración segura (sin modificar archivos)
./scripts/restore.ps1 -TargetDir "$env:USERPROFILE\Documents\KP3-Studio-Restore"

# Simular un respaldo de los activos del estudio
./scripts/backup.ps1 -DestinationDir "$env:USERPROFILE\Documents\KP3-Studio-Backup"
```

---

## Hoja de ruta

<p align="center">
  <img src="docs/assets/roadmap.jpg" alt="Roadmap General de KP3 Studio" width="100%">
</p>

> La imagen superior refleja la visión original (`v1-archive`). La secuencia operativa actual prioriza primero **solo laptop + mapeo MIDI del KP3** (v2.x) antes de incorporar hardware de audio externo (v3.0).

---

## Documentación

- [Guía de hardware](docs/guides/01_Hardware.md)
- [Configuración Windows](docs/guides/02_Windows.md)
- [Voicemeeter y perfiles (Laptop / TV LG)](docs/guides/03_Voicemeeter.md)
- [KORG KAOSS PAD KP3](docs/guides/04_KP3.md)
- [FL Studio](docs/guides/05_FLStudio.md)
- [Mapeo MIDI](docs/guides/06_MIDI.md)
- [Runbook de restauración](docs/runbooks/07_Restore.md)
- [Guía de contribución](CONTRIBUTING.md)
- [Historial de cambios](CHANGELOG.md)

---

## Autor

**Robinsson De Sousa Pérez** — Uruguay
