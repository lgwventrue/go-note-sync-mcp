# go-note-sync-mcp

用户通过对话快速添加想法，AI 自动将其格式化为笔记并追加到指定 Markdown 文件。

## 项目结构

```
go-note-sync-mcp/
├── mcp-server/          # Go MCP 服务器（Windows 编译为 exe）
│   ├── main.go
│   ├── note-sync-mcp.exe
│   └── notes/           # 运行时自动创建，笔记存储目录
└── mcp-skill/           # Agent Skill（SKILL.md，无需编译）
    ├── SKILL.md
    └── references/
```

## 快速开始

### 1. Windows 编译 MCP

```powershell
cd E:\github\go-note-sync-mcp\mcp-server
go build -o note-sync-mcp.exe
```

### 2. OpenClaw 配置（WSL）

`~/.openclaw/openclaw.json`：

```json
{
  "mcp": {
    "servers": {
      "note-sync": {
        "command": "/mnt/e/github/go-note-sync-mcp/mcp-server/note-sync-mcp.exe",
        "args": []
      }
    }
  },
  "skills": {
    "entries": {
      "note-sync": {
        "enabled": true
      }
    }
  }
}
```

### 3. 安装 Skill

```bash
cp -r /mnt/e/github/go-note-sync-mcp/mcp-skill ~/.openclaw/skills/note-sync
openclaw gateway restart
```

详细文档：[`mcp-skill/references/openclaw-wsl-setup.md`](mcp-skill/references/openclaw-wsl-setup.md)

ClawHub 发布包：[`publish-skill/`](publish-skill/)
