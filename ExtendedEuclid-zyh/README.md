# ExtendedEuclid — 扩展欧几里得：贝祖等式

用迭代商和余数同步维护系数，求gcd(a,b)=ax+by；再用系数求模逆。输入绝对值不超过10^9，模数大于1；不存在模逆时明确报错。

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

The gcd of 240 and 46 is 2; the modular inverse of 7 modulo 26 is 15.
