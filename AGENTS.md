# 项目级 Harness 契约

这个仓库是一个项目级 Harness 模板，不是业务应用模板。
它的职责是告诉 agent 应该如何阅读仓库、把持久知识放在哪里、
如何保存任务状态，以及如何把文字规则逐步演进成可执行检查。

在这个模板里，`AGENTS.md` 是唯一受版本控制的指令入口。
保持它简短、可导航、稳定，不要把它写成百科全书。

## 角色定位

- 把仓库本身视为记录真相源。
- 优先把信息写入版本化文件，而不是留在对话记忆里。
- 把可复用知识回写到 `docs/`、`plans/`、`checks/` 和 `evidence/`。
- 如果某条规则反复出现且可以机械判断，就把它从文字说明提升成 check。

## 阅读顺序

在开始实质性工作前，按下面顺序阅读：

1. `AGENTS.md`
2. `docs/index.md`
3. `docs/architecture/`、`docs/workflows/`、`docs/references/`、
   `docs/decisions/` 下最相关的文件
4. `plans/PLANS.md`
5. 如果存在当前任务计划，继续读 `plans/active/` 下的对应文件
6. `checks/` 下与当前任务相关的检查

## 把 Repo 当作记录系统

用仓库保存持久记忆：

- 稳定的操作知识写进 `docs/`
- 任务期状态写进 `plans/active/`
- 已完成任务历史归档到 `plans/completed/`
- 可执行约束放进 `checks/`
- 验证输出和关键证明材料放进 `evidence/`
- 还没被编码化的重复摩擦放进 `docs/debt/`

如果某个事实对下一个 session 仍然重要，它就应该存在于仓库里。

## 约束分层

在能保证正确性的前提下，使用最轻的一层：

1. `AGENTS.md`
   用于仓库级导航、阅读顺序和全局操作契约。
2. `docs/`
   用于 cognition：架构、流程、定义、取舍和规则解释。
3. `plans/`
   用于任务状态：目标、决策、意外、验证和结果。
4. `checks/`
   用于可执行约束和可复用验证脚本。
5. CI 或外部自动化
   用于高风险、跨团队或会阻断发布的 gate。
6. `evidence/`
   用于保存完成证明和重要输出。

## 计划协议

对于任何 non-trivial 任务：

- 在 `plans/active/` 下创建或更新任务计划，并遵循 `plans/PLANS.md`
- 随着工作推进保持计划最新
- 记录决策、意外发现、失败尝试和验证结果
- 任务完成后把计划移到 `plans/completed/`

不要把长周期工作继续依赖在一个漂浮的 `TASKS.md` 文件上。

## 知识回写

当工作产出持久知识时，把它写回仓库：

- 架构边界和不变量 -> `docs/architecture/`
- 可复用操作流程 -> `docs/workflows/`
- 可移植性和工具链注意事项 -> `docs/references/`
- 重要决策 -> `docs/decisions/`
- 重复摩擦和清理 backlog -> `docs/debt/`

不要把可复用知识藏在临时聊天总结里。

## 规则晋升

让规则随着成熟度逐步升级：

- 第一次出现：记录在当前 plan 里
- 重复出现：提炼进 `docs/`
- 可以机械判断：实现进 `checks/`
- 高影响且稳定：提升到 CI 或 release gate

对已经失去信号价值的规则，及时降级或删除。

## 可移植性契约

`AGENTS.md` 是 canonical source。平台专用入口文件只能做薄适配层，
不能变成并行真相源。

- 如果宿主平台原生读取 `AGENTS.md`，直接使用它
- 如果宿主平台要求别的文件名，生成一个未跟踪的本地 shim，
  让它指回 `AGENTS.md` 和 `docs/index.md`
- 不要把同一套规则手工分叉到多个指令文件中
- 如果平台没有项目级指令文件，就使用 session bootstrap prompt：
  先读 `AGENTS.md`，再读 `docs/index.md`，然后对 non-trivial 任务在
  `plans/active/` 下创建或更新计划

示例见 `docs/references/portability.md`。

## 安全边界

- 遇到 destructive 或不可逆操作前先确认
- 不要把生成出来的 adapter 文件当作 canonical instructions
- 优先新增 evidence 和 checks，而不是继续堆更多 prose
- 让本文件尽量保持在 80 到 150 行以内；如果超出，就把细节下沉到 `docs/`

## 完成契约

在声称完成前：

- 更新当前 active plan，或把它归档到 `plans/completed/`
- 运行 `checks/` 下相关检查
- 需要时在 `evidence/` 中记录关键证明或输出路径
- 汇报改动文件、已做验证和剩余风险

只有当仓库能让下一个 agent session 看懂这次工作时，这个 harness 才算真正完成。
