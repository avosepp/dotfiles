---
name: create-private
description: Create the private dotfiles repo that layers on top of this public one. Use when ~/.dotfiles-private does not exist, or the user asks where personal or work settings should go.
---

1. If `~/.dotfiles-private` exists, stop and help the user extend it instead.
2. Ask for the name to use on commits, and their GitHub `noreply` address (from https://github.com/settings/emails). Private commits use the name. Public commits use only the handle from that address. If they want another email on private commits, change `git/dot-gitconfig.local` afterwards.
3. Run `scripts/create-private "Name" email`. It uploads nothing.
4. Help fill in `blocked-words`: employer and its short forms, clients, project code names, full name, personal domains. Use `\b` around short words. Explain that git emails, work logins, AWS accounts and profile names, the username and the computer name are detected without being listed.
5. Move work settings into it: `~/.aws/config` goes to `aws/dot-aws/config`, credential sections to `git/dot-gitconfig.local`, work variables to `zsh/dot-zshrc.local`. Never move `~/.aws/credentials`, tokens or keys.
6. Run `scripts/link --backup`, then `scripts/check-public --all` in the public repo. If a new word matches existing public history, tell the user.
7. Uploading needs the user's approval. Use `gh repo create dotfiles-private --private --source ~/.dotfiles-private --push`, then confirm with `gh repo view --json visibility`.
