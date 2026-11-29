# dotfiles

Personal configuration files and install script.

## Included

### Herdr (`herdr-app/`)
- `keys.json` — Custom keybindings:
  - `cmd-shift-j` / `cmd-shift-k` — next / previous space
  - `cmd-shift-h` / `cmd-shift-l` — previous / next tab (`layout.switch` unbound)
  - `cmd-j` / `cmd-k` — next / previous agent
- `settings.json` — Dark appearance, zoom, font size, and preferences

## Install

### One-liner (downloads to a temp directory, installs, and cleans up)

```bash
curl -fsSL https://raw.githubusercontent.com/uhvesta/dotfiles/main/install.sh | bash
```

### Or clone and run locally

```bash
git clone https://github.com/uhvesta/dotfiles.git ~/dotfiles && ~/dotfiles/install.sh
```

`install.sh` copies the files into `~/.config/herdr-app` (or `$HERDR_APP_HOME` if set), backs up any modified existing files as `*.bak-<timestamp>`, and runs `herdr-app check` on each installed mod if `herdr-app` is available.
