# 智能规范适配

## 优先级（刚性，不可逆）

```
存量项目现有规范 > 开发者指定大厂规范 > 阿里默认全栈规范
```

## 存量迭代项目

激活后扫描并锁定：

- 代码风格：`.editorconfig`、`.prettierrc`、`.eslintrc*`、`checkstyle.xml` 等
- 目录结构：对照现有 `src/` 布局，新文件放同级同类目录
- 命名：变量/函数/类/文件/接口与邻近文件一致
- 注释：JSDoc、JavaDoc、Go doc 等与项目一致
- Git：读取最近 10 条 commit message 推断风格
- Lint：运行项目已有 lint 命令，新增代码必须通过

**禁止**：

- 引入新框架或升级大版本
- 批量格式化历史文件
- 修改全局配置（除非用户明确同意）

## 从零新建项目

**未确认前禁止写业务代码**。须确认：

1. 前端技术栈（如 React 18 + TS + Vite）
2. 后端技术栈（如 Spring Boot 3 + MySQL）
3. 规范偏好（默认 / 阿里 / 字节 / 腾讯 / 百度 / 自定义）

### 默认：阿里规范

| 端 | 参考 |
|----|------|
| 前端 | 阿里 FED 规范：目录分层、组件命名、CSS 方案、请求封装 |
| 后端 | 对应语言阿里开发手册：分层 Controller-Service-DAO、统一返回体、异常体系 |
| 通用 | 统一 API 前缀、RESTful、语义化版本、Conventional Commits |

用户指定其他大厂规范后，在 `docs/convention-lock.md` 记录并全程替换默认。

## 规范锁定文档

创建 `docs/convention-lock.md`：

```markdown
# 规范锁定

## 来源
存量现有 | 用户指定：字节前端规范 | 阿里默认

## 前端
- 框架：...
- 目录：...
- 命名：PascalCase 组件，camelCase 变量
- Lint：eslint --fix

## 后端
- 框架：...
- 分层：controller / service / repository
- 返回体：{ code, message, data }
- Lint：...

## Git
- 分支：feature/xxx
- Commit：feat(scope): description
```

子 Agent prompt 中必须粘贴「规范锁定」摘要。
