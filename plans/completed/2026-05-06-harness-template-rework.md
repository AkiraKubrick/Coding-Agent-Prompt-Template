# 任务计划：Harness 模板重构

## 目标

把仓库从 prompt-template 布局改造成项目级 harness 模板，
具备单一受控 instruction entrypoint、repo-backed record system、
计划生命周期，以及最小可执行验证面。

## 范围

- 范围内：
  - 重写 `AGENTS.md`
  - 替换旧的 `CLAUDE.md` 和 `TASKS.md` 模式
  - 增加 `docs/`、`plans/`、`checks/`、`evidence/` 骨架
  - 更新 README，解释新的 harness 模型
- 范围外：
  - 完整 CI 集成
  - 平台专用 adapter generator

## 阶段

- [x] 阶段 1：确认目标设计和迁移方向
- [x] 阶段 2：用 harness 骨架替换旧模板结构
- [x] 阶段 3：验证结构并归档任务记录

## 决策

- 保留 `AGENTS.md` 作为唯一受版本控制的指令入口。
- 把持久记忆放进版本化 repo 文件，而不是镜像 prompt 文件。

## 意外情况

- 仓库里仍然保留了镜像式 `CLAUDE.md` 和静态 `TASKS.md`，
  这让 source of truth 变得模糊。

## 验证

- `bash checks/scripts/validate-harness-layout.sh` -> passed
- 验证记录已写入 `evidence/reports/2026-05-06-layout-validation.md`

## 结果

- 用单入口 harness 布局替换了镜像式 prompt-template 布局。
- 在 `docs/` 下补充了 durable knowledge surface。
- 在 `plans/` 下补充了计划生命周期骨架。
- 在 `checks/` 下补充了最小可执行结构检查。
- 在 `evidence/` 下补充了证据存放约定。

## 状态

当前阶段：已完成
下一步动作：无
