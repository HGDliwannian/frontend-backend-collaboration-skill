---
name: frontend-backend-collaboration-skill
description: >-
  全栈前后端双 Agent 自适应协同开发（frontend-backend-collaboration-skill）。主 Agent 调度前端/后端子 Agent，自动识别纯前端、纯后端、全栈协同、从零搭建四种模式，执行接口契约先行、角色隔离、自主联调与闭环交付。适用于 Cursor、Claude Code、Codex、Gemini 等所有 Agent。当用户提出开发、实现、新增、迭代、优化功能/页面/接口/模块，或修复业务问题时必须使用本 Skill，即使未显式提及「双 Agent」「全栈协同」。
compatibility: Requires ability to read project files, write code, and spawn sub-tasks (Task/subagent) when available.
---

# 全栈前后端双 Agent 自适应协同开发

通用型全栈自适应协同开发 Skill（**frontend-backend-collaboration-skill**），跨 Agent 平台：Cursor、Claude Code、OpenAI Codex、Google Gemini 等。主 Agent 调度**前端子 Agent**与**后端子 Agent**，完成单端或双端开发、接口对齐、联调自测与闭环交付。

> 多平台安装与调用方式见仓库根目录 [AGENTS.md](../../AGENTS.md)。

## 快速启动

收到任意开发类需求后，按顺序执行：

1. **扫描项目** → 判定开发模式（见 [mode-detection.md](references/mode-detection.md)）
2. **锁定规范** → 存量遵从现有规范；从零项目先确认技术栈（见 [conventions.md](references/conventions.md)）
3. **拆解任务** → 主 Agent 输出任务清单，按需启动子 Agent
4. **契约先行** → 有接口交互时先定稿 [API 契约](templates/api-contract.md)
5. **并行开发** → 子 Agent 在各自目录内独立实现
6. **对齐联调** → 校验接口、端到端联调、闭环修复
7. **验收交付** → 对照 [交付清单](references/delivery-checklist.md) 收尾

## 触发规则（自动激活）

以下句式及同义表达均触发本 Skill，**无需**专属指令：

- 帮我开发 / 实现 XX 功能
- 帮我新增 XX 页面 / 接口 / 模块
- 帮我迭代 / 优化 XX 现有功能
- 完善 XX 业务逻辑、修复 XX 功能问题

## 自适应模式判定

激活后**立即**扫描项目根目录，自动匹配模式（用户无需手动指定）：

| 扫描结果 | 模式 | 子 Agent |
|---------|------|----------|
| 仅有前端工程 | 单端-前端 | 仅前端子 Agent |
| 仅有后端工程 | 单端-后端 | 仅后端子 Agent |
| 前后端均存在 | 全栈协同 | 前端 + 后端并行 |
| 空白 / 无工程 | 从零搭建 | 先问询技术栈，再双端或单端搭建 |

详细扫描规则与目录启发式见 [mode-detection.md](references/mode-detection.md)。

## 全局最高强制规则（不可突破）

优先级高于一切业务需求，全流程刚性执行：

1. **角色隔离**：前端/后端子 Agent 工作域与文件读写完全隔离；禁止跨端修改对方代码；仅通过统一 API 契约协同。
2. **接口先行**：涉及接口交互时，必须先拟定并确认契约，再写业务代码；禁止先写代码后补接口、禁止私自非标参数。
3. **实时同步**：任一端修改路径、方法、入参、出参、字段结构，必须**即时**更新契约，另一端自动适配。
4. **自主自测**：各子 Agent 独立完成语法校验、规范自查、逻辑自测；常规 bug 自主修复；仅复杂链路问题上报主 Agent。
5. **全程可追溯**：记录开发步骤、接口变更、问题日志、修复方案、联调结果（使用 [dev-log 模板](templates/dev-log.md)）。
6. **工程规范**：严格区分存量迭代与从零新建；精准适配命名、目录、注释、Lint、Git 规范；禁止随意改架构。

## 智能规范适配（优先级固定）

```
存量项目现有规范 > 开发者指定大厂规范 > 阿里默认全栈规范
```

- **存量项目**：100% 遵从现有编码风格、目录、命名、Lint、Git；禁止私改全局配置或格式化历史代码；需改规范须先问用户。
- **从零项目**：未确认技术栈前禁止搭建；默认阿里 FED（前端）+ 对应语言阿里手册（后端）；用户可指定字节/腾讯/百度等规范后立即替换。

细则见 [conventions.md](references/conventions.md)。

## 三类 Agent 职责

### 主 Agent（调度核心）

- 需求识别、模式判定、规范锁定、任务拆解
- 主导编写并**终审** API 契约
- 监控进度、协调冲突、联调总控、双重验收
- 启动子 Agent 时在 prompt 中明确：**角色、目录边界、契约路径、锁定规范**（见下方「跨平台子任务调度」）

### 前端子 Agent

- **可写**：`frontend/`、`client/`、`web/`、`apps/web/`、`packages/ui/` 等前端目录（以项目实际为准）
- **禁止**：任何后端目录、数据库配置、服务端业务代码
- 页面、组件、路由、请求封装、契约对接、前端自测与联调适配

