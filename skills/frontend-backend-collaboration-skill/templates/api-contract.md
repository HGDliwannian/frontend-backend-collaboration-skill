# API 接口契约

> 前后端唯一协作标准。任一端变更须同步更新本文档并注明版本。

**版本**：v1.0.0  
**更新日期**：YYYY-MM-DD  
**负责人**：主 Agent 终审

---

## 通用约定

### Base URL

```
开发环境：http://localhost:PORT/api
```

### 统一响应体

```json
{
  "code": 0,
  "message": "success",
  "data": {}
}
```

### 通用状态码

| code | 含义 |
|------|------|
| 0 | 成功 |
| 400 | 参数错误 |
| 401 | 未认证 |
| 403 | 无权限 |
| 404 | 资源不存在 |
| 500 | 服务器错误 |

### 通用请求头

| Header | 必填 | 说明 |
|--------|------|------|
| Content-Type | 是 | application/json |
| Authorization | 视接口 | Bearer {token} |

---

## 接口列表

### 1. [接口名称]

**描述**：简要业务说明  
**负责人**：前端 / 后端 / 双端

| 项 | 值 |
|----|-----|
| 方法 | GET / POST / PUT / DELETE |
| 路径 | `/api/v1/resource` |

#### 路径参数

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| id | string | 是 | 资源 ID |

#### 查询参数

| 参数 | 类型 | 必填 | 默认 | 说明 |
|------|------|------|------|------|
| page | number | 否 | 1 | 页码 |

#### 请求体

```json
{
  "field": "string"
}
```

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| field | string | 是 | 示例字段 |

#### 响应 data

```json
{
  "id": "string",
  "field": "string"
}
```

#### 错误码

| code | message | 场景 |
|------|---------|------|
| 40001 | 参数无效 | field 为空 |

#### 调用示例

```bash
curl -X POST 'http://localhost:8080/api/v1/resource' \
  -H 'Content-Type: application/json' \
  -d '{"field":"value"}'
```

---

## 变更记录

| 版本 | 日期 | 变更说明 | 负责人 |
|------|------|----------|--------|
| v1.0.0 | YYYY-MM-DD | 初稿 | 主 Agent |
