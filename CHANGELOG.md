# Changelog

Todos los cambios relevantes de **KP3-Studio** se documentan en este archivo siguiendo [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y [Semantic Versioning](https://semver.org/lang/es/).

## [2.0.0-alpha.1] - Unreleased (rama `refactor/v2-foundation`)

### Added
- Estructura escalable orientada a **solo laptop** (YouTube → Voicemeeter → FL Studio + mapeo MIDI del KP3), con perfil opcional para **TV LG (HDMI)**.
- Manifiesto del estudio (`manifests/studio.manifest.json`) y checksums (`manifests/checksums.sha256`).
- Scripts PowerShell 7: `scripts/verify.ps1`, `scripts/backup.ps1` y `scripts/restore.ps1`.
- Suite de pruebas Pester (`tests/Studio.Integrity.Tests.ps1`) y workflow de CI (`.github/workflows/ci.yml`).
- Higiene del repositorio: `.gitattributes`, `.editorconfig`, `.markdownlint-cli2.jsonc`, `CONTRIBUTING.md` y `.gitignore` depurado.
- Documentación estructurada en `docs/architecture/`, `docs/guides/` y `docs/runbooks/`, reemplazando archivos vacíos.
- Diagrama de arquitectura mantenido como código en **Mermaid** (`docs/architecture/pipeline.md`).

### Changed
- Reorganizados los activos conservados con `git mv`:
  - `backups/kp3/KP3_Backup_2026-07-05.kp3.kpa` → `hardware/kp3/backups/KP3_Backup_2026-07-05.kp3.kpa`
  - `backups/voicemeeter/Voicemeeter_v0.1.xml` → `config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml`
  - `templates/flstudio/KP3_Master_Template_v0.1/KP3_Master_Template_v0.1.flp` → `daw/flstudio/templates/KP3_Master_Template_v0.1.flp`
- Optimizados los activos visuales en `docs/assets/` (`banner-kp3studio.jpg` 138.5 KB, `roadmap.jpg` 250.8 KB; reducción total de > 96% respecto a los 10.13 MB previos).
- Reescrito `README.md` corrigiendo HTML roto e inconsistencias de versiones/salidas.

### Removed
- Eliminados de la rama activa los 7 autosaves/overwritten de FL Studio que seguían rastreados en `Backup/`.
- Retirado `assets/diagrams/Pipeline_v1.0.png` (3.47 MB, logotipo incorrecto de Sony VAIO).
- Retirado `assets/banner/Arquitecturafinal.png` (2.92 MB, reemplazado por Mermaid; conservado en tag `v1-archive`).

## [1.0.0] - 2026-07-26 (archivado en tag `v1-archive`)

- Pipeline de audio digital documentado (Windows / YouTube → Voicemeeter → FL Studio a 48 kHz).
- Backup inicial de KORG KP3 (`KP3_Backup_2026-07-05.kp3.kpa`), snapshot Voicemeeter (`Voicemeeter_v0.1.xml`) y plantilla FL Studio (`KP3_Master_Template_v0.1.flp`).
- Identidad visual inicial (`banner-kp3studio-v1.png`, `roadmap.png`).

## [0.1.0] - 2026-07-05

- Creación del repositorio y estructura inicial.
