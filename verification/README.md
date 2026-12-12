# 有限域契约验证

- 实现提交 `b1f6e015eb325857218436b1f2e53491df486468`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为HTTP(S) 地址的分解、重组、相对引用及点路径处理，保留查询串和片段。未实现 IDNA。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 23 个，为假的有 9 个。
- 输入边界为端口 0..15 与 65528..65543 验证合法范围及往返。
- 契约文件 SHA-256 为 `806a37f3f1a5d97131ba866761979a8aad7ca008c2db642c31f90d6b38569037`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if n == 0 || n > 65535 { return empty, false; }` 改为 `        if n == 0 || n >= 65535 { return empty, false; }` 后，第 23 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
