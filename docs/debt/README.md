# Harness Debt

这个目录用于记录“已经被观察到，但还没适合写成 check 或 CI gate”的问题。

典型条目包括：

- 重复出现的文档漂移
- 约束写得太多但信号太弱
- 跨平台迁移流程仍然手工
- checks 缺失、脆弱或误报

建议每条 debt 至少写清楚：

- 症状
- 影响
- 当前 workaround
- 未来要不要提升为 `docs/` / `checks/` / CI
