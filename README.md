# SessionSwitcher × Alacritty

Windows setup for running Claude Code in **Alacritty** with a global **Alt+`** session
switcher. Clone on a new machine and follow each folder's steps.

## `alacritty/` — terminal config

`alacritty/alacritty.toml` matches Git Bash/mintty habits and gives Claude Code the
right Enter behavior:

| Keys | Action |
| --- | --- |
| `Ctrl+Insert` | copy selection |
| `Shift+Insert` | paste clipboard |
| select text | auto-copies to clipboard |
| `Shift+Enter` | newline in the prompt (sends LF) |
| `Enter` / `NumpadEnter` | submit (sends CR) |
| `Ctrl+Shift+C` / `Ctrl+Shift+V` | copy / paste |

**Why Alacritty:** it's a ConPTY terminal, so hold-mode `/voice` works across concurrent
Claude Code sessions (mintty glitches it); it's stable; and it's one OS window per
session, so one crash can't take down the others.

**Install:** run `.\install.ps1` (copies the config to `%APPDATA%\alacritty\`), then open
a **new** Alacritty window (config is read at startup).

## `session-switcher/` — the Alt+` picker

Global hotkey that lists active Claude sessions by live terminal-window title and
switches to the chosen window. Supports mintty + Alacritty (one window per session).
See [`session-switcher/SETUP.md`](session-switcher/SETUP.md) for full install steps
(copy scripts to `~/.claude/hooks/`, merge `hooks.settings.json`, run the installers).