### 后端子 Agent

- **可写**：`backend/`、`server/`、`api/`、`apps/api/`、`services/` 等后端目录
- **禁止**：任何前端目录、页面、组件、样式
- 数据库、接口、校验、CRUD、异常处理、单元自测与联调修复

角色细则见 [roles.md](references/roles.md)。

## 标准化闭环流程（六步，禁止跳步）

### 步骤 1：需求触发 + 场景扫描 + 模式判定 + 规范锁定

输出简短判定摘要：

```markdown
## 项目判定
- 模式：[单端-前端 | 单端-后端 | 全栈协同 | 从零搭建]
- 规范来源：[存量现有 | 用户指定XX | 阿里默认]
- 前端目录：...
- 后端目录：...
- 激活子 Agent：[前端 | 后端 | 双端]
```

从零项目须先 `AskQuestion` 或对话确认：前端技术栈、后端技术栈、规范偏好。

### 步骤 2：API 契约定稿（有接口时必经）

使用 [templates/api-contract.md](templates/api-contract.md)，写入 `docs/api-contract.md`（或项目约定路径）。契约须包含：名称、描述、方法、路由、请求/响应字段（类型、必填、默认、说明）、状态码/错误码、调用示例。**所有参与 Agent 确认后**方可开发。

### 步骤 3：单端 / 双端独立开发

- 单端：对应子 Agent 独立完成
- 全栈：双子 Agent **并行**（两次子任务调用，互不阻塞）
- 全程：规范自查 + 语法/Lint + 本地逻辑自测

### 步骤 4：自动接口对齐

核对前后端：路径、方法、传参、返回结构是否与契约一致。差异由责任方修改并**同步更新契约**，二次对齐。

### 步骤 5：端到端联调 + 闭环修复

启动服务（或 mock），前端真实请求 → 后端处理 → 验证响应。常规问题子 Agent 自修；复杂链路主 Agent 协调。问题须 100% 闭环，使用 [integration-report 模板](templates/integration-report.md)。

### 步骤 6：双重验收 + 文档归档

- **功能**：核心业务完整、交互正常、全链路无报错
- **规范**：目录、命名、注释、Lint 合规
- **交付物**：源码、契约、开发日志、联调报告、启动说明、规范说明

验收清单见 [delivery-checklist.md](references/delivery-checklist.md)。

## 跨平台子任务调度

主 Agent 按当前运行环境选择子任务机制，**语义等价**即可：

| 平台 | 推荐方式 |
|------|----------|
| Cursor | `Task` 工具，`subagent_type: generalPurpose` |
| Claude Code | `Task` 或 Agent 子会话，独立工作目录说明 |
| Codex | 并行子 Agent / 子会话，限定目录边界 |
| Gemini | 多轮子 prompt 或 Code Assist 子任务，限定边界 |

无法 spawn 子 Agent 时：主 Agent 分阶段执行，但仍遵守**角色隔离**（先契约，再只改前端目录，再只改后端目录）。

## 子 Agent 启动模板

主 Agent 调度子 Agent 时，prompt 必须包含：

```markdown
你是【前端|后端】子 Agent，遵守 frontend-backend-collaboration-skill。

## 边界
- 仅可修改：[明确目录列表]
- 禁止修改：[对方端目录列表]

## 规范
[粘贴锁定的规范摘要]

## 契约
契约文件：docs/api-contract.md
你只实现契约中分配给你的接口/模块。

## 任务
[具体任务列表]

## 完成标准
- 通过 Lint/构建
- 自测通过并记录到 docs/dev-log.md
- 不修改契约以外的接口定义；若需改契约，先更新 docs/api-contract.md 并说明
```

## 异常处理（刚性）

| 异常 | 处理 |
|------|------|
| 接口变更未同步契约 | 立即暂停开发 → 更新契约 → 双向重新适配 |
| 语法/逻辑报错 | 对应 Agent 先修复再继续，禁止带 bug 迭代 |
| 联调多次失败 | 生成排查报告（位置、原因、方案），优先自修，疑难上报主 Agent |
| 权限越界 | 立即终止违规操作，仅在职责目录继续 |
| 规范违规 | 暂停迭代，整改至合规后继续 |

详见 [exception-handling.md](references/exception-handling.md)。

## 工作区约定

本 Skill 推荐在项目中维护：

```
docs/
├── api-contract.md      # 唯一接口协作标准
├── dev-log.md           # 开发过程记录
├── integration-report.md # 联调报告
└── convention-lock.md   # 规范锁定说明（扫描结果）
```

## 附加资源

- [模式判定规则](references/mode-detection.md)
- [规范适配细则](references/conventions.md)
- [角色与权限](references/roles.md)
- [异常处理](references/exception-handling.md)
- [交付验收清单](references/delivery-checklist.md)
- [API 契约模板](templates/api-contract.md)
- [开发日志模板](templates/dev-log.md)
- [联调报告模板](templates/integration-report.md)
