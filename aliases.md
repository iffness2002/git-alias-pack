# Alias reference

The include keeps common Git actions short and leaves destructive push handling to the guard.

| Alias | Expands to | Notes |
| --- | --- | --- |
| `st` | `status --short --branch` | compact working tree view |
| `co` | `checkout` | classic branch switch |
| `sw` | `switch` | newer branch switch |
| `br` | `branch --sort=-committerdate` | newest branches first |
| `lg` | `log --oneline --graph --decorate --all` | one-line graph |
| `last` | `log -1 --stat` | inspect the last commit |
| `unstage` | `reset HEAD --` | clear the index |
| `amend` | `commit --amend --no-edit` | keep the current message |
| `aliases` | `config --get-regexp '^alias[.]'` | list configured aliases |
| `sp` | guard script | safe push wrapper |
| `wip` | add and commit | default message `wip: checkpoint` |

## Guard behavior

`git sp` accepts the same arguments as `git push` and adds `--force-with-lease` on real pushes. It refuses `--force` and `-f` with exit 2.

A push from `main` or `master` is refused with exit 3 unless `ALLOW_PROTECTED=1` is set for that command.

Use `git sp --dry-run origin branch` to print the command without contacting the remote.
