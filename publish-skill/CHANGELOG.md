# Changelog

All notable changes to the **note-sync** ClawHub skill follow [Semantic Versioning](https://semver.org/).

## [1.0.2] - 2026-06-11

### Changed

- Standard Agent Skills layout (When to use / Setup / Tool / References)
- Bundled `scripts/note-sync-mcp.sh` launcher → `$NOTE_SYNC_REPO/mcp-server/note-sync-mcp.exe`
- Gating via `NOTE_SYNC_REPO` env + `mcp.servers.note-sync`
- Consolidated docs into `references/setup.md`

## [1.0.1] - 2026-06-11

### Changed

- SKILL.md 增加 Setup 章节，说明 `<repoRoot>/mcp-server/note-sync-mcp.exe` 路径约定
- `requires.config` 增加 `skills.entries.note-sync.config.repoRoot` 门禁
- 新增 `references/openclaw.json.example` 配置模板

## [1.0.0] - 2026-06-11

### Added

- Initial ClawHub publish bundle
- `SKILL.md` with OpenClaw / OpenFang compatible frontmatter
- MCP setup guides for Windows compile + WSL OpenClaw
- `append_note` tool reference documentation

### Notes

- Skill requires separate MCP server binary from [go-note-sync-mcp](https://github.com/your-org/go-note-sync-mcp) repository
- Users must configure `mcp.servers.note-sync` in `openclaw.json`
