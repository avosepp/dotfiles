<div align="center">

# dotfiles

My macOS config files, managed with GNU Stow.

![macOS](https://img.shields.io/badge/macOS-Apple_Silicon-000000?style=flat-square&logo=apple&logoColor=white)
![GNU Stow](https://img.shields.io/badge/managed_with-GNU_Stow-4B275F?style=flat-square&logo=gnu&logoColor=white)
![Homebrew](https://img.shields.io/badge/packages-Homebrew-FBB040?style=flat-square&logo=homebrew&logoColor=black)
![Neovim](https://img.shields.io/badge/editor-Neovim-57A143?style=flat-square&logo=neovim&logoColor=white)
![Zsh](https://img.shields.io/badge/shell-zsh-F15A24?style=flat-square&logo=zsh&logoColor=white)

[Using this repo](#using-this-repo) ·
[New Mac](#new-mac) ·
[What's inside](#whats-inside) ·
[Shortcuts](#shortcuts) ·
[Everyday tasks](#everyday-tasks) ·
[Automation](#automation) ·
[Privacy](#privacy) ·
[Claude](#using-claude) ·
[Troubleshooting](#troubleshooting)

</div>

---

## How it works

The config is split across two repositories. This one has the general settings. A second, private one has names, emails, work settings and personal apps. The files here load their private counterparts if they exist, and work without them.

```mermaid
flowchart LR
    subgraph pub["~/.dotfiles (public)"]
        A["git/dot-gitconfig"]
        B["zsh/dot-zshrc"]
        C["homebrew/dot-Brewfile"]
    end
    subgraph priv["~/.dotfiles-private (private)"]
        D["git/dot-gitconfig.local"]
        E["zsh/dot-zshrc.local"]
        F["homebrew/dot-Brewfile.local"]
        G["aws/dot-aws/config"]
    end
    A -- loads --> D
    B -- loads --> E
    C -- loads --> F
```

Each top-level folder is a [Stow](https://www.gnu.org/software/stow/) **package** that mirrors the home folder. Stow links the files into place, so editing `~/.zshrc` edits this repository. `dot-` at the start of a name becomes `.` in the home folder.

## Using this repo

1. Click **Use this template** on GitHub to create your own copy. The daily sync pushes to whichever repo you cloned, so it needs to be one you own.
2. Follow [New Mac](#new-mac). The same steps work on a Mac that is already set up. Existing config files are moved to `~/dotfiles-backup`.
3. Edit the [Brewfile](homebrew/dot-Brewfile) before you install from it. It installs everything I use.

## New Mac

> [!IMPORTANT]
> Clone to `~/.dotfiles` and `~/.dotfiles-private`. The scripts expect those locations.

**1. Install Homebrew**

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
```

**2. Sign in to GitHub and clone**

```bash
brew install stow gh gitleaks
gh auth login
gh repo clone <you>/dotfiles ~/.dotfiles
```

**3. Add your private repo**

If you already have one:

```bash
gh repo clone <you>/dotfiles-private ~/.dotfiles-private
```

If not, create one. Use your GitHub `noreply` address, found under GitHub's email settings. Public commits then show only your GitHub handle:

```bash
~/.dotfiles/scripts/create-private "Your Name" 12345+you@users.noreply.github.com
```

Then list your employer, projects and full name in `~/.dotfiles-private/blocked-words`, and upload it:

```bash
gh repo create dotfiles-private --private --source ~/.dotfiles-private --push
```

**4. Link everything.** This also downloads [Oh My Zsh](https://ohmyz.sh) if it is missing, and turns on the commit and push checks.

```bash
~/.dotfiles/scripts/link --backup
```

**5. Install the apps.** Sign in to the App Store first if your Brewfile includes its apps.

```bash
brew bundle --file ~/.Brewfile
```

**6. Turn on the daily sync**

```bash
launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.dotfiles.sync.plist
```

**7. Open a new terminal**, then finish up:

- [ ] Run `git push` once in `~/.dotfiles`, so Git Credential Manager can sign you in
- [ ] Open `nvim` and let it install its plugins
- [ ] For .NET support in Neovim, run `dotnet tool install --global roslyn-language-server --prerelease`
- [ ] Run `awsctx` to sign in to AWS, if your private repo has an AWS config

## What's inside

| Package | Links to | What it sets up |
| --- | --- | --- |
| [`config`](config/dot-config) | `~/.config/` | Neovim, Yazi, ranger, lazygit, GitHub CLI, thefuck |
| [`ghostty`](ghostty/dot-config/ghostty) | `~/.config/ghostty/` | Terminal, including the quick terminal shortcut |
| [`git`](git) | `~/.gitconfig`, `~/.gitignore` | delta diffs, fast-forward merges, global ignores |
| [`homebrew`](homebrew/dot-Brewfile) | `~/.Brewfile` | Formulae, casks, App Store apps, VS Code extensions |
| [`launchd`](launchd/Library/LaunchAgents) | `~/Library/LaunchAgents/` | Schedule for the daily sync |
| [`starship`](starship/dot-config/starship.toml) | `~/.config/starship.toml` | Prompt with Kubernetes context |
| [`stow`](stow/dot-stowrc) | `~/.stowrc` | Default options for Stow |
| [`zsh`](zsh) | `~/.zshrc`, `~/.zsh/` | Shell, aliases, functions, completions |

Not packages: [`.githooks`](.githooks), [`scripts`](scripts), [`templates`](templates) and [`.claude`](.claude) are used in place.

## Shortcuts

<details open>
<summary><b>Shell</b></summary>

| Command | What it does |
| --- | --- |
| `y` | Open Yazi, and stay in the folder you quit from |
| `lg` | Open lazygit |
| `fgc` | Browse git commits with a preview |
| `awsctx` | Pick an AWS profile and sign in if needed. `awsctx -` switches back |
| `cd`, `cdi` | zoxide: jump to a folder by partial name, or pick from a list |
| `vim`, `vi` | Open Neovim |
| `fuck` | Correct the last command |
| `yazi-plugins-upgrade` | Upgrade the Yazi plugins stored here |

</details>

<details>
<summary><b>Keys</b></summary>

| Where | Key | What it does |
| --- | --- | --- |
| Anywhere | <kbd>Ctrl</kbd> <kbd>`</kbd> | Show or hide the Ghostty quick terminal |
| Shell | <kbd>Ctrl</kbd> <kbd>R</kbd> | Search history. <kbd>Ctrl</kbd> <kbd>Y</kbd> copies the selected command |
| Shell | <kbd>Ctrl</kbd> <kbd>T</kbd> | Find a file. <kbd>Ctrl</kbd> <kbd>/</kbd> toggles the preview |
| Shell | <kbd>Alt</kbd> <kbd>C</kbd> | Find a folder and go to it |
| lazygit | <kbd>?</kbd> | List the keys for the current panel |
| lazygit | <kbd>\|</kbd> | Switch between delta and plain diffs |
| Neovim | <kbd>Space</kbd> <kbd>?</kbd> | Search all shortcuts |
| Neovim | <kbd>Space</kbd> <kbd>f</kbd> <kbd>f</kbd> | Find a file |
| Neovim | <kbd>Space</kbd> <kbd>f</kbd> <kbd>g</kbd> | Search text in the project |
| Neovim | <kbd>Space</kbd> <kbd>f</kbd> <kbd>b</kbd> | Switch between open files |
| Neovim | <kbd>Space</kbd> <kbd>f</kbd> <kbd>d</kbd> | List errors and warnings |
| Neovim | <kbd>g</kbd> <kbd>d</kbd> | Go to definition |
| Neovim | <kbd>g</kbd> <kbd>r</kbd> <kbd>r</kbd>, <kbd>g</kbd> <kbd>r</kbd> <kbd>n</kbd>, <kbd>g</kbd> <kbd>r</kbd> <kbd>a</kbd> | Find references, rename, suggested fixes |
| Neovim | <kbd>K</kbd> | Show documentation |
| Neovim | <kbd>Space</kbd> <kbd>c</kbd> <kbd>f</kbd> | Format the file |
| Neovim | <kbd>Space</kbd> <kbd>a</kbd>, <kbd>Space</kbd> <kbd>h</kbd> | Harpoon: add this file, show the list |
| Neovim | <kbd>Space</kbd> <kbd>1</kbd> to <kbd>4</kbd> | Harpoon: go to that file |
| Neovim | <kbd>Space</kbd> <kbd>e</kbd> | Open Yazi in a side panel |
| Neovim | <kbd>Space</kbd> <kbd>-</kbd> | Open Yazi at the current file |
| Neovim | <kbd>Space</kbd> <kbd>c</kbd> <kbd>w</kbd> | Open Yazi in the working directory |
| Neovim | <kbd>Ctrl</kbd> <kbd>↑</kbd> | Resume the last Yazi session |
| Neovim | <kbd>Space</kbd> <kbd>c</kbd> <kbd>c</kbd> | Show or hide Claude Code |
| Neovim | <kbd>Ctrl</kbd> <kbd>w</kbd> then <kbd>h</kbd> or <kbd>l</kbd> | Move between Claude and the editor. <kbd>Ctrl</kbd> <kbd>,</kbd> also works |
| Neovim | <kbd>Space</kbd> <kbd>c</kbd> <kbd>s</kbd> | Send the file or selection to Claude |
| Neovim | <kbd>Space</kbd> <kbd>c</kbd> <kbd>r</kbd> | Resume a Claude conversation |
| Neovim | <kbd>Space</kbd> <kbd>c</kbd> <kbd>y</kbd>, <kbd>Space</kbd> <kbd>c</kbd> <kbd>n</kbd> | Accept or reject a change from Claude |
| Yazi | <kbd>1</kbd> to <kbd>9</kbd> | Start a relative motion, such as `5j` |

</details>

## Everyday tasks

<details>
<summary><b>Change a setting</b></summary>

Edit the file as usual. The daily sync commits and pushes it.

</details>

<details>
<summary><b>Add a file or a new package</b></summary>

Mirror the path from the home folder and replace the leading `.` with `dot-`:

```bash
cd ~/.dotfiles
mkdir -p newapp/dot-config/newapp
mv ~/.config/newapp/settings.toml newapp/dot-config/newapp/
scripts/link
git add newapp && git commit -m "Add newapp"
```

The daily sync never adds new files, so commit them yourself the first time. Run `scripts/link` again whenever you add a file. If the file names your employer, your accounts or you, put it in `~/.dotfiles-private` instead, using the same layout.

</details>

<details>
<summary><b>Install or remove an app</b></summary>

```bash
nvim ~/.Brewfile            # shared tools
nvim ~/.Brewfile.local      # personal and work apps
brew bundle                 # install what is missing
brew bundle cleanup         # list what is installed but not in the Brewfile
```

`brew bundle cleanup --force` uninstalls everything on that list, so read it first.

</details>

<details>
<summary><b>Undo a bad Neovim plugin update</b></summary>

Find the last good version of the lockfile and restore it:

```bash
cd ~/.dotfiles
git log --oneline -- config/dot-config/nvim/lazy-lock.json
git restore --source <commit> config/dot-config/nvim/lazy-lock.json
```

Then run `:Lazy restore` in Neovim.

</details>

<details>
<summary><b>Remove a package</b></summary>

```bash
stow -D newapp              # remove its links and keep the files here
```

</details>

## Automation

| What | When | How it works |
| --- | --- | --- |
| **Sync to GitHub** | Daily at noon | [`scripts/dotfiles-sync`](scripts/dotfiles-sync) commits edits in both repos, brings in remote changes, and pushes |
| **Commit checks** | Every commit | [`pre-commit`](.githooks/pre-commit) and [`commit-msg`](.githooks/commit-msg) look for secrets, private details and syntax errors |
| **Push checks** | Every push | [`pre-push`](.githooks/pre-push) scans all outgoing commits again |
| **GitHub check** | Every push and pull request | [`checks.yml`](.github/workflows/checks.yml) repeats the secret, pattern and syntax checks. It cannot see your private list |
| **Neovim plugins** | Once a day, when Neovim opens | [`lazy.lua`](config/dot-config/nvim/lua/config/lazy.lua) updates them in the background |
| **Yazi plugins** | After Homebrew changes Yazi | The `brew` function in [`.zshrc`](zsh/dot-zshrc) upgrades them |

The sync only runs on `main`, never force-pushes, and never adds new files. If it cannot finish, it keeps your edits and shows a notification.

```bash
launchctl kickstart gui/$(id -u)/com.dotfiles.sync   # sync now
tail ~/Library/Logs/dotfiles-sync.log                # see what happened
launchctl bootout gui/$(id -u)/com.dotfiles.sync     # turn it off
```

## Privacy

The git hooks try to keep secrets, personal details and work details out of this repo. They check for:

| Check | Looks for |
| --- | --- |
| [gitleaks](https://github.com/gitleaks/gitleaks) | Passwords, tokens and keys |
| Built-in patterns | AWS account IDs, SSO addresses, tenant IDs, emails, phone and Social Security numbers, private IPs, MAC addresses, internal host names |
| Your own details | Your name, email, username, computer name, work logins and AWS profiles, read from your private config, plus your `blocked-words` |

- The checks cover file contents, file names, commit messages and commit authors.
- Images and other binary files are blocked until you review them and list them in `.allowed-binaries`.
- If the private list is missing, public commits are blocked.
- A push of the private repo is refused unless GitHub confirms that repo is private.

Run a full check of the history at any time:

```bash
scripts/check-public --all
```

> [!WARNING]
> Scanners miss things, and `--no-verify` skips the hooks. Turn on **push protection** in GitHub's security settings as a backstop. If a secret is ever pushed, revoke it first, then clean up the history.

## Using Claude

[Claude Code](https://claude.com/claude-code) reads [`CLAUDE.md`](CLAUDE.md) and these skills when you open it in `~/.dotfiles`. Other agents can read [`AGENTS.md`](AGENTS.md).

| Skill | Ask for |
| --- | --- |
| `/setup-mac` | Help setting up a new or existing Mac |
| `/create-private` | Help creating your private repo |
| `/add-config` | Adding a tool, in the right repo |
| `/check-public` | A privacy review before you publish |

Claude Code also runs inside Neovim, through [claudecode.nvim](https://github.com/coder/claudecode.nvim), a community plugin.

## Troubleshooting

<details>
<summary><b>Stow reports a conflict</b></summary>

A real file already exists where the link should go. Run `scripts/link --backup` to move it to `~/dotfiles-backup`, then copy over anything you want to keep.

</details>

<details>
<summary><b>A commit is blocked</b></summary>

The message names the file and the check that failed. For a false alarm, add `gitleaks:allow` (secrets) or `check-public:allow` (built-in patterns) in a comment on that line. Your own details have no exception, so move those to the private repo.

</details>

<details>
<summary><b>The sync stopped working</b></summary>

Read the log for the reason:

```bash
tail -30 ~/Library/Logs/dotfiles-sync.log
```

If this Mac and GitHub have conflicting changes, run `git pull --rebase` in the repo named in the log and resolve them.

</details>

<details>
<summary><b>Yazi warns about unfinished tasks when quitting</b></summary>

Its plugins are probably older than Yazi itself. Run `yazi-plugins-upgrade`.

</details>

## License

[MIT](LICENSE), except for these files from other projects:

| Files | License |
| --- | --- |
| [`config/dot-config/ranger`](config/dot-config/ranger), based on [ranger](https://github.com/ranger/ranger) | [GPL-3.0](.licenses/GPL-3.0.txt) |
| [`config/dot-config/yazi/plugins`](config/dot-config/yazi/plugins) | MIT, in each plugin's folder |
