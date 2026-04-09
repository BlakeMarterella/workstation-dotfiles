# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Purpose

Personal dotfiles repo, managed by [yadm](https://yadm.io). Files here map directly to `$HOME` — the repo root is treated as `$HOME` by yadm. Bootstrapped by the [workstation-cc](https://github.com/marterella/workstation-cc) installer.

## Structure

All dotfiles sit at the repo root, mirroring their `$HOME` location. yadm-specific config lives in `.yadm/`.

```
.vimrc
.tmux.conf
.yadm/
  bootstrap          # Script run after yadm clone (install plugins, etc.)
  encrypt            # List of files to encrypt with GPG
  config##template   # yadm config template (if needed)
```

Files inside `~/.config/` (XDG) are committed at their relative path from `$HOME`, e.g. `.config/nvim/init.lua`.

## yadm alternates

To provide OS-specific or host-specific variants of a file, add a `##` suffix:

```
.vimrc                  # default, used if no alternate matches
.vimrc##os.Darwin       # macOS only
.vimrc##os.Linux        # Linux only
.vimrc##hostname.devbox # specific host
```

yadm selects and symlinks the best match at bootstrap. Always keep a plain default alongside any alternates.

## Dotfiles versioning

The dotfiles table in `README.md` tracks each file with its own version. Columns: `File` (linked), `Description`, `Version`, `Updated`.

**When to bump a file's version:**
- **patch** (`0.1.0` → `0.1.1`): minor edits (tweaking a setting, adding a comment)
- **minor** (`0.1.0` → `0.2.0`): meaningful behavior change (new plugin, restructured config)
- **major** (`0.1.0` → `1.0.0`): complete rewrite or breaking change

**When editing a dotfile**, update its row in the same commit: bump `Version` and set `Updated` to today's date (`YYYY-MM-DD`).

**When adding a dotfile**, add a row starting at `0.1.0` with today's date, and add the file via `yadm add`.

## Key constraints

- Never commit secrets in plaintext. Use `.yadm/encrypt` to list files that should be GPG-encrypted.
- Keep alternates paired with a plain default so bootstrap works on unknown systems.
- `.yadm/bootstrap` should be idempotent — safe to run multiple times.
