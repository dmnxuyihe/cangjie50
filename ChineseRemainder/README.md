# ChineseRemainder — 孙子算经：同余方程组

从物不知数问题出发，逐个合并同余约束，使用扩展欧几里得系数处理非互质模数。无解时明确拒绝；返回最小非负解和解的周期。单个模数不超过10^6，合并周期不超过10^12。

## 运行

仓颉 SDK 1.0.0，仅依赖标准库。在本目录执行：

```sh
cjpm clean
cjpm build
cjpm test
cjpm run
```

运行内置示例，测试覆盖正常操作和边界情况。源码与单元测试位于 src。

## Example behavior

x = 23 + 105k for residues 2, 3, 2 modulo 3, 5, 7. Inconsistent congruences are rejected.
