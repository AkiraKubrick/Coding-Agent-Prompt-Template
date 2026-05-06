# ADR-0001: Use `AGENTS.md` As The Only Tracked Instruction Entrypoint

## Status

Accepted

## Context

旧模板同时维护 `AGENTS.md`、`CLAUDE.md` 和 `TASKS.md`。这种结构在 prompt
模板时代可以工作，但在 harness-first 的工作流里会引入两个问题：

1. instruction source 不唯一，容易发生 drift
2. 任务状态和 durable knowledge 没有稳定落点

## Decision

- 保留 `AGENTS.md` 作为唯一 tracked instruction entrypoint
- 用 `docs/` 承载 durable knowledge
- 用 `plans/` 承载任务状态和历史
- 用 `checks/` 承载 executable constraints
- 平台专用入口只允许做 thin adapter，不作为第二真相源

## Consequences

正面影响：

- repo 结构更接近真正的 harness，而不是 prompt 镜像集合
- 多平台迁移不会依赖复制粘贴整份规则
- 规则可以沿着 prose -> checks -> gates 演进

代价：

- 某些平台需要额外创建本地 shim
- 使用者需要接受“计划文件是一级工件”的工作方式

## Follow-Up

- 如果后续发现某个平台的 adapter 模式很稳定，可以增加自动生成脚本
- 但脚本生成物仍不应取代 `AGENTS.md` 的 canonical 地位
