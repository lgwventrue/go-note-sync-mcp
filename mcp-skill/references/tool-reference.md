# append_note 工具参考

## 工具名称

- MCP 原始名：`append_note`
- OpenFang 命名空间：`mcp_note-sync_append_note`（server 名称为 `note-sync` 时）

## 描述

将笔记内容追加到指定标题的 Markdown 文件中。文件不存在则自动创建。

## 输入参数

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `title` | string | 是 | 笔记标题，用作文件名 |
| `content` | string | 是 | 笔记正文，支持 Markdown |

## 输出

- 成功：`已保存笔记：{title}`
- 失败：错误信息字符串

## 文件路径规则

1. 清理 `title` 中的非法文件名字符：`\ / : * ? " < > |`
2. 空格替换为 `_`
3. 保存到 `{exe_dir}/notes/{sanitized_title}.md`（exe 同目录）
4. `notes/` 目录不存在时自动创建

## 写入格式

每次追加在文件末尾写入：

```markdown
## YYYY-MM-DD HH:MM:SS
# {title}
{content}


```

末尾两个空行作为条目分隔符。

## 错误情况

| 场景 | 返回 |
|------|------|
| `title` 为空 | `title 不能为空` |
| `content` 为空 | `content 不能为空` |
| 清理后 title 为空 | `title 清理后为空，请使用有效标题` |
| 目录/文件 IO 失败 | 具体错误信息 |

## 示例

**输入：**

```json
{
  "title": "待办事项",
  "content": "- [ ] 完成 MCP skill 文档\n- [ ] 测试 OpenClaw 集成"
}
```

**生成文件：** `notes/待办事项.md`

**文件内容片段：**

```markdown
## 2026-06-11 15:00:00
# 待办事项
- [ ] 完成 MCP skill 文档
- [ ] 测试 OpenClaw 集成


```
