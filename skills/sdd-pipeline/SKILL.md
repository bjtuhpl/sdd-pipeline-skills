---
name: sdd-pipeline
description: "SDD（Structured Software Design）主流程入口。提供三种流程级别供用户选择，按阶段推进：需求分析 → 设计 → 拆解 → 实现与验证，支持回溯回路。适用于新功能、新特性开发。"
---

# SDD Pipeline — 全流程编排

## 概述

SDD（Structured Software Design）Pipeline 是整套流程的**入口和编排器**。当用户提出一个新需求时，启动此 skill。

**适用场景：** 需求明确的新功能开发、模块新增、架构调整。对于单文件 bugfix 或简单配置修改，建议直接对话实现，无需启动此流程。

## 初始化

开始前，确定 feature-name 并选择流程级别：

1. 向用户确认 feature 名称（如 "用户登录"）
2. **请用户选择流程级别**：
   ```
    请选择流程级别：
      [1] 快速修复 —— 适用于单文件改动、bugfix
          流程：实现与验证 → 一次 review
          产出：fix-note.md
      [2] 轻量流程 —— 适用于小型功能、局部改动
          流程：需求简析 → 实现与验证 → 两次 review
          产出：requirements.md + summary.md
      [3] 完整 SDD  —— 适用于新模块、跨模块改动、架构级变更
          流程：需求分析 → 技术设计 → 任务拆解 → 实现与验证 → 四次 review
          产出：requirements.md + design.md + tasks.md + summary.md
   ```
3. 创建目录：`docs/sdd/<feature-name>/`
4. 创建 `docs/sdd/<feature-name>/_status.md`，内容如下：
   ```markdown
   # SDD Pipeline Status
   - Feature: <feature-name>
   - Level: L3
   - Started: <当前时间>
   - Status: IN_PROGRESS
   - Current Phase: requirements
   - Completed: []
   - Current Sub-Step: (无)
   - Phase Graph: requirements → design → task-decomposition → implementation-verification
   - Rollback History: []
   - Convergence Guard:
       requirements: 0
       design: 0
       task-decomposition: 0
       implementation-verification: 0
       threshold: 3
   ```

## 流程级别详述

---

### Level 1: 快速修复

产出 `docs/sdd/<feature-name>/fix-note.md` 记录修复说明。

**Phase 1: 实现与验证**
1. 对话确认：修复内容、原因、涉及文件
2. 直接实现代码 + 测试
3. 运行测试确认通过
4. 写入 `fix-note.md`（模板如下）
5. 更新 `_status.md`：Status → AWAITING_REVIEW
6. 等待用户 review

```markdown
# 修复记录: <简述>
- 原因:
- 涉及文件:
- 验证结果:
```

---

### Level 2: 轻量流程

**Phase 1: 需求简析**
- 对话式确认核心功能与验收标准（不执行完整需求分析流程）
- 产出精简版 `docs/sdd/<feature-name>/requirements.md`
- 等待用户 review 通过后进入下一阶段

**Phase 2: 实现与验证**
- 使用下方定义的「实现与验证阶段」流程
- 等待用户最终 review

---

### Level 3: 完整 SDD

**Phase 1: 需求分析**
- 告知用户："我将使用 sdd-requirement-analysis skill 进行需求分析"
- 加载并执行 sdd-requirement-analysis

**Phase 2: 技术设计**
- 等待用户对 requirements.md review 通过
- 告知用户："我将使用 sdd-design-doc skill 进行技术设计"
- 加载并执行 sdd-design-doc

**Phase 3: 任务拆解**
- 等待用户对 design.md review 通过
- 告知用户："我将使用 sdd-task-decomposition skill 进行任务拆解"
- 加载并执行 sdd-task-decomposition

**Phase 4: 实现与验证**
- 等待用户对 tasks.md review 通过
- 使用下方定义的「实现与验证阶段」流程
- 等待用户最终 review

---

## 实现与验证阶段（L2/L3 共用）

替代原「实现 → 审查 → 测试」三个串行阶段，合为一个阶段内部三步并行/串行完成，**用户只需一次 final review**：

