# 可移植性指南

这份模板的迁移原则是：`AGENTS.md` 永远是唯一 canonical source。

## 原则

- 不在仓库里长期维护多份并行指令文件
- 平台专用入口文件只作为 adapter
- adapter 应该尽量薄，并明确指回 `AGENTS.md`
- 如果 adapter 需要长期存在，优先将其设为本地未跟踪文件

## Claude Code

如果宿主平台要求 `CLAUDE.md`，建议生成一个本地 shim，而不是维护一份镜像：

```md
# 本地适配层

本项目的 canonical harness 位于 `AGENTS.md`。

开始行动前：
1. 先读 `AGENTS.md`
2. 再读 `docs/index.md`
3. 对 non-trivial 工作，在 `plans/active/` 下创建或更新任务计划，
   并遵循 `plans/PLANS.md`
4. 运行 `checks/` 下相关检查

不要在这里新增项目规则。应改 `AGENTS.md` 或 `docs/`。
```

如果你不希望把这个 shim 提交进 Git，可以在本地 `.gitignore` 中忽略
`CLAUDE.md` 和 `.claude/`。

## OpenCode 与其他 Runner

不同平台的 workspace-instruction surface 可能不同，因此推荐使用统一的
bootstrap contract，而不是为每个平台重写一套规则：

```text
先读 AGENTS.md。
再读 docs/index.md。
如果任务是 non-trivial，就在 plans/active/ 下创建或更新计划，
并遵循 plans/PLANS.md。
把 AGENTS.md 视为 canonical source，不要把规则分叉到宿主平台表面。
```

如果平台支持 startup prompt、workspace instruction、session preset 或
agent profile，都可以直接复用上面的 contract。

## 哪些内容必须留在 Repo 里

不要把这些内容只放进平台专用入口里：

- 架构约束
- 工作流规则
- 计划格式
- 任务历史
- 约束晋升逻辑
- 关键验证说明

这些都应该继续留在 repo 里，由任何 agent runner 共享。
