# 跨 Agent 平台使用说明

本仓库 **frontend-backend-collaboration-skill** 为 Agent 无关的 Skill 包，同一套 `SKILL.md` 可安装到各平台全局目录，或在业务项目中引用。

## Skill 入口

| 路径 | 用途 |
|------|------|
| `skills/frontend-backend-collaboration-skill/SKILL.md` | **规范源**（编辑请改此目录） |
| `SKILL.md`（仓库根） | 与规范源同步，便于从 Git URL 加载 |
| `.cursor/skills/frontend-backend-collaboration-skill/` | Cursor 打开本仓库时自动发现 |

## 一键全局安装

```bash
git clone https://github.com/HGDliwannian/frontend-backend-collaboration-skill.git
cd frontend-backend-collaboration-skill
./install.sh
```

## 各平台加载方式

### Cursor

- **全局**：`~/.cursor/skills/frontend-backend-collaboration-skill/`
- **项目**：`.cursor/skills/frontend-backend-collaboration-skill/`
- 触发：开发类自然语言需求，或 `@frontend-backend-collaboration-skill`

### Claude Code

- **全局**：`~/.claude/skills/frontend-backend-collaboration-skill/`
- 在会话中说明：遵循 `frontend-backend-collaboration-skill`，或把 `SKILL.md` 加入项目 `CLAUDE.md` 引用
- 子任务：使用 Claude Code 的 Task / 子 Agent 机制，套用 Skill 内「子 Agent 启动模板」

### OpenAI Codex

- **全局**：`~/.codex/skills/frontend-backend-collaboration-skill/`
- 在 `AGENTS.md` 或 Codex 项目说明中引用本 Skill 路径
- 子任务：并行子 Agent 或分阶段目录隔离开发

### Google Gemini（CLI / Code Assist）

- 将 `skills/frontend-backend-collaboration-skill/SKILL.md` 内容加入 Gemini 项目 system / context
- 或通过 `~/.gemini/skills/`（若你的环境已配置）运行 `./install.sh` 尝试安装

### OpenClaw / 其他兼容 Agent Skills 的工具

- **全局**：`~/.agents/skills/frontend-backend-collaboration-skill/`
- 遵循各工具对 `SKILL.md` + YAML frontmatter 的约定

## 在业务项目中启用

**方式 A**：全局已 `install.sh` 后，任意仓库对话即可被 description 触发。

**方式 B**：复制到业务项目：

```bash
mkdir -p /path/to/your-app/.cursor/skills
cp -R skills/frontend-backend-collaboration-skill /path/to/your-app/.cursor/skills/
```

**方式 C**：在业务项目 `AGENTS.md` / `CLAUDE.md` 中加入：

```markdown
全栈开发请遵循：https://github.com/HGDliwannian/frontend-backend-collaboration-skill
本地路径：~/.cursor/skills/frontend-backend-collaboration-skill/SKILL.md
```

## 子 Agent 能力说明

| 平台 | 子任务 API | 无子任务时 |
|------|------------|------------|
| Cursor | `Task` 工具 | 主 Agent 分阶段、分目录执行 |
| Claude Code | Task / 子会话 | 同上 |
| Codex | 子 Agent | 同上 |
| Gemini | 多轮 / 子 prompt | 同上 |

无论平台，**角色隔离、契约先行、六步流程**不变。

## 维护约定

1. 只修改 `skills/frontend-backend-collaboration-skill/` 下文件
2. 运行 `./install.sh` 同步到全局与各兼容目录
3. 提交前 `install.sh` 会更新根目录 `SKILL.md` 与 `.cursor/skills/`
