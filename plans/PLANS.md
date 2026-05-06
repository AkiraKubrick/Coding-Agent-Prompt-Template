# Execution Plan Protocol

对 non-trivial 任务，不再使用单一 `TASKS.md`。改用位于 `plans/active/` 的
任务计划文件，作为 session 间共享的 task memory。

## 什么时候必须建 plan

出现以下任一条件时，必须创建或更新 plan：

- 任务有多个阶段
- 任务会跨越多个会话
- 任务需要做权衡或记录决策
- 任务需要留下验证证据
- 任务过程中会新增 durable knowledge

## 文件命名

推荐格式：

`YYYY-MM-DD-<task-slug>.md`

例如：

`2026-05-06-harness-template-rework.md`

## 必备字段

每个计划文件至少包含以下部分：

```md
# Task Plan: <title>

## Goal

## Scope

## Phases
- [ ] Phase 1
- [ ] Phase 2
- [ ] Phase 3

## Decisions

## Surprises

## Validation

## Outcomes

## Status
```

## 更新规则

- 开工前写 `Goal`、`Scope` 和 `Phases`
- 每完成一个阶段就更新复选框和 `Status`
- 出现新判断时写入 `Decisions`
- 出现异常、失败尝试或上下文变化时写入 `Surprises`
- 跑完检查后把结果写入 `Validation`
- 结束时总结到 `Outcomes`

## 生命周期

- 进行中的计划放在 `plans/active/`
- 完成后的计划移动到 `plans/completed/`
- 可复用的格式放在 `plans/templates/`

## 与 `docs/` 的分工

- `plans/` 记录任务期上下文
- `docs/` 沉淀跨任务知识

如果某个结论会在未来继续使用，就不应只留在 `plans/` 里。
