# Repository Guidelines

## First Run for AI Assistants

Read [README.md](README.md) and [the restore script](scripts/Restore-Preset.ps1) before setup. A fresh clone contains presets and launcher helpers. The game, runtime packages and generated configuration are separate dependencies.

1. Inspect the requested installation and existing `launcher-config.json` first. Ask only for missing information. The README links to a user-supplied third-party page. Treat the link as unverified and prefer an existing local copy.
2. Identify `paths.gameDir` by `game_scarlett_master.exe`. For `-InstallDir`, locate the matching launcher and runtime pair. If the configuration is missing, finish portable launcher setup first.
3. Run the README checks and preview with `-WhatIf`. Report missing files, intended changes and the next step. Preserve bindings unless requested. Distinguish preview, applied settings and tested gameplay.

## Project Structure

Windows presets live in `presets/tequila/` and `presets/vodka/`. Example installations use `Tequila-0.7.2/` (updated to 0.8.1) and `VODKA-0.9.2/`. Verify actual paths on each machine.

- Keep compiled shaders in `shader-replace/` beside the runtime. Preserve the matching `D3D12/`, `dlss/`, and `streamline/` directories.
- Protect saves under `data/7952987A/saves/`. Keep personal settings, `backups/`, `cache/`, `logs/`, and `webview/` out of submissions.

## Build and Local Development

Presets require no build. Runtime builds require upstream source.

Preview in PowerShell 7 with `./scripts/Restore-Preset.ps1 -InstallDir ./VODKA-0.9.2 -WhatIf`. Test writes in a disposable directory. Verify path preservation and backups.

From a configured package directory, check JSON syntax and preview D3D12 verification.

```powershell
Get-Content -Raw .\launcher-config.json | ConvertFrom-Json | Out-Null
.\scripts\get-runtimes.ps1 -Components D3D12 -WhatIf
```

## Coding Style and Naming

Use four spaces for PowerShell and Bash. Follow `Verb-Noun` for PowerShell functions such as `New-RuntimeFile` and `snake_case` for Bash functions such as `linux_path`. Use two spaces and `camelCase` keys in launcher JSON. Preserve SHA-256 and publisher checks when updating runtime definitions.

## Testing Guidelines

Neither package includes an automated test suite or coverage target. Smoke-test the changed feature, restart the launcher to confirm settings persist, and check `logs/launcher.log` for new errors. For Linux changes, run `bash linux/setup.sh --check` from `VODKA-0.9.2/` on Linux.

## Commits and Pull Requests

Use a short, imperative subject naming the package, such as `VODKA: Validate runtime destinations`. Review staged files against the allowlist in `.gitignore`. In pull requests, describe the change, link any related issue, and list checks and results. Include screenshots for visible changes and redact personal paths.
