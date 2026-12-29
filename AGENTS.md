# Repository Guidelines

## Project Structure

This repository stores Windows presets in `presets/tequila/` and `presets/vodka/`. The local installations are `Tequila-0.7.2/` (updated to 0.8.1) and `VODKA-0.9.2/`. Treat the launchers and their generated configuration as local dependencies. Keep changes scoped to the affected package.

- Keep compiled shaders in `shader-replace/` beside the runtime. Preserve the matching `D3D12/`, `dlss/`, and `streamline/` directories.
- Tequila includes an optional native renderer in `native/`. VODKA includes Bash helpers and setup instructions in `linux/`.
- Protect saves under `data/7952987A/saves/`. Keep personal settings, `backups/`, `cache/`, `logs/`, and `webview/` out of submissions.

## Build and Local Development

There is no build step for the presets. Building a runtime requires its upstream source checkout.

Preview the restore script in PowerShell 7 with `./scripts/Restore-Preset.ps1 -InstallDir ./VODKA-0.9.2 -WhatIf`. Use a disposable directory when testing writes. Check that paths survive and that backups contain the original files.

From the workspace root, run `.\Tequila-0.7.2\tequila-launcher.exe` or `.\VODKA-0.9.2\vodka-launcher.exe` in PowerShell to open the corresponding launcher.

From either package directory, run these checks before and after editing.

```powershell
Get-Content -Raw .\launcher-config.json | ConvertFrom-Json | Out-Null
.\scripts\get-runtimes.ps1 -Components D3D12 -WhatIf
```

The first command checks JSON syntax. The second verifies installed D3D12 files and previews any needed download without changing files.

## Coding Style and Naming

Use four spaces for PowerShell and Bash. Follow `Verb-Noun` for PowerShell functions such as `New-RuntimeFile` and `snake_case` for Bash functions such as `linux_path`. Use two spaces and `camelCase` keys in launcher JSON. Preserve SHA-256 and publisher checks when updating runtime definitions.

## Testing Guidelines

Neither package includes an automated test suite or coverage target. Smoke-test the changed feature, restart the launcher to confirm settings persist, and check `logs/launcher.log` for new errors. For Linux changes, run `bash linux/setup.sh --check` from `VODKA-0.9.2/` on Linux.

## Commits and Pull Requests

Use a short, imperative subject naming the package, such as `VODKA: Validate runtime destinations`. Review staged files against the allowlist in `.gitignore`. In pull requests, describe the change, link any related issue, and list checks and results. Include screenshots for visible changes and redact personal paths.
