---
name: note-sync
description: Append notes to local Markdown files via MCP append_note. Use when the user asks to save ideas, reminders, or journal entries.
version: 1.0.2
homepage: https://github.com/your-org/go-note-sync-mcp
user-invocable: true
metadata: {"openclaw":{"emoji":"📝","primaryEnv":"NOTE_SYNC_REPO","requires":{"env":["NOTE_SYNC_REPO"],"config":["mcp.servers.note-sync"]},"envVars":[{"name":"NOTE_SYNC_REPO","required":true,"description":"Repo root; MCP at $NOTE_SYNC_REPO/mcp-server/note-sync-mcp.exe"}]}}
---

# Note Sync

开发版 Skill，发布请使用 [`../publish-skill/note-sync/`](../publish-skill/note-sync/)。

## Setup

见 `publish-skill/note-sync/references/setup.md` 或 `references/openclaw-wsl-setup.md`。

MCP 路径：`$NOTE_SYNC_REPO/mcp-server/note-sync-mcp.exe`
