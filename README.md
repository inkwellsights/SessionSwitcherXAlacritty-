# dotfiles

Personal machine setup. Clone on a new computer and run the installers.

## Alacritty (Windows) — Claude Code terminal

`alacritty/alacritty.toml` configures Alacritty to match Git Bash/mintty habits and
give Claude Code the right Enter behavior:

| Keys | Action |
| --- | --- |
| `Ctrl+Insert` | copy selection |
| `Shift+Insert` | paste clipboard |
| select text | auto-copies to clipboard |
| `Shift+Enter` | newline in the prompt (sends LF) |
| `Enter` / `NumpadEnter` | submit (sends CR) |
| `Ctrl+Shift+C` / `Ctrl+Shift+V` | copy / paste |

**Why Alacritty:** it's a ConPTY terminal, so hold-mode `/voice` works across
concurrent Claude Code sessions (mintty glitches it); it's stable; and it's one OS
window per session, so one crash can't take down the others.

### Install

```powershell
.\install.ps1
```

Or copy `alacritty/alacritty.toml` to `%APPDATA%\alacritty\alacritty.toml` manually.
Alacritty reads its config at window startup, so **open a new window** afterward.
