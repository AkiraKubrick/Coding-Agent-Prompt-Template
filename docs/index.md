# Harness Index

把这个目录当成项目的 durable knowledge surface，而不是“补充说明”。

## 阅读顺序

1. 先读 `../AGENTS.md`
2. 再读本文件
3. 按任务类型进入对应分区
4. 对于非 trivial 工作，继续读 `../plans/PLANS.md`

## 分区说明

### `architecture/`

放结构性约束：

- 模块边界
- 依赖方向
- 不变量
- 约束分层模型

### `workflows/`

放可复用流程：

- 任务生命周期
- 调试/交付/复盘流程
- harness 自进化与治理

### `references/`

放外部平台或工具相关知识：

- 跨平台迁移
- 宿主差异
- 外部规范

### `decisions/`

放 ADR 和关键决定。只要某个选择会影响后续 agent 的行动，就值得记录。

### `debt/`

放尚未被编码化的 recurring friction，例如：

- 重复出现但暂时无法自动检查的问题
- 过时文档
- 低质量约束
- 需要后续清理的 harness 结构

## Rule Placement Ladder

| 规则类型 | 推荐位置 | 说明 |
| --- | --- | --- |
| 全局导航与操作契约 | `AGENTS.md` | 短、稳定、跨任务 |
| 解释型知识与判断标准 | `docs/` | cognition 主层 |
| 任务期上下文 | `plans/` | 随任务演进 |
| 可执行本地检查 | `checks/` | constraint 主层 |
| 高风险 gate | CI | 团队或发布边界 |
| 证明材料 | `evidence/` | 完成证据，而非规则 |

## When To Write Back

遇到下面情况时，应把知识写回 repo：

- 你刚做了一个会再次发生的判断
- 某个问题已经第二次出现
- 某条约束已经能被脚本验证
- 任务依赖的关键背景只存在于对话里
- 后续 agent 若看不到这条信息，大概率会重犯同样错误

## 推荐先定制的文件

把模板复制到一个新项目后，优先改这些文件：

1. `AGENTS.md`
2. `docs/architecture/constraint-model.md`
3. `docs/workflows/harness-evolution.md`
4. `docs/references/portability.md`
5. `plans/PLANS.md`
6. `checks/scripts/validate-harness-layout.sh`
