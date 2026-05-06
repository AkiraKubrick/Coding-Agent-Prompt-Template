# Constraint Model

这份模板把 harness 中的约束拆成两个正交维度：`cognition` 和
`constraint`。

## 1. Cognition

`cognition` 关注 agent 应该如何理解和推进工作，例如：

- 先读哪些文件
- 怎样判断任务是否属于 non-trivial
- 哪些知识应写回 repo
- 什么时候应该升级规则层级

它们通常放在：

- `AGENTS.md`
- `docs/`
- `plans/`

## 2. Constraint

`constraint` 关注 agent 必须满足什么，例如：

- 哪些文件必须存在
- 哪些结构不能被破坏
- 哪些验证必须通过
- 哪些输出需要留下证据

它们通常放在：

- `checks/`
- CI
- 必要时的 release gates

## Guide And Sensor Split

还可以把同一套 harness 看成两层：

- `guide / feedforward`
  预先告诉 agent 应该怎么做
- `sensor / feedback`
  在行动后检查是否真的做对了

对应到仓库结构：

| 作用 | 主要载体 |
| --- | --- |
| Guide | `AGENTS.md`, `docs/`, `plans/PLANS.md` |
| Sensor | `checks/`, CI, `evidence/` |

## Placement Matrix

| 问题 | 放在哪里 |
| --- | --- |
| 这是仓库级入口约定吗？ | `AGENTS.md` |
| 这需要解释背景、边界或 tradeoff 吗？ | `docs/` |
| 这是当前任务的临时上下文吗？ | `plans/active/` |
| 这可以用脚本判定吗？ | `checks/` |
| 这会阻断交付或发布吗？ | CI |
| 这需要证明做过了吗？ | `evidence/` |

## Promotion Rule

推荐使用下面的晋升路径：

1. 第一次出现：记到 plan
2. 第二次出现：提炼进 `docs/`
3. 能机械判断：实现进 `checks/`
4. 高风险且长期稳定：加入 CI

不要把所有知识一开始就写成 gate，也不要把所有问题都永远留在 prose 里。
