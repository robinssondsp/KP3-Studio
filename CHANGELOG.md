# Changelog

Todos los cambios relevantes de **KP3-Studio** se documentan siguiendo [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y [Semantic Versioning](https://semver.org/lang/es/).

## [2.0.0-alpha.1] - Unreleased (rama `refactor/v2-foundation`)

### Added
- Registro real de pruebas y complicaciones encontradas (`docs/runbooks/08_Field_Tests.md`): `Status: Disabled` → `Open` (`48000 Hz`, `32ms`), `Voicemeeter Standard` vs `AUX Input` en Windows, `WDM` resolviendo `CABLE Output` en rojo bajo `MME`, reloj `48 kHz` en `A1` + salida Bluetooth `Headphones (P47)` en `A2`, `M` de `MAIN OUT`, entrada `VM-VAIO 1 - VM-VAIO 2`, reconexión Bluetooth resuelta con `Menu → Restart Audio Engine` y nota de ganancia (`0.0 dB`).
- Mapa MIDI real verificado desde `KP3 Editor` (`EXT.CTRL`, `Pattern 1`, Canal 1): `hardware/kp3/midi-maps/kp3_ext_ctrl_pattern1.v1.json` (`CC #049–#056`, `#093–#095`, notas `C2–D#2`).
- Enfoque redefinido como **guía práctica para convertir el KORG KAOSS PAD KP3 en controlador MIDI dentro de FL Studio**, integrando el canal de **YouTube** vía Voicemeeter en modo **solo laptop** (con perfil opcional **TV LG HDMI**).
- Guía paso a paso estructurada (`docs/guides/01_Hardware.md` a `06_MIDI.md`) y runbook de restauración/troubleshooting (`docs/runbooks/07_Restore.md`), incluyendo flujo con `Debugging log` y *Link to controller*.
- Diagrama **Mermaid** que separa explícitamente la **ruta de audio (48 kHz)** y la **ruta de control MIDI (USB)** (`docs/architecture/pipeline.md`).
- Manifiesto (`manifests/studio.manifest.json`) y checksums (`manifests/checksums.sha256`).
- Scripts PowerShell 7: `scripts/verify.ps1`, `scripts/backup.ps1` y `scripts/restore.ps1`.
- Pruebas Pester 5 (`tests/Studio.Integrity.Tests.ps1`), CI (`.github/workflows/ci.yml`), `.gitattributes`, `.editorconfig`, `.markdownlint-cli2.jsonc` y `CONTRIBUTING.md`.

### Changed
- Reorganizados los activos conservados con `git mv`:
  - `backups/kp3/KP3_Backup_2026-07-05.kp3.kpa` → `hardware/kp3/backups/KP3_Backup_2026-07-05.kp3.kpa`
  - `backups/voicemeeter/Voicemeeter_v0.1.xml` → `config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml`
  - `templates/flstudio/KP3_Master_Template_v0.1/KP3_Master_Template_v0.1.flp` → `daw/flstudio/templates/KP3_Master_Template_v0.1.flp`
- Optimizado `docs/assets/banner-kp3studio.jpg` (`138.5 KB`).
- Reescrito `README.md` como portada de guía comunitaria, sin HTML roto ni referencias a "estudio de producción".

### Removed
- Eliminados de la rama activa los 7 autosaves/overwritten de FL Studio que seguían rastreados en `Backup/`.
- Retirado `assets/diagrams/Pipeline_v1.0.png` (3.47 MB, logotipo incorrecto de Sony VAIO).
- Retirado `assets/banner/Arquitecturafinal.png` (2.92 MB, reemplazado por Mermaid; conservado en tag `v1-archive`).
- Retirado `roadmap.png` / `roadmap.jpg` (planteaba un estudio de producción completo distinto del objetivo actual; conservado en `v1-archive`).

## [1.0.0] - 2026-07-26 (archivado en tag `v1-archive`)

- Pipeline de audio digital inicial (Windows / YouTube → Voicemeeter → FL Studio a 48 kHz).
- Backup inicial de KORG KP3 (`KP3_Backup_2026-07-05.kp3.kpa`), snapshot Voicemeeter (`Voicemeeter_v0.1.xml`) y plantilla FL Studio (`KP3_Master_Template_v0.1.flp`).

## [0.1.0] - 2026-07-05

- Creación del repositorio y estructura inicial.
