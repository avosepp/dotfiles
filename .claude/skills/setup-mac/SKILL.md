---
name: setup-mac
description: Set up these dotfiles on a new or existing Mac. Use when the user wants to install, bootstrap or link the dotfiles, or finish a partial setup.
---

Follow "New Mac" in `README.md`, one step at a time. It is the source of truth for the commands.

1. Find out what is already done before running anything: Homebrew, `gh auth status`, Oh My Zsh, `~/.dotfiles`, `~/.dotfiles-private`, existing links. Skip finished steps.
2. Check that `git -C ~/.dotfiles remote get-url origin` is the user's own copy. The daily sync pushes there. If it points to someone else's repo, help them create a copy from the template first.
3. If there is no private repo, use the `create-private` skill.
4. Before linking on a Mac already in use, list the real files that `scripts/link --backup` would move. Get the user's agreement, then run it. Afterwards, compare the backup with the new files and offer to carry over useful settings, sorting them with the `add-config` skill.
5. Before `brew bundle`, show what would be installed and let the user trim the Brewfile. Never run `brew bundle cleanup --force` without approval.
6. Ask the user to run anything that needs a password or a browser sign-in.
7. Finish by checking: `git config user.email` works in both repos, `git config core.hooksPath` is set in both, a new zsh starts without errors, and `scripts/check-public --all` passes.
