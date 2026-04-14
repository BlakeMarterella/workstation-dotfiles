# workstation-dotfiles

Personal dotfiles managed with [yadm](https://yadm.io). Bootstrapped automatically by [workstation-cc](https://github.com/BlakeMarterella/workstation-cc).

## Dotfiles

| File | Description | Version | Updated |
|---|---|---|---|
| [`.vimrc`](.vimrc) | Vim configuration | 0.2.0 | 2026-04-14 |
| [`.tmux.conf`](.tmux.conf) | tmux configuration | 0.1.0 | 2026-04-08 |
| [`.yadm/bootstrap`](.yadm/bootstrap) | Post-clone bootstrap: installs vim-plug | 0.1.0 | 2026-04-14 |

## Bootstrap

If workstation-cc is not available, you can bootstrap manually:

```sh
# Install yadm (macOS)
brew install yadm

# Install yadm (Linux)
# See https://yadm.io/docs/install

# Clone this repo
yadm clone https://github.com/BlakeMarterella/workstation-dotfiles
```

## Adding a dotfile

```sh
yadm add ~/.some-config-file
yadm commit -m "add .some-config-file"
yadm push
```

When adding a dotfile, add a row to the table above with the filename, description, version `0.1.0`, and today's date.

## yadm features used

- **Alternates** (`##os.Linux`, `##os.Darwin`): OS-specific file variants live alongside their defaults with a `##` suffix. yadm symlinks the correct one at bootstrap time.
- **Templates** (`.yadm/config##template`): for files that need dynamic values (hostname, username) injected at bootstrap.
- **Encrypt** (`.yadm/encrypt`): lists files to encrypt with GPG before pushing. Use for secrets that must live in `$HOME`.
