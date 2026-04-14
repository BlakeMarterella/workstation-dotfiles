# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Purpose

Personal dotfiles repo, managed by [yadm](https://yadm.io). Files here map directly to `$HOME` — the repo root is treated as `$HOME` by yadm. Bootstrapped by the [workstation-cc](https://github.com/BlakeMarterella/workstation-cc) installer.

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

## README documentation

The `README.md` serves as the human-facing index for this repo. Keep it accurate and in sync with the actual dotfiles.

**Dotfiles table** — one row per tracked dotfile:
- `File`: filename linked to its path in the repo (e.g. `[`.vimrc`](.vimrc)`)
- `Description`: one-line summary of what the file configures
- `Version`: semver, starting at `0.1.0` (see versioning rules above)
- `Updated`: date of last change in `YYYY-MM-DD` format

**Bootstrap section** — keep the `yadm clone` URL pointing at the correct GitHub repo.

**Adding a dotfile**: add a row to the table with version `0.1.0` and today's date in the same commit as the file itself.

**Editing a dotfile**: bump `Version` and update `Updated` in the same commit.

Do not add extra sections or prose to `README.md` beyond what is already there unless explicitly asked.

## Key constraints

- Never commit secrets in plaintext. Use `.yadm/encrypt` to list files that should be GPG-encrypted.
- Keep alternates paired with a plain default so bootstrap works on unknown systems.
- `.yadm/bootstrap` should be idempotent — safe to run multiple times.
