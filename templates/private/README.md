# Private dotfiles

The private half of my setup. It layers on top of the public repo in `~/.dotfiles`.

| File | Loaded by |
| --- | --- |
| `git/dot-gitconfig.local` | `~/.gitconfig` |
| `git/dot-gitconfig.public` | Git, for commits to the public repo |
| `zsh/dot-zshrc.local` | `~/.zshrc` |
| `homebrew/dot-Brewfile.local` | `~/.Brewfile` |
| `aws/dot-aws/config` | The AWS CLI. Move your `~/.aws/config` here if you have one |
| `blocked-words` | The checks that guard the public repo |

After adding a file, run `~/.dotfiles/scripts/link`. Keep this repo private, and keep passwords and keys out of it too.
