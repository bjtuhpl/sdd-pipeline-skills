---
name: sdd-task-decomposition
description: "任务拆解阶段。将技术设计方案拆分为可独立执行的任务清单，输出到 docs/sdd/<feature>/tasks.md，等待用户 review 通过后进入下一阶段。每个任务应可分配给子代理独立实现。"
---

# SDD 任务拆解

## 概述

将技术设计拆解为可并行、可独立执行的任务。每个任务应有明确边界、文件范围、依赖关系和验收条件。

## 前提

- `design.md` 已通过用户 review
- 已确认 feature-name

## 输出文档

`docs/sdd/<feature-name>/tasks.md`

## 过程

### Step 1: 阅读设计
读取 `docs/sdd/<feature-name>/design.md`，理解模块划分和依赖关系。

### Step 2: 拆解任务
按照以下原则拆解：
- **每个任务一个文件**，边界清晰
- **明确依赖关系**，标注前置任务
- **尽可能并行**，减少串行依赖
- **每个任务可独立测试**，有明确验收条件
- **每个任务必须包含配套的测试类** (`xxxTest.java`)，覆盖正向流程、异常分支、边界场景
- **粒度适中**：一个任务不应超过 1-2 天的工时

```markdown
# 任务清单: <feature-name>

## 总览
- 总任务数: N
- 可并行任务: M 个
- 串行阶段: K 个

## 依赖图
```
Task 1 ──→ Task 2 ──→ Task 3
  ├──→ Task 4 ────────┤
  └──→ Task 5 ────────┘
```

## 任务列表

### Task 1: [标题]
- 负责模块:
- 涉及文件:
  - 新增: path/to/file
  - 修改: path/to/file
- 前置依赖: 无 / Task X
- 功能描述:
- 验收条件:
  - [ ] 条件 1
  - [ ] 条件 2
- 测试要求:

### Task 2: ...
```

### Step 3: 更新状态
更新 `_status.md`：
- Completed 添加 "task-decomposition"
- Current Phase 改为 "implementation-verification"
- Status 改为 "AWAITING_REVIEW"

### Step 4: 等待 Review
输出提示：

```
📄 任务清单已生成: docs/sdd/<feature-name>/tasks.md

请 review 该文档，确认后回复 "tasks 通过"。
如需修改，请说明具体意见。

确认后，我将进入下一阶段：**实现与验证**。
```
