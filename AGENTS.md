# Working in this repository

Dotfiles for macOS, linked into the home folder by GNU Stow. This repository is **public**.

## Two tiers

| | Location | Holds |
| --- | --- | --- |
| Public | `~/.dotfiles` | Config anyone could use |
| Private | `~/.dotfiles-private` | Identity, employer, accounts, personal apps |

Public files load a private counterpart if it exists: `~/.gitconfig.local`, `~/.zshrc.local`, `~/.Brewfile.local`.

## Rules

1. Never put anything here that identifies a person or employer: names, emails, usernames, account IDs, internal URLs, project names. When unsure, use the private repo.
2. Never copy values from the private repo into this one, including in commit messages, comments, examples or documentation. Do not quote them in issues or pull requests either.
3. Never use `--no-verify`, weaken a check, or add an allow marker to get past a failure. Move the content instead. If it is a real false alarm, show the user and let them decide.
4. Never put passwords, tokens or keys in either repo.
5. Never change a repository's visibility, create one on GitHub, or force-push without the user's explicit approval.
6. Edit files in the repository, not their links in the home folder.

## Layout

- Each top-level folder is a Stow package that mirrors the home folder. `dot-` becomes `.`, so `zsh/dot-zshrc` is linked as `~/.zshrc`.
- `scripts`, `templates`, `.githooks` and `.claude` are not packages.
- Run `scripts/link` after adding a file. It links both repos and is safe to repeat.
- To upgrade Yazi plugins, run `yazi-plugins-upgrade`. A plain `ya pkg upgrade` can replace the links.

## Checks

- Hooks live in `.githooks` and serve both repos. A `.private-tier` file marks the private one.
- `scripts/check-public --all` scans the whole history.
- `scripts/dotfiles-sync` runs daily and commits edits to tracked files on `main`. New files must be committed by hand.
