# Evidence

这个目录用于保存完成证明，而不是再次重复规则。

## 用途

- `baselines/`
  保存基线输出、golden files、结构快照等
- `reports/`
  保存验证摘要、检查结果、人工 review 结论等
- `incidents/`
  保存失败案例、复盘材料、异常证据等

## 原则

- 只保存对后续 agent 或 reviewer 有价值的证据
- 不要把所有临时输出都塞进来
- 重要结论应在 plan 或 docs 中引用这些证据，而不是让证据孤立存在
