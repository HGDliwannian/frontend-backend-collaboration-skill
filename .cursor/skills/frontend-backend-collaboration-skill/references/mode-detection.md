# 项目模式自动判定

主 Agent 在 Skill 激活后**第一步**执行目录扫描，按下列启发式判定模式。

## 扫描范围

从项目根目录开始，检查常见前后端标识（存在任一即计入）：

### 前端标识

| 路径/文件 | 技术栈提示 |
|-----------|-----------|
| `package.json` + `src/` 含 `.tsx`/`.vue` | React/Vue 前端 |
| `frontend/`、`client/`、`web/` | 独立前端工程 |
| `apps/web/`、`packages/ui/` | Monorepo 前端 |
| `vite.config.*`、`next.config.*`、`nuxt.config.*` | 现代前端框架 |
| `index.html` + 无后端目录 | 纯静态前端 |

### 后端标识

| 路径/文件 | 技术栈提示 |
|-----------|-----------|
| `pom.xml`、`build.gradle` | Java 后端 |
| `go.mod` | Go 后端 |
| `requirements.txt`、`pyproject.toml` + `app/`/`api/` | Python 后端 |
| `backend/`、`server/`、`api/` | 独立后端工程 |
| `apps/api/`、`services/` | Monorepo 后端 |
| `Cargo.toml` | Rust 后端 |

### 全栈 Monorepo

同时存在 `apps/web` + `apps/api`，或 `frontend/` + `backend/`，或根 `package.json` workspaces 含前后端包 → **全栈协同模式**。

## 判定决策树

```
1. 根目录是否为空或仅有 README/.git？
   YES → 从零搭建模式（停止开发，先问询技术栈）

2. 仅命中前端标识？
   YES → 单端-前端模式

3. 仅命中后端标识？
   YES → 单端-后端模式

4. 同时命中前后端标识？
   YES → 全栈协同模式

5. 仅有通用代码无明确前后端？
   → 读取 README / package.json / 最近修改目录推断；
     仍无法判定 → 向用户确认一次，默认全栈协同
```

## 输出格式

扫描完成后写入 `docs/convention-lock.md` 顶部：

```markdown
# 项目判定快照
- 扫描时间：YYYY-MM-DD
- 模式：全栈协同
- 前端根目录：frontend/
- 后端根目录：backend/
- 前端技术栈：Vue 3 + Vite（依据 package.json）
- 后端技术栈：Spring Boot 3（依据 pom.xml）
- 规范来源：存量现有
```

## 目录边界锁定

判定后**立即**列出子 Agent 可写目录，写入 convention-lock，后续不可擅自扩大：

```markdown
## 目录边界
### 前端子 Agent 可写
- frontend/src/**
- frontend/public/**

### 后端子 Agent 可写
- backend/src/**
- backend/src/main/resources/**

### 主 Agent 可写（协调层）
- docs/**
- 根目录配置文件（仅协调需要时）
```
