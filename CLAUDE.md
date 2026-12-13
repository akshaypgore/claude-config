# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A personal Claude Code configuration repo, not an application. It holds the user-level Claude Code settings (`CLAUDE.md`, `settings.json`, `skills/`, `commands/`, `agents/`) and an installer that links them into `~/.claude/`. There is no source code, package manager, build, lint, or test setup.

## Commands

- Install (creates symlinks into `~/.claude/`): `./install.sh`. It hardcodes `cd ~/custom-settings/claude-config`, so it only works from this location.
- No build, lint, or test commands exist. Don't invent them.

## Architecture

- `install.sh` is the only executable logic. It symlinks `CLAUDE.md`, `settings.json`, `commands`, and `agents` into `~/.claude/`, and links each folder in `skills/` as `~/.claude/skills/<name>`. Edits made here take effect in `~/.claude/` immediately, because the links point back into this repo.
- `~/.claude/skills/` is a real directory, not a link. It also holds `synced/`, which is managed by a sync process and is not part of this repo. Never replace `~/.claude/skills/` with a link to this repo's `skills/`.
- `install.sh` skips any destination that already exists as a real file or directory, rather than nesting a link inside it.
- `CLAUDE.md`, `settings.json`, `skills/`, `commands/`, and `agents/` are currently empty. Don't assume a convention for their contents without asking.

## Git

- The repo has no commits yet; `master` is the current branch. All files are untracked.
- `.gitignore` and `README.md` are empty.
