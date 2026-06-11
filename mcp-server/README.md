# Note Sync MCP Server

个人笔记同步 MCP 服务器，通过 `append_note` 工具将内容追加到本地 Markdown 笔记文件中。

## 功能

- 工具名称：`append_note`
- 将笔记内容追加到 `notes/{title}.md`（标题会自动清理非法文件名字符）
- 每条笔记自动添加时间戳和标题分隔

## 编译（Windows）

在 **PowerShell** 中执行：

```powershell
cd E:\github\go-note-sync-mcp\mcp-server
go build -o note-sync-mcp.exe
```

> 需要 Go 1.23+（https://go.dev/dl/）。无需在 WSL 安装 Go。

## 运行

MCP 客户端通过 stdio 与服务器通信，通常由 OpenClaw 等客户端自动启动 exe，无需手动运行。

## 配置 MCP 客户端

### OpenClaw（WSL，推荐）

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
  }
}
```

### Windows 原生客户端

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

完整安装流程见 [`../mcp-skill/references/openclaw-wsl-setup.md`](../mcp-skill/references/openclaw-wsl-setup.md)。

## 笔记存储

笔记保存在 **exe 同目录**下的 `notes/` 子目录：

```
E:\github\go-note-sync-mcp\mcp-server\notes\
```

写入格式示例：

```markdown
## 2026-06-11 14:30:00
# 我的笔记标题
笔记正文内容...


```

## 依赖

- Go 1.23+（仅 Windows 编译时需要）
- [github.com/mark3labs/mcp-go](https://github.com/mark3labs/mcp-go)
