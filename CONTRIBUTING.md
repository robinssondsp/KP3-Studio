# Guía de contribución — KP3-Studio

Gracias por mantener esta guía clara, documentada y reproducible para otros usuarios del **KORG KAOSS PAD KP3**.

## Convención de ramas

- `main`: estado estable y respaldado. No se reescribe el historial ni se trabaja directo sobre ella.
- `refactor/*`: reorganizaciones estructurales (ejemplo: `refactor/v2-foundation`).
- `feat/*`: nuevas capacidades (perfiles, mapeos MIDI, scripts de automatización).
- `docs/*`: mejoras exclusivamente de documentación.
- Tags (`v1-archive`, `v2.0.0`, etc.): instantáneas inmutables de cada hito.

## Convención de commits

Usamos [Conventional Commits](https://www.conventionalcommits.org/):

- `feat(kp3): ...` — nueva función, mapeo o perfil.
- `fix(voicemeeter): ...` — corrección de configuración o script.
- `docs(guides): ...` — cambios en documentación o diagramas Mermaid.
- `chore(repo): ...` — mantenimiento, CI, linters o `.gitignore`.
- `refactor(structure): ...` — reorganización sin cambio funcional.

## Política de binarios e imágenes

- **Diagramas técnicos:** preferir **Mermaid** dentro de `docs/architecture/` en lugar de PNGs pesados.
- **Imágenes (`docs/assets/`):** máximo **500 KB** por archivo (JPEG/PNG optimizado o WebP).
- **Respaldos binarios (`.flp`, `.kpa`, `.xml`):** cada vez que se actualice un activo protegido, regenerar hashes con:
  ```powershell
  ./scripts/verify.ps1 -UpdateChecksums
  ```
- **Prohibido versionar:** autosaves de FL Studio (`**/Backup/`), audios sin comprimir (`.wav`, `.flac`) o archivos temporales.

## Verificación local antes de hacer push

```powershell
./scripts/verify.ps1
```

Si tienes `Pester` 5 y `PSScriptAnalyzer` instalados:

```powershell
Invoke-ScriptAnalyzer -Path ./scripts, ./tests -Recurse -Severity Error, Warning
Invoke-Pester -Path ./tests
```
