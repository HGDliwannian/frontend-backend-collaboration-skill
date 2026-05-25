# 使用示例

## 示例 1：全栈协同（存量项目）

**用户**：帮我开发用户头像上传功能，前后端都要。

**主 Agent 行为**：

1. 扫描发现 `frontend/` + `backend/` → 全栈协同模式
2. 读取 ESLint、pom.xml → 锁定存量规范 → `docs/convention-lock.md`
3. 编写 `docs/api-contract.md`：`POST /api/v1/user/avatar`
4. 并行启动两个 Task：
   - 前端子 Agent：上传组件、FormData 请求
   - 后端子 Agent：Multipart 接口、存储逻辑
5. 对齐契约 → 联调 → 输出交付摘要

---

## 示例 2：仅前端

**用户**：优化订单列表页的筛选交互。

**主 Agent 行为**：

1. 扫描仅 `frontend/` → 单端-前端模式
2. 仅启动前端子 Agent，不调度后端
3. 若无新接口，可跳过契约步骤（或更新既有契约的「前端备注」）
4. 前端自测 → 验收交付

---

## 示例 3：从零搭建

**用户**：做一个待办事项全栈项目。

**主 Agent 行为**：

1. 扫描根目录为空 → 从零搭建模式
2. AskQuestion：前端 React？后端 Node？规范默认阿里？
3. 用户确认后 → 初始化 monorepo 结构 + convention-lock
4. 全量 api-contract（CRUD 待办）
5. 双子 Agent 并行 scaffold + 业务实现
6. 联调 → README 启动说明

---

## 子 Agent Prompt 片段（复制参考）

```markdown
你是后端子 Agent，遵守 frontend-backend-collaboration-skill。

## 边界
- 仅可修改：backend/src/**、backend/src/main/resources/**
- 禁止修改：frontend/**

## 规范
Spring Boot 3，Controller-Service-Repository 分层，统一返回体 {code,message,data}

## 契约
docs/api-contract.md — 实现「1. 创建待办」「2. 列表查询」

## 任务
1. 创建 Todo 实体与表结构
2. 实现两个接口并通过单元测试
3. 更新 dev-log.md

## 完成标准
./mvnw test 通过；curl 自测两个接口成功
```
