# 有限域契约验证

- 实现提交 `6cf0e5adfde71f6db6ab28e6323981db977f0a52`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为MCP 服务端 JSON-RPC 方法分发状态机（initialize / tools/list / tools/call / ping），未初始化前禁止工具调用。
- [独立判据及枚举](model.k) 生成 10 个观察值，期望为真的有 6 个，为假的有 4 个。
- 输入边界为会话初始化状态与 5 种方法名组合共 20 组状态，验证标准 JSON-RPC 错误码返回。
- 契约文件 SHA-256 为 `3ae01158b6de3f19b914da646995cd9c751d339f65f5fd190429b3d5773b0a59`。

## 结果

```text
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
states: 21 generated, 11 distinct, 0 left on queue, depth 2
actions (times enabled): Done=10 Evaluate=10
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !srv.initialized && method != "initialize" && method != "ping" {` 改为 `    if !srv.initialized && method != "initialize" {` 后，第 1 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
