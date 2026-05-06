# Project Harness Template

一个面向 Harness Engineering 的项目级模板仓库。它不再把重点放在“写一份
更长的 prompt”，而是把仓库本身设计成 agent 的 record system：知识、计划、
约束、检查、证据都落在版本化文件中。

## 设计目标

- 只保留一个 tracked instruction entrypoint：`AGENTS.md`
- 用 `docs/` 代替散落的隐性记忆
- 用 `plans/` 代替一次性的 `TASKS.md`
- 用 `checks/` 承载可执行约束
- 用 `evidence/` 承载完成证明
- 保留向 Claude、OpenCode 等平台迁移的通道，但不在仓库里维护多份指令真相

## 目录结构

```text
.
├── AGENTS.md
├── README.md
├── docs/
│   ├── index.md
│   ├── architecture/
│   ├── workflows/
│   ├── references/
│   ├── decisions/
│   └── debt/
├── plans/
│   ├── PLANS.md
│   ├── active/
│   ├── completed/
│   └── templates/
├── checks/
│   ├── README.md
│   └── scripts/
└── evidence/
    ├── baselines/
    ├── reports/
    └── incidents/
```

## 使用方式

1. 将本仓库复制到你的项目根目录。
2. 先阅读 `AGENTS.md` 和 `docs/index.md`，再按项目实际情况补齐
   `docs/architecture/`、`docs/workflows/` 和 `checks/`。
3. 遇到非 trivial 任务时，在 `plans/active/` 下创建计划文件，而不是新建
   `TASKS.md`。
4. 当规则足够稳定时，将它们从 `docs/` 提升到 `checks/`，再视需要进入 CI。

## 核心观念

### 1. `AGENTS.md` 只做导航

`AGENTS.md` 是入口，不是百科全书。它负责说明阅读顺序、规则分层和完成协议，
而不是承载所有上下文。

### 2. 仓库是持久化记忆系统

重要知识应当被写回仓库，而不是只留在对话里：

- 架构边界和不变量 -> `docs/architecture/`
- 工作流和操作约定 -> `docs/workflows/`
- 任务状态和决策 -> `plans/`
- 可执行约束 -> `checks/`
- 验证证据 -> `evidence/`
- 尚未编码化的反复摩擦 -> `docs/debt/`

### 3. 约束需要分层

这份模板把约束分成两大类：

- `cognition`
  解释 agent 应该如何理解项目、如何选择动作、如何记录上下文
- `constraint`
  解释 agent 必须满足什么、什么属于越界、哪些内容需要验证

它们再按介质强度落入 `AGENTS.md`、`docs/`、`plans/`、`checks/` 和 CI。

### 4. Harness 要能自进化

重复出现的问题不应永远停留在聊天经验里，而要沿着下面的路径升级：

`plan note -> docs rule -> executable check -> CI gate`

对应的流程文档见 [docs/workflows/harness-evolution.md](docs/workflows/harness-evolution.md)。

## 跨平台迁移

本仓库不再维护 `CLAUDE.md` 镜像文件。跨平台迁移的原则是：

- `AGENTS.md` 始终是唯一 canonical source
- 平台需要专用入口时，使用未跟踪的本地 shim 指回 `AGENTS.md`
- 不允许在多个入口文件中分叉维护规则

具体示例见 [docs/references/portability.md](docs/references/portability.md)。

## 最小验证

仓库内置了一个基础结构检查脚本：

```bash
bash checks/scripts/validate-harness-layout.sh
```

它不是完整 CI，只负责验证这份模板的关键结构是否存在，以及 `AGENTS.md`
是否仍在指向 `docs/index.md` 与 `plans/PLANS.md`。
