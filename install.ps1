# Installs dotfiles on this machine. Run from the repo root: .\install.ps1
$ErrorActionPreference = "Stop"
$root = $PSScriptRoot

# --- Alacritty ---
$alaDest = Join-Path $env:APPDATA "alacritty"
New-Item -ItemType Directory -Force -Path $alaDest | Out-Null
Copy-Item -Path (Join-Path $root "alacritty\alacritty.toml") `
          -Destination (Join-Path $alaDest "alacritty.toml") -Force
Write-Host "Installed alacritty.toml -> $alaDest" -ForegroundColor Green
Write-Host "Open a NEW Alacritty window to load it (config is read at startup)." -ForegroundColor Yellow
