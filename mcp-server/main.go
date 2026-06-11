package main

import (
	"context"
	"fmt"
	"log"
	"os"
	"path/filepath"
	"strings"
	"time"

	"github.com/mark3labs/mcp-go/mcp"
	"github.com/mark3labs/mcp-go/server"
)

const notesDir = "notes"

func main() {
	log.SetOutput(os.Stderr)
	log.SetFlags(log.LstdFlags)

	s := server.NewMCPServer(
		"Note Sync MCP",
		"1.0.0",
	)

	tool := mcp.NewTool("append_note",
		mcp.WithDescription("将笔记内容追加到指定标题的 Markdown 文件中。如果文件不存在则创建。"),
		mcp.WithString("title",
			mcp.Required(),
			mcp.Description("笔记标题，用作文件名"),
		),
		mcp.WithString("content",
			mcp.Required(),
			mcp.Description("笔记正文，支持 Markdown 格式"),
		),
	)

	s.AddTool(tool, appendNoteHandler)

	log.Println("Note Sync MCP server starting (stdio)...")
	if err := server.ServeStdio(s); err != nil {
		log.Fatalf("Server error: %v", err)
	}
}

func appendNoteHandler(ctx context.Context, request mcp.CallToolRequest) (*mcp.CallToolResult, error) {
	title, err := request.RequireString("title")
	if err != nil {
		return mcp.NewToolResultError(err.Error()), nil
	}
	content, err := request.RequireString("content")
	if err != nil {
		return mcp.NewToolResultError(err.Error()), nil
	}

	title = strings.TrimSpace(title)
	content = strings.TrimSpace(content)
	if title == "" {
		return mcp.NewToolResultError("title 不能为空"), nil
	}
	if content == "" {
		return mcp.NewToolResultError("content 不能为空"), nil
	}

	sanitized := sanitizeTitle(title)
	if sanitized == "" {
		return mcp.NewToolResultError("title 清理后为空，请使用有效标题"), nil
	}

	baseDir, err := executableDir()
	if err != nil {
		log.Printf("获取可执行文件目录失败: %v", err)
		return mcp.NewToolResultError(fmt.Sprintf("获取可执行文件目录失败: %v", err)), nil
	}

	notesPath := filepath.Join(baseDir, notesDir)
	if err := os.MkdirAll(notesPath, 0o755); err != nil {
		log.Printf("创建 notes 目录失败: %v", err)
		return mcp.NewToolResultError(fmt.Sprintf("创建 notes 目录失败: %v", err)), nil
	}

	filePath := filepath.Join(notesPath, sanitized+".md")

	timestamp := time.Now().Format("2006-01-02 15:04:05")
	entry := fmt.Sprintf("## %s\n# %s\n%s\n\n\n", timestamp, title, content)

	f, err := os.OpenFile(filePath, os.O_APPEND|os.O_CREATE|os.O_WRONLY, 0o644)
	if err != nil {
		log.Printf("打开文件失败: %v", err)
		return mcp.NewToolResultError(fmt.Sprintf("打开文件失败: %v", err)), nil
	}
	defer f.Close()

	if _, err := f.WriteString(entry); err != nil {
		log.Printf("写入文件失败: %v", err)
		return mcp.NewToolResultError(fmt.Sprintf("写入文件失败: %v", err)), nil
	}

	log.Printf("已保存笔记: %s -> %s", title, filePath)
	return mcp.NewToolResultText(fmt.Sprintf("已保存笔记：%s", title)), nil
}

func executableDir() (string, error) {
	exe, err := os.Executable()
	if err != nil {
		return "", err
	}
	return filepath.Dir(exe), nil
}

func sanitizeTitle(title string) string {
	replacer := strings.NewReplacer(
		"\\", "_",
		"/", "_",
		":", "_",
		"*", "_",
		"?", "_",
		"\"", "_",
		"<", "_",
		">", "_",
		"|", "_",
	)
	sanitized := replacer.Replace(title)
	sanitized = strings.ReplaceAll(sanitized, " ", "_")
	return strings.TrimSpace(sanitized)
}
