# OpenClaw Skills Optimize

增强 OpenClaw 开发效率的自定义 skills 集合，灵感来源于 Claude Code 内核能力。

## Skills 清单

| Skill | 用途 | 优先级 |
|-------|------|--------|
| `code-simplify` | 代码变更三路并行审查（复用/质量/效率） | P0 |
| `memory-organizer` | Memory 文件审查整理、去重、提升 | P0 |
| `code-search` | Glob + Grep 增强搜索（基于 ripgrep/find） | P0 |
| `session-summary` | 自动会话总结，提取关键决策和事实 | P1 |
| `magic-docs` | 自动维护标记文档，边开发边更新 | P1 |
| `lsp-navigate` | LSP 代码智能导航（定义/引用/符号） | P1 |
| `memory-extract` | 后台自动提取值得记住的事实写入 memory | P1 |

## 安装位置

`~/.openclaw/skills/<skill-name>/`

## 开发规范

- 每个 skill 独立目录，遵循 OpenClaw skill 规范
- SKILL.md frontmatter 必须有 name + description
- 脚本放 scripts/，参考文档放 references/
- 不创建多余文件（README、CHANGELOG 等只在项目根目录）

## 部署

```bash
# 安装单个 skill
cp -r skills/<name> ~/.openclaw/skills/<name>

# 安装全部
for d in skills/*/; do cp -r "$d" ~/.openclaw/skills/$(basename "$d"); done
```
