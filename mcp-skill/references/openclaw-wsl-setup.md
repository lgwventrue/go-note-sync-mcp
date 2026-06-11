# OpenClaw WSL 安装指南

OpenClaw 运行在 **WSL**，项目在 **Windows 磁盘**，MCP 在 **Windows 编译 exe**，WSL 通过 `/mnt/e/...` 路径调用。

## 环境说明

| 项目 | Windows 路径 | WSL 路径 |
|------|--------------|----------|
| 仓库根目录 | `E:\github\go-note-sync-mcp` | `/mnt/e/github/go-note-sync-mcp` |
| MCP exe | `E:\github\go-note-sync-mcp\mcp-server\note-sync-mcp.exe` | `/mnt/e/github/go-note-sync-mcp/mcp-server/note-sync-mcp.exe` |
| 笔记目录 | `E:\github\go-note-sync-mcp\mcp-server\notes\` | `/mnt/e/github/go-note-sync-mcp/mcp-server/notes/` |
| Skill | `E:\github\go-note-sync-mcp\mcp-skill\` | `/mnt/e/github/go-note-sync-mcp/mcp-skill` |
| OpenClaw 配置 | — | `~/.openclaw/openclaw.json` |

> **核心概念**
> - **编译**：在 Windows PowerShell 执行 `go build`（WSL 无需安装 Go）
> - **Skill**：Markdown 说明书，教 Agent 何时调用 `append_note`
> - **MCP exe**：Windows 编译的二进制，WSL 中 OpenClaw 直接调用 exe 路径

---

# 方式一：手动安装

## 步骤 1：在 Windows 编译 MCP（PowerShell）

```powershell
cd E:\github\go-note-sync-mcp\mcp-server
go build -o note-sync-mcp.exe
```

验证：

```powershell
Test-Path E:\github\go-note-sync-mcp\mcp-server\note-sync-mcp.exe
```

> 若 Windows 也未安装 Go，请从 https://go.dev/dl/ 下载安装 Go 1.23+。

## 步骤 2：在 WSL 安装 Skill

**A. 复制到全局 skills 目录（推荐）**

```bash
mkdir -p ~/.openclaw/skills
cp -r /mnt/e/github/go-note-sync-mcp/mcp-skill ~/.openclaw/skills/note-sync
```

**B. 用 OpenClaw CLI**

```bash
openclaw skills install /mnt/e/github/go-note-sync-mcp/mcp-skill --as note-sync --global
```

## 步骤 3：配置 openclaw.json（WSL）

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

说明：

- `command` 直接指向 Windows 编译的 **exe**，使用 WSL 路径 `/mnt/e/...`
- 不要用 `E:\...` 格式
- 笔记自动写入 exe 同目录的 `notes/`（即 `mcp-server/notes/`）

CLI 写入：

```bash
openclaw mcp set note-sync '{"command":"/mnt/e/github/go-note-sync-mcp/mcp-server/note-sync-mcp.exe","args":[]}'
```

## 步骤 4：重启 Gateway

```bash
openclaw gateway restart
```

## 步骤 5：验证

```bash
openclaw mcp list
openclaw mcp show note-sync
openclaw skills list
```

对话测试：

> 帮我把这条感悟记到笔记里：手上有钱，身体健康，才是人生的巅峰

检查笔记：

```bash
ls -la /mnt/e/github/go-note-sync-mcp/mcp-server/notes/
```

Windows 资源管理器：

```
E:\github\go-note-sync-mcp\mcp-server\notes\
```

---

# 方式二：发布到 ClawHub 后安装

ClawHub 只分发 Skill 文件夹，**不包含** exe。用户仍需在 Windows 编译 MCP 并配置 `openclaw.json`。

## 阶段 A：发布到 ClawHub（维护者）

### 1. 登录 ClawHub

```bash
npm i -g clawhub
clawhub login
clawhub whoami
```

### 2. dry-run 预览

```bash
cd /mnt/e/github/go-note-sync-mcp/mcp-skill
clawhub skill publish . --slug note-sync --name "Note Sync" --version 1.0.0 --changelog "Initial release" --dry-run
```

### 3. 正式发布

```bash
clawhub skill publish . --slug note-sync --name "Note Sync" --version 1.0.0 --changelog "Initial release"
```

### 4. 更新版本

```bash
clawhub skill publish . --slug note-sync --version 1.0.1 --changelog "Use Windows exe path"
```

---

## 阶段 B：用户安装

### 1. 克隆仓库并在 Windows 编译 exe

```powershell
cd E:\github\go-note-sync-mcp\mcp-server
go build -o note-sync-mcp.exe
```

### 2. 从 ClawHub 安装 Skill（WSL）

```bash
openclaw skills install note-sync --global
```

### 3. 配置 openclaw.json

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

> 路径中的 `E:` 盘符和目录名请按实际仓库位置修改。

### 4. 重启并验证

```bash
openclaw gateway restart
openclaw mcp list
```

### 5. 更新 Skill

```bash
openclaw skills update note-sync --global
```

---

# 完整 openclaw.json 参考

```json
{
  "mcp": {
    "sessionIdleTtlMs": 600000,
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

若已有其他 MCP / Skill，只追加 `note-sync` 相关条目，勿覆盖原有配置。

---

# 两种方式对比

| 项目 | 方式一：手动 | 方式二：ClawHub |
|------|-------------|-----------------|
| Skill 来源 | 本地复制 | `openclaw skills install note-sync` |
| MCP 编译 | Windows `go build` | 同样 Windows `go build` |
| openclaw.json | 手动填写 exe 路径 | 同样手动填写 |
| WSL 需要 Go | 否 | 否 |

---

# 常见问题

**WSL 里 go build 报 Command not found？**

正常。在 **Windows PowerShell** 编译即可，WSL 只负责运行 OpenClaw 和调用 exe。

**笔记保存在哪？**

`E:\github\go-note-sync-mcp\mcp-server\notes\`（exe 同目录，与进程 cwd 无关）。

**WSL 能否运行 Windows exe？**

可以。WSL2 支持通过 `/mnt/e/.../*.exe` interop 调用 Windows 程序。

**mcp.servers 和 mcpServers 用哪个？**

新版 OpenClaw 推荐 `mcp.servers`。若无效请检查 OpenClaw 版本文档。

**MCP Inspector（WSL）如何连接？**

```bash
npx @modelcontextprotocol/inspector /mnt/e/github/go-note-sync-mcp/mcp-server/note-sync-mcp.exe
```

Transport 选 STDIO，Command 填上述 exe 的 WSL 路径。
