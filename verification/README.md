# 有限域契约验证

- 实现提交 `384816a2a2dbf220ca4f4ed9e7e71b5902e22964`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为指令地址符号化表，按半开区间 [base, base+size) 注册不重叠符号段，查询返回命中符号编号与函数内字节偏移。
- [独立判据及枚举](model.k) 生成 28 个观察值，期望为真的有 14 个，为假的有 14 个。
- 输入边界为注册 [100,110) 与 [120,124) 两段符号后，枚举 pc=98..126，核对半开边界与函数内偏移精确性。
- 契约文件 SHA-256 为 `90ade78a322ab1aafe1517d9de684fc8753fb7b05410396d254afc1bbdc3c6c1`。

## 结果

```text
states: 55 generated, 28 distinct, 0 left on queue, depth 2
actions (times enabled): Done=27 Evaluate=27
VERDICT: PASS
states: 57 generated, 29 distinct, 0 left on queue, depth 2
actions (times enabled): Done=28 Evaluate=28
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if pc >= base && pc < base + sz` 改为 `if pc >= base && pc <= base + sz` 后，第 12 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
