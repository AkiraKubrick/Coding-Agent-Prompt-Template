# Portability Guide

这份模板的迁移原则是：`AGENTS.md` 永远是唯一 canonical source。

## 原则

- 不在仓库里长期维护多份并行 instruction files
- 平台专用入口文件只作为 adapter
- adapter 应该尽量薄，并明确指回 `AGENTS.md`
- 如果 adapter 需要长期存在，优先将其设为本地未跟踪文件

## Claude Code

如果宿主平台要求 `CLAUDE.md`，建议生成一个本地 shim，而不是维护一份镜像：

```md
# Local adapter

The canonical project harness lives in `AGENTS.md`.

Before acting:
1. Read `AGENTS.md`
2. Read `docs/index.md`
3. For non-trivial work, create or update a task plan under `plans/active/`
   using `plans/PLANS.md`
4. Run the relevant checks under `checks/`

Do not add project rules here. Update `AGENTS.md` or `docs/` instead.
```

如果你不希望把这个 shim 提交进 Git，可以在本地 `.gitignore` 中忽略
`CLAUDE.md` 和 `.claude/`。

## OpenCode And Other Runners

不同平台的 workspace-instruction surface 可能不同，因此推荐使用统一的
bootstrap contract，而不是为每个平台重写一套规则：

```text
Read AGENTS.md first.
Then read docs/index.md.
If the task is non-trivial, create or update a plan under plans/active/
using plans/PLANS.md.
Treat AGENTS.md as canonical and do not fork rules into this host surface.
```

如果平台支持 startup prompt、workspace instruction、session preset 或
agent profile，都可以直接复用上面的 contract。

## What Must Stay In Repo

不要把这些内容只放进平台专用入口里：

- 架构约束
- 工作流规则
- 计划格式
- 任务历史
- 约束晋升逻辑
- 关键验证说明

这些都应该继续留在 repo 里，由任何 agent runner 共享。
