#!/usr/bin/env bash
set -euo pipefail

run() {
  printf "+"
  for arg in "$@"; do
    printf " %q" "$arg"
  done
  printf "\n"
  "$@"
}

die() {
  printf "error: %s\n" "$*" >&2
  exit 1
}

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  die "run this script inside a git repository"
fi

if [ -n "$(git status --porcelain)" ]; then
  die "working tree is not clean; commit, stash, or discard changes first"
fi

if ! git remote get-url upstream >/dev/null 2>&1; then
  die "missing required remote: upstream"
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  die "missing required remote: origin"
fi

if ! git show-ref --verify --quiet refs/heads/main; then
  die "missing required local branch: main"
fi

if ! git show-ref --verify --quiet refs/heads/codex/overstory-main; then
  die "missing required local branch: codex/overstory-main"
fi

run git fetch upstream
run git switch main
run git merge --ff-only upstream/main
run git push origin main
run git switch codex/overstory-main
run git rebase main
run git push --force-with-lease origin codex/overstory-main

printf "sync complete\n"
