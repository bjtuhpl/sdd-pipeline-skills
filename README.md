# SDD Pipeline Skill Pack

结构化软件开发（Structured Software Design, SDD）的 OpenCode skill 套件。

## 概述

SDD Pipeline 是一套面向 AI 驱动的结构化软件开发流程，提供从需求分析到代码审查的全流程编排。支持三种流程级别以适应不同场景。

## 包含的 Skill

| Skill | 职责 |
|-------|------|
| `sdd-pipeline` | 主流程入口，编排器。提供三种流程级别供用户选择 |
| `sdd-requirement-analysis` | 将原始需求转化为结构化需求文档 |
| `sdd-design-doc` | 输出技术设计方案（架构、模块、API 等） |
| `sdd-task-decomposition` | 将设计拆解为可并行执行的任务清单 |
| `sdd-implementation` | 使用子代理并行实现代码 |
| `sdd-review` | 代码审查，支持自动修复 |

## 三种流程级别

```
[1] 快速修复   —— 单文件改动、bugfix
     流程：实现与验证 → 一次 review

[2] 轻量流程   —— 小型功能、局部改动
     流程：需求简析 → 实现与验证 → 两次 review

[3] 完整 SDD   —— 新模块、跨模块、架构级变更
     流程：需求分析 → 技术设计 → 任务拆解 → 实现与验证 → 四次 review
```

## 安装

### 前置要求

- [OpenCode](https://opencode.ai) 已安装
- 确保 `~/.agents/skills/` 目录存在（如不存在，运行 opencode 后会自动创建）

### 方式一：克隆到本地

```bash
git clone https://github.com/<your-username>/sdd-pipeline-skills.git
cd sdd-pipeline-skills

# 将 skills 目录复制到 OpenCode skills 目录
# Windows PowerShell:
Copy-Item -Recurse -LiteralPath ".\skills\*" -Destination "$env:USERPROFILE\.agents\skills\"

# macOS / Linux:
# cp -r ./skills/* ~/.agents/skills/
```

### 方式二：使用安装脚本

```powershell
# Windows PowerShell (以管理员身份运行)
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\install.ps1
```

```bash
# macOS / Linux
chmod +x install.sh
./install.sh
```

## 使用

在 OpenCode 对话中：

```
请帮我实现一个用户登录功能，使用 SDD 完整流程（Level 3）。
```

OpenCode 会自动加载 `sdd-pipeline` skill，引导你完成整个流程。

## 项目结构

```
sdd-pipeline-skills/
├── README.md
├── install.ps1          # Windows 安装脚本
│
├── skills/
│   ├── sdd-pipeline/
│   │   └── SKILL.md     # 主流程编排
│   ├── sdd-requirement-analysis/
│   │   └── SKILL.md     # 需求分析
│   ├── sdd-design-doc/
│   │   └── SKILL.md     # 技术设计
│   ├── sdd-task-decomposition/
│   │   └── SKILL.md     # 任务拆解
│   ├── sdd-implementation/
│   │   └── SKILL.md     # 代码实现
│   └── sdd-review/
│       └── SKILL.md     # 代码审查
│
└── ...（后续版本可加入模板文件等）
```

## 依赖 Skill

SDD Pipeline 的 `implementation` 阶段依赖以下内置 skill 提供并行实现能力：

- `dispatching-parallel-agents` — 分配子代理并行执行任务
- `test-driven-development` — TDD 开发规范
- `requesting-code-review` — 代码审查辅助

请确保这些 skill 存在于 `~/.agents/skills/` 目录中（OpenCode 默认自带）。

## License

MIT
