# claude-config

Personal Claude Code configuration. Run `./install.sh` to link it into `~/.claude/`.

## Using install.sh

Clone or place this repo at `~/custom-settings/claude-config`. The script hardcodes that path, so run it from there:

```sh
cd ~/custom-settings/claude-config
./install.sh
```

What it does:

- Links `CLAUDE.md`, `settings.json`, `commands`, and `agents` into `~/.claude/`.
- Links each folder in `skills/` as `~/.claude/skills/<name>`. `~/.claude/skills/` stays a real directory, because it also holds `synced/`.
- Skips any destination that already exists as a real file or folder, and prints `skip:` for it. Delete or move that file yourself, then rerun.

Re-running is safe. Existing links are replaced with the same link.

To add a skill, create `skills/<name>/SKILL.md` in this repo and rerun `./install.sh`.

## Where things go

- **`CLAUDE.md`**: preferences and communication style, such as "be concise" or "explain commands before running them."
- **`settings.json`**: concrete, enforceable rules, such as permission blocks. Each block gets a `"_comment"` header above it.
