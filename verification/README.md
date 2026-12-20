# 有限域契约验证

- 实现提交 `0992adbb12d21c6518bc94a96efe81bd22bc3a3c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为开源库维护活跃度统计与健康评分器，综合近期提交数、距离上次发版天数与未决严重缺陷数判定健康/告警/沉寂。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 6 个，为假的有 10 个。
- 输入边界为提交数、沉寂天数与严重缺陷数共 16 组维护活跃度验证。
- 契约文件 SHA-256 为 `fa61dd048bf8734c67ec7e0bad3c7ad7369bb38795f3d498ef3f969c4530b304`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if days_since_release <= 90 && commits_90d >= 3 && crit_issues == 0 { status = 2; }` 改为 `    if days_since_release <= 90 && commits_90d >= 3 { status = 2; }` 后，第 10 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
