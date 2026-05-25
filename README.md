# frontend-backend-collaboration-skill

全栈前后端双 Agent 自适应协同开发 Skill，跨 **Cursor**、**Claude Code**、**Codex**、**Gemini**、**OpenClaw** 等 Agent 平台通用。

仓库：[https://github.com/HGDliwannian/frontend-backend-collaboration-skill](https://github.com/HGDliwannian/frontend-backend-collaboration-skill)

## 能力概览

- 主 Agent 自动判定：纯前端 / 纯后端 / 全栈协同 / 从零搭建
- 前端、后端子 Agent **角色隔离**，仅通过 API 契约协同
- **接口先行** → 并行开发 → 对齐 → 联调 → 双重验收 → 文档交付
- 存量项目遵从现有规范；新项目可确认技术栈与阿里/大厂规范

## 快速安装（全局）

```bash
git clone https://github.com/HGDliwannian/frontend-backend-collaboration-skill.git
cd frontend-backend-collaboration-skill
chmod +x install.sh
./install.sh
```

安装位置：

| 平台 | 路径 |
|------|------|
| Cursor | `~/.cursor/skills/frontend-backend-collaboration-skill/` |
| Claude Code | `~/.claude/skills/frontend-backend-collaboration-skill/` |
| Codex | `~/.codex/skills/frontend-backend-collaboration-skill/` |
| OpenClaw / Agents | `~/.agents/skills/frontend-backend-collaboration-skill/` |
| Gemini（可选） | `~/.gemini/skills/frontend-backend-collaboration-skill/` |

## 目录结构

```
frontend-backend-collaboration-skill/
├── SKILL.md                          # 根入口（与规范源同步）
├── AGENTS.md                         # 各平台使用说明
├── install.sh                        # 全局安装脚本
├── README.md
└── skills/frontend-backend-collaboration-skill/   # ★ 规范源（请在此编辑）
    ├── SKILL.md
    ├── examples.md
    ├── references/
    └── templates/
```

## 使用方式

无需专属指令，例如：

- 「帮我开发用户登录功能」
- 「新增订单 API 和列表页」
- 「从零搭建 React + Spring Boot 待办项目」

也可显式：`使用 frontend-backend-collaboration-skill 实现 XX`

## 业务项目 docs 约定

```
docs/
├── api-contract.md
├── convention-lock.md
├── dev-log.md
└── integration-report.md
```

模板见 `skills/frontend-backend-collaboration-skill/templates/`。

## 开发与维护

1. 仅编辑 `skills/frontend-backend-collaboration-skill/`
2. 运行 `./install.sh` 同步全局与根 `SKILL.md`
3. 多平台细节见 [AGENTS.md](AGENTS.md)

## 许可

基于《全栈前后端双 Agent 自适应协同开发 Skill 终极严谨 Prompt》结构化实现。
