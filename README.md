# git-alias-pack

A small Git include with aliases, a safe force-push guard, and an idempotent installer.

## Quick start

```sh
git clone https://github.com/iffness2002/git-alias-pack
cd git-alias-pack
./install.sh
git aliases
```

The installer copies `gitconfig.inc` and `bin/git-safe-push` into `~/.config/git`, then adds a managed include block to `~/.gitconfig`.

## Commands

| Command | What it does |
| --- | --- |
| `git st` | short status with branch |
| `git co` | checkout |
| `git sw` | switch |
| `git br` | branches by commit date |
| `git lg` | one-line graph |
| `git last` | last commit with stat |
| `git unstage` | clear the index |
| `git amend` | amend without editing |
| `git aliases` | list configured aliases |
| `git sp` | guarded push wrapper |
| `git wip` | add and commit a checkpoint |

`git sp` runs the guard with the same arguments as `git push`.

## Guard flags and environment

| Name | Meaning |
| --- | --- |
| `--dry-run` | print the push command and exit 0 |
| `--force`, `-f` | refused with exit 2 |
| `--help`, `-h` | show usage and exit 0 |
| `ALLOW_PROTECTED=1` | allow a real push from `main` or `master` |

Unknown options are passed through to `git push`. A protected branch is refused with exit 3 before any push runs.

## Exit codes

| Code | Meaning |
| --- | --- |
| 0 | push started or dry run printed |
| 2 | force flag refused |
| 3 | protected branch refused |

## Sample run

```sh
$ git switch -c release/notes
$ git sp --dry-run origin release/notes
dry run: git push --force-with-lease origin release/notes
```

On `main` the same command exits 3 until `ALLOW_PROTECTED=1` is set.

## Tests

```sh
sh tests/smoke.sh
```

The smoke test installs into a temporary `HOME`, checks the include block, and exercises both guard refusals.
