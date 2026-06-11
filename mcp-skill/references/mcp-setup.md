# MCP 服务器注册指南

MCP 服务器在 **Windows** 编译，OpenClaw 在 **WSL** 运行时通过 WSL 路径调用 Windows 版 exe。

## 路径对照

| 项目 | Windows | WSL |
|------|---------|-----|
| MCP exe | `E:\github\go-note-sync-mcp\mcp-server\note-sync-mcp.exe` | `/mnt/e/github/go-note-sync-mcp/mcp-server/note-sync-mcp.exe` |
| 笔记目录 | `E:\github\go-note-sync-mcp\mcp-server\notes\` | `/mnt/e/github/go-note-sync-mcp/mcp-server/notes/` |

## 1. 在 Windows 编译

在 **PowerShell** 或 **CMD** 中执行（无需在 WSL 安装 Go）：

```powershell
cd E:\github\go-note-sync-mcp\mcp-server
go build -o note-sync-mcp.exe
```

验证：

```powershell
dir note-sync-mcp.exe
```

## 2. OpenClaw（WSL）

编辑 `~/.openclaw/openclaw.json`：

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

CLI 方式：

```bash
openclaw mcp set note-sync '{"command":"/mnt/e/github/go-note-sync-mcp/mcp-server/note-sync-mcp.exe","args":[]}'
openclaw gateway restart
```

验证：

```bash
openclaw mcp list
openclaw mcp show note-sync
```

## 3. OpenClaw（Windows 原生）

若 OpenClaw 直接运行在 Windows：

```json
{
  "mcp": {
    "servers": {
      "note-sync": {
        "command": "E:/github/go-note-sync-mcp/mcp-server/note-sync-mcp.exe",
        "args": []
      }
    }
  }
}
```

## 4. OpenFang

```toml
[[mcp_servers]]
name = "note-sync"
timeout_secs = 30

[mcp_servers.transport]
type = "stdio"
command = "/mnt/e/github/go-note-sync-mcp/mcp-server/note-sync-mcp.exe"
args = []
```

## 5. Cursor / MCP Inspector

**Windows：**

```json
{
  "mcpServers": {
    "note-sync": {
      "command": "E:/github/go-note-sync-mcp/mcp-server/note-sync-mcp.exe",
      "args": []
    }
  }
}
```

**WSL Inspector：**

```json
{
  "mcpServers": {
    "note-sync": {
      "command": "/mnt/e/github/go-note-sync-mcp/mcp-server/note-sync-mcp.exe",
      "args": []
    }
  }
}
```

或命令行：

```bash
npx @modelcontextprotocol/inspector /mnt/e/github/go-note-sync-mcp/mcp-server/note-sync-mcp.exe
```

## 6. 安装 Skill

| 平台 | 路径 |
|------|------|
| OpenClaw 全局 | `~/.openclaw/skills/note-sync/` |
| OpenClaw 工作区 | `<workspace>/skills/note-sync/` |
| Cursor 项目 | `.cursor/skills/note-sync/` |

将整个 `mcp-skill/` 目录复制为目标路径下的 `note-sync/` 文件夹。

详细 WSL 流程见 [`openclaw-wsl-setup.md`](openclaw-wsl-setup.md)。
