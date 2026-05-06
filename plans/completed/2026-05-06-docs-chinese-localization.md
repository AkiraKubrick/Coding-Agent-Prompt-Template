# 任务计划：文档中文化改写

## 目标

把仓库中的说明性 Markdown 文档尽量改写为中文叙述，
同时保留必要的英文术语、路径、命令和文件名。

## 范围

- 范围内：
  - 改写 `AGENTS.md`、`README.md`
  - 改写 `docs/`、`plans/`、`checks/`、`evidence/` 下的 Markdown 文档
  - 保留必要的英文 technical term、代码块、命令和路径
- 范围外：
  - shell 脚本本身
  - 非 Markdown 文件

## 阶段

- [x] 阶段 1：盘点需要改写的文档
- [x] 阶段 2：统一改写说明性内容为中文
- [x] 阶段 3：检索残留英文并完成归档

## 决策

- 保留 harness、canonical、plan、check、CI 等高频 technical term。

## 意外情况

- 上一轮重构留下了多份英文标题和模板字段，需要这轮一起统一。

## 验证

- `rg` 扫描了主要英文标题、模板字段和整句英文说明
- `bash checks/scripts/validate-harness-layout.sh` -> passed

## 结果

- `AGENTS.md`、`README.md` 和 `docs/` 下主要说明性内容已改为中文
- `plans/`、`checks/`、`evidence/` 下的模板说明和报告说明已改为中文
- 保留了必要的英文 technical term、产品名、命令、路径和文件名

## 状态

当前阶段：已完成
下一步动作：无
