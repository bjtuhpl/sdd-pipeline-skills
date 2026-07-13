---
name: sdd-requirement-analysis
description: "需求分析阶段。将原始需求转化为结构化需求文档。输出 docs/sdd/<feature>/requirements.md，等待用户 review 通过后进入下一阶段。"
---

# SDD 需求分析

## 概述

将用户的原始需求/痛点转化为结构化的需求规格文档。

## 前提

- `sdd-pipeline` 已完成初始化
- 已确认 feature-name

## 输出文档

`docs/sdd/<feature-name>/requirements.md`

## 过程

### Step 1: 需求探索
通过对话了解以下内容（逐项确认，不要一次性全问）：
- **背景**：为什么需要这个功能？解决什么问题？
- **目标**：核心目标是什么？
- **用户故事**：谁会用？怎么用？
- **功能需求**：具体要做什么？
- **非功能需求**：性能、安全、可用性等
- **验收标准**：怎样算"做好了"？
- **边界与约束**：不做什么？有什么限制？
- **风险点**：可能的问题

### Step 2: 撰写文档
按以下模板写入 `docs/sdd/<feature-name>/requirements.md`：

```markdown
# 需求分析: <feature-name>

## 背景

## 目标

## 用户故事

## 功能需求

## 非功能需求

## 验收标准

## 边界与约束

## 风险点

## 待确认项
```

### Step 3: 更新状态
更新 `_status.md`：
- Completed 添加 "requirements"
- Current Phase 改为 "design"
- Status 改为 "AWAITING_REVIEW"

### Step 4: 等待 Review
输出提示：

```
📄 需求文档已生成: docs/sdd/<feature-name>/requirements.md

请 review 该文档，确认后回复 "requirements 通过"。
如需修改，请说明具体意见。

确认后，我将进入下一阶段：**技术设计**。
```
