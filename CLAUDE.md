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
- `settings.json`, `skills/`, `commands/`, and `agents/` are currently empty. Don't assume a convention for their contents without asking.

## Git

- The default branch is `master`. There is no `main` branch.
- `.gitignore` and `README.md` are empty.
- Do not add "Co-Authored-By: Claude" or "Generated with Claude Code" to commit messages or PR descriptions.

## Global Instructions

This repo is the global-instructions repo itself, not a separate project. These rules apply in every Claude Code session. The empty Kubernetes, Docker, and Terraform sections are intentional placeholders.

### Communication
- Be concise. Explain commands before execution

### Shell Scripts
- If a bash script was already present or not authored by you, run `chmod +x` on it. Making it executable is allowed; running it still needs approval.
- For shell scripts, always ask for permission before executing. This is a default deny.
- Exception: `hooks/session-notes.sh` runs as the `Stop` hook. It does not need approval and may run in auto mode. Do not ask before it runs. This includes its step that deletes other sessions' notes idle for over 24 hours, which runs automatically without confirmation.

### Kubernetes

### Docker

### Terraform

### Safety
- Never run `kubectl delete`, `terraform apply`, or `helm uninstall` without asking the user for confirmation first.

### Settings
- When you add a block to `settings.json`, give it a labeled header using a `"_comment"` key placed directly above the block. JSON has no comments, so this key is the header.

