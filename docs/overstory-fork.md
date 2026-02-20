# Overstory fork maintenance

This fork keeps upstream parity on `main` and applies Overstory-specific changes on a separate branch.

## Branch strategy

- `upstream/main` is the upstream Codex source branch.
- `origin/main` mirrors `upstream/main`.
- `codex/overstory-main` carries Overstory-exclusive customizations.

## Manual update workflow

Run these commands from a clean working tree:

1. `git fetch upstream`
2. `git switch main`
3. `git merge --ff-only upstream/main`
4. `git push origin main`
5. `git switch codex/overstory-main`
6. `git rebase main`
7. `git push --force-with-lease origin codex/overstory-main`

## Scripted workflow

Use `./scripts/sync-overstory-fork.sh` to run the same sequence with safety checks and command logging.
