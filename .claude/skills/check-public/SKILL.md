---
name: check-public
description: Review the public dotfiles for secrets, work details and personal information. Use before publishing the repo, before sharing it, or when a commit or push is blocked.
---

1. In `~/.dotfiles`, run `scripts/check-public --all` and `gitleaks git --redact .`.
2. Then read for what patterns cannot catch: comments that hint at an employer, internal tool names, unusual taps or extensions, project names in aliases, and any file listed in `.allowed-binaries`. Consider what the items reveal together.
3. Report each finding by file and line. Do not repeat private values in the report, in commits or online.
4. Fix by moving the content to the private repo. Suggest new `blocked-words` for anything the checks missed.

If something is already in the history:

- **Not pushed yet:** rewrite the local commits, with the user's approval.
- **Already public:** treat it as exposed. Revoke any secret first. Rewriting history does not recall copies, and GitHub can keep old commits reachable, so explain that before proposing it.
