# Note Sync — ClawHub 发布包

发布到 [ClawHub](https://clawhub.ai) 的标准 Skill 包。实际上传目录为 `note-sync/`。

## 目录结构

```
publish-skill/
├── README.md
├── CHANGELOG.md
├── manifest.json
├── publish.ps1 / publish.sh
└── note-sync/                    ← clawhub skill publish 目标
    ├── SKILL.md                  # Agent Skills 标准格式
    ├── .clawhubignore
    ├── scripts/
    │   └── note-sync-mcp.sh      # 启动 $NOTE_SYNC_REPO/mcp-server/note-sync-mcp.exe
    └── references/
        ├── setup.md
        ├── tool-reference.md
        └── openclaw.json.example
```

## 用户使用流程（ClawHub 安装后）

1. `openclaw skills install note-sync --global`
2. Windows 编译：`go build -o note-sync-mcp.exe`（在仓库 `mcp-server/`）
3. 配置 `~/.openclaw/openclaw.json`（见 `references/openclaw.json.example`）
4. `openclaw gateway restart` → 状态 **Ready**

> ClawHub 不包含 exe（仅文本文件）。MCP 二进制需从仓库单独编译。

## 发布

```bash
npm i -g clawhub && clawhub login
cd publish-skill
bash publish.sh --dry-run
bash publish.sh
```

## 发布前检查

- [ ] `manifest.json` 与 `SKILL.md` 的 `version` 一致
- [ ] `homepage` 中 `your-org` 已替换
- [ ] `scripts/note-sync-mcp.sh` 为 LF 换行
- [ ] 未包含 `.exe` 或 `notes/`
