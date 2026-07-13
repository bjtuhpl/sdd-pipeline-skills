---
name: sdd-design-doc
description: "技术设计阶段。基于已确认的需求文档，输出技术设计方案到 docs/sdd/<feature>/design.md，等待用户 review 通过后进入下一阶段。"
---

# SDD 技术设计

## 概述

基于已通过 review 的需求文档，输出技术设计方案。包含架构设计、模块划分、方案对比等。

## 前提

- `requirements.md` 已通过用户 review
- 已确认 feature-name

## 输出文档

`docs/sdd/<feature-name>/design.md`

## 过程

### Step 1: 阅读需求
读取 `docs/sdd/<feature-name>/requirements.md`，充分理解需求。

### Step 2: 技术探索
需要时查看代码库，了解现有架构、技术栈、约定。

### Step 3: 设计方案
通过对话或直接设计，输出以下内容：

```markdown
# 技术设计: <feature-name>

## 架构概览

## 模块划分

| 模块 | 职责 | 关键文件 |
|------|------|----------|

## 数据流 / API 设计

## 数据库变更

## 方案对比

| 方案 | 优点 | 缺点 | 推荐 |
|------|------|------|------|

## 依赖关系

## 安全考量

## Review Checklist

- [ ] 是否符合现有架构风格
- [ ] 是否有性能风险
- [ ] 是否有安全风险
- [ ] 是否考虑错误处理
- [ ] 是否考虑可测试性
```

### Step 4: 更新状态
更新 `_status.md`：
- Completed 添加 "design"
- Current Phase 改为 "task-decomposition"
- Status 改为 "AWAITING_REVIEW"

### Step 5: 等待 Review
输出提示：

```
📄 技术设计文档已生成: docs/sdd/<feature-name>/design.md

请 review 该文档，确认后回复 "design 通过"。
如需修改，请说明具体意见。

确认后，我将进入下一阶段：**任务拆解**。
```
