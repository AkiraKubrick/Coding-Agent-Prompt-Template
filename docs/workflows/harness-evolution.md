# Harness Evolution Workflow

Harness 不是静态模板，而是一套会随着项目反复运行而进化的工作系统。

## Core Loop

使用下面的闭环：

`observe -> classify -> encode -> verify -> archive -> prune`

## Step 1: Observe

关注以下信号：

- 同类 review comment 反复出现
- 同类 build failure 或 drift 反复出现
- agent 经常问同一个背景问题
- 完成时总是缺少验证或证据
- 某个规则写了很多，但从未真正影响行为

## Step 2: Classify

把问题分到以下类型之一：

- `cognition gap`
  agent 不知道该怎么看这个项目
- `constraint gap`
  项目缺少明确的边界或 gate
- `observability gap`
  做没做对无法判断
- `plan gap`
  上下文只在对话里，没有落地到 repo

## Step 3: Encode

按信号强度写回不同层：

- 单次发现 -> 当前 task plan
- 重复认知问题 -> `docs/workflows/` 或 `docs/architecture/`
- 可执行问题 -> `checks/`
- 需要追踪但暂时难以自动化 -> `docs/debt/`

## Step 4: Verify

新规则不能只写进去，还要证明它真的被 harness 使用：

- 文档规则至少应被 `AGENTS.md` 或 `docs/index.md` 指向
- 脚本规则至少应能在本地运行
- 重要 gate 应该附带最小示例或说明

## Step 5: Archive

任务结束后：

- 把 plan 从 `plans/active/` 移到 `plans/completed/`
- 把关键证据写入 `evidence/`
- 把真正持久的知识提炼到 `docs/`

## Step 6: Prune

定期清理低价值约束：

- 只增加摩擦、不增加正确性的 prose
- 已经过时的 host/platform 说明
- 从未被引用的模板说明
- 模型能力已经内化、无需继续 scaffold 的细节

## Promotion And Demotion Policy

推荐的策略如下：

- 第 1 次出现 -> 记录
- 第 2 次出现 -> 文档化
- 第 3 次出现且可机械化 -> 脚本化
- 长期高风险 -> gate 化
- 连续多个周期不再提供价值 -> 降级或删除

这份模板的目标不是累积更多规则，而是让规则越来越短、越来越硬、越来越有信号。
