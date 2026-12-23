---
name: add-config
description: Add a tool, setting, alias or app to the dotfiles and decide whether it belongs in the public or private repo. Use when the user wants to track a new config file or change shared settings.
---

**Choose the repo.** It goes in the private repo if it names or hints at a person, employer, client, account, internal host or project, or if it is an app that says something personal. Everything else goes in the public repo. If one file has both, keep the general part public and load the private part from a `.local` file. Check how the tool includes other files, and that it tolerates a missing one.

**Add it.**

1. Read the whole file first. Look for tokens and history, which belong in neither repo. If an app rewrites the file with state or tokens, do not track it.
2. Put it at `<package>/<path from home>`, replacing the leading `.` with `dot-`.
3. Move the original into the repo, then run `scripts/link`.
4. If it needs an app, add that to `homebrew/dot-Brewfile` or `homebrew/dot-Brewfile.local`.
5. Update the "What's inside" table in `README.md` for a new public package.
6. Confirm that the tool still works and that the link points where you expect.
7. Show the user the diff, then commit by name. The daily sync does not add new files.
