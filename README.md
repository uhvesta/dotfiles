# dotfiles

Personal configuration files and install script.

## Included

### Herdr (`herdr-app/`)
- `keys.json` — Custom keybindings:
  - `cmd-shift-j` / `cmd-shift-k` — next / previous space
  - `cmd-shift-h` / `cmd-shift-l` — previous / next tab (`layout.switch` unbound)
  - `cmd-j` / `cmd-k` — next / previous agent
- `settings.json` — Dark appearance, zoom, font size, and preferences
- `layouts/board.json` & `mods/board/` — [Board](https://herdr.dev/layouts/herdrdev/board) layout

## Install

```bash
git clone https://github.com/uhvesta/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

`install.sh` copies the files into `~/.config/herdr-app` (or `$HERDR_APP_HOME` if set), backs up any modified existing files as `*.bak-<timestamp>`, and runs `herdr-app check` on each installed mod if `herdr-app` is available.
