# Checks

这个目录承载 harness 的 executable constraints。

## 设计原则

- 先写最小但可靠的检查，不追求一开始就覆盖全部规则
- 只把能稳定机械判定的内容放进脚本
- 把高价值的失败提示写清楚，避免“只是红了但不知道为什么”

## 当前职责

这份模板当前只提供一个基础结构检查：

- `scripts/validate-harness-layout.sh`

它验证：

- 关键目录和文件是否存在
- `AGENTS.md` 是否仍然指向 `docs/index.md`
- `AGENTS.md` 是否仍然指向 `plans/PLANS.md`

## 后续扩展方向

当某些规则在多个项目里反复出现时，可以继续加入：

- 文档完整性检查
- 命名规范检查
- ADR 或 plan 新鲜度检查
- evidence 缺失检查
