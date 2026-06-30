# Claude Session Switcher — setup on a new machine

A global **Alt+`** picker that lists active Claude Code sessions (by live terminal
window title) and switches to the chosen window. PowerShell + WPF, Windows only.
Supports mintty (Git Bash) and Alacritty — one OS window per session.

## What's here

| File | Role |
| --- | --- |
| `session-picker-daemon.ps1` | The Alt+` daemon: registers the hotkey, shows the WPF picker. Auto-starts at logon. |
| `session-start.ps1` | SessionStart hook — writes `~/.claude/session-windows/<id>.json` (hwnd+pid) for each session. |
| `prompt-submit.ps1` | UserPromptSubmit hook — writes status=running + a prompt snippet sidecar. |
| `notify-done.ps1` | Stop hook — "done" toast (BurntToast) + status sidecar; click switches to that window. |
| `handle-click.ps1` | Handler for the `clauderecall://<id>` toast-click protocol. |
| `session-picker.ps1` | Legacy standalone (non-daemon) picker. Not wired by default. |
| `install-protocol.ps1` | Registers the `clauderecall://` protocol -> `handle-click.ps1`. |
| `install-picker-daemon.ps1` | Creates the Startup shortcut so the daemon auto-starts at logon. |
| `install-appid.ps1` | Registers the toast AppId (for notifications). |
| `install-picker-shortcut.ps1` | (legacy) Startup shortcut for the standalone picker. |
| `*-diagnostic.ps1`, `test-*.ps1`, `xml-dump-test.ps1` | Diagnostics. |
| `hooks.settings.json` | The hook wiring to merge into `~/.claude/settings.json`. |

Terminal support is gated by `$terminalHostPatterns = @('mintty.exe','alacritty*')`,
duplicated in `session-start.ps1`, `session-picker-daemon.ps1` (`Test-SessionLive`),
`handle-click.ps1`, and `session-picker.ps1` — keep them in sync to add a terminal.

## Install

1. **Copy the scripts** to `~/.claude/hooks/`:
   ```powershell
   Copy-Item .\*.ps1 "$env:USERPROFILE\.claude\hooks\" -Force
   ```
2. **Wire the hooks**: merge `hooks.settings.json`'s `"hooks"` object into
   `~/.claude/settings.json` (keep your other settings).
3. **Register protocol + auto-start + toasts** (run once, from `~/.claude/hooks/`):
   ```powershell
   powershell -ExecutionPolicy Bypass -File install-protocol.ps1
   powershell -ExecutionPolicy Bypass -File install-appid.ps1
   powershell -ExecutionPolicy Bypass -File install-picker-daemon.ps1
   ```
   Requires the `BurntToast` PowerShell module for the done-notifications:
   `Install-Module BurntToast -Scope CurrentUser`.
4. **Start the daemon** now (or log out/in): run `session-picker-daemon.ps1` hidden,
   or just trigger the Startup shortcut. Press **Alt+`** to test.

Note: the daemon is long-running — after editing `session-picker-daemon.ps1` you must
kill and relaunch it (match the `-File ...session-picker-daemon.ps1` process, not your
own shell) for changes to take effect.