```
Phase 内部子步骤：
  4a. 代码实现
      - 加载 sdd-implementation（**管道模式**），执行代码实现
      - 实现 + 编译验证完成后，更新 `Current Sub-Step` 为 "4b"
      - 直接进入下一子步骤

  4b. 自动审查
      - 加载 sdd-review（**自动修复模式**），运行代码审查
      - 判定问题的根因层级，决定处理方式：
        │
        ├── 代码层问题（Bug/逻辑错误/命名等）
        │   └── P0 → 自动修复并重新验证，不打断用户
        │   └── P1/P2 → 记录到报告中
        │
        ├── 设计层问题（API 签名变更/模块职责不清/数据模型错误）
        │   └── 无法在代码层修复 → 记录到报告中
        │   └── 标记为 "rollback-needed: design"
        │   └── 停止当前子步骤，触发回溯回路
        │
        └── 需求层问题（功能遗漏/场景未覆盖/验收标准偏差）
            └── 记录到报告中
            └── 标记为 "rollback-needed: requirements"
            └── 停止当前子步骤，触发回溯回路

  4c. 测试验证
      - 运行单元测试 + 集成测试
      - 测试失败时判定根因：
        │
        ├── 代码层失败（断言不对/边界没覆盖）
        │   └── 修复代码 + 重新运行测试
        │
        ├── 设计层失败（集成测试发现模块间接口不匹配）
        │   └── 标记为 "rollback-needed: design"
        │   └── 停止当前子步骤，触发回溯回路
        │
        └── 需求层失败（测试发现功能缺失/行为与需求不一致）
            └── 标记为 "rollback-needed: requirements"
            └── 停止当前子步骤，触发回溯回路

  4d. 输出汇总
      - 合并输出：`docs/sdd/<feature-name>/summary.md`
      - 内容：实现简述 + 审查报告摘要 + 测试报告
      - 更新 `Current Sub-Step` 为 "(无)"
```

更新 `_status.md`：
- Completed 添加 "implementation-verification"
- Status 改为 "AWAITING_REVIEW"

等待用户 final review。

---

## 回溯回路

### 触发条件

```
触发源 A: 用户 review 时指出前序阶段的问题
  └── 用户说 "需求不对" → 回退 Phase 1 (requirements)
  └── 用户说 "设计有问题" → 回退 Phase 2 (design)
  └── 用户说 "任务拆解漏了" → 回退 Phase 3 (task-decomposition)

触发源 B: 自动审查（4b）发现不可在代码层修复的根源问题
  └── 设计层问题 → 回退 Phase 2 (design)
  └── 需求层问题 → 回退 Phase 1 (requirements)

触发源 C: 测试失败（4c）追踪到前序阶段
  └── 设计层失败 → 回退 Phase 2 (design)
  └── 需求层失败 → 回退 Phase 1 (requirements)
```

### 回退执行步骤

当回退被触发时，按以下步骤执行：

**Step 1: 收敛检查**
- 检查 `Convergence Guard` 中目标阶段的计数
- 如果 ≥ threshold（默认 3），暂停流程并提示用户：
  ```
  ⚠️ 设计阶段已回退 3 次，建议暂停并重新审视整体方案
  ```
- 否则继续

**Step 2: 确定回退范围**
- 目标阶段回退后，之后的所有阶段产物失效
- 确定受影响产物清单

**Step 3: 处理产物**

| 目标阶段 | 失效产物 | 处理方式 |
|----------|----------|----------|
| Phase 1 (requirements) | design.md + tasks.md + 所有代码 + summary.md | rename 追加 `.rolled-back.<timestamp>` |
| Phase 2 (design) | tasks.md + 所有代码 + summary.md | 同上 |
| Phase 3 (task-decomposition) | 所有代码 + summary.md | 同上 |
| Phase 4 (implementation-verification) | summary.md | 同上 |

代码文件的处理：
- 已实现但被回退的代码：在文件头部添加注释 `// rolled-back: <原因>`，保留不删
- git：不 commit 未完成的代码，保持工作区状态

**Step 4: 更新状态**
```markdown
# 更新 _status.md 示例
- Completed: [requirements]  ← design 及之后被移除
- Current Phase: design
- Current Sub-Step: (无)
- Rollback History:
  - [#1 10:00] implementation-verification.4b → design
    原因: API 设计不兼容
    影响文档: tasks.md(已重命名) + 代码(已标记)
- Convergence Guard:
    requirements: 0
    design: 1       ← 递增
    task-decomposition: 0
    implementation-verification: 0
    threshold: 3
```

**Step 5: 修复与重推**
- 回到目标阶段，重新执行该阶段的完整流程
- 完成后重新推进到后续阶段（之前的 Review 视为无效，需重新 review）

### 多层回退处理

如果修复过程中发现还需要进一步回退：
1. 按相同流程再执行一次回退
2. 在 `Rollback History` 中追加新条目，与之前的回退形成链式记录：
   ```
   Rollback History:
     - [#1 10:00] implementation-verification.4b → design
     - [#2 10:30] design → requirements (在修复设计时发现需求遗漏)
   ```
3. 各阶段的收敛计数独立计算，互不影响

### 用户通知

每次回退后，向用户说明：
```
↩ 回退到 [design] 阶段
原因: 自动审查发现 API 设计不兼容
已处理: tasks.md (已归档) + 实现代码 (已标记)
原设计文档保留在 design.md.rolled-back.<时间戳>
请 review 修改后的设计文档。
```

---

## 状态更新

每个阶段完成后，更新 `_status.md`：
- 将当前阶段加入 Completed 列表
- 更新 Current Phase 为下一阶段
- 更新 Status 为 AWAITING_REVIEW

## 完成

所有阶段通过后：
1. 更新 `_status.md`：Status → COMPLETED, Current Phase → completed
2. 告知用户实现完成，并提供完整汇总
