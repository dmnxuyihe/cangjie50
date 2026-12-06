# PolynomialLab — 多项式：秦九韶算法

以低次到高次的整数系数表示多项式，用Horner形式减少乘法次数，并生成形式导数。为保证Int64安全，限制次数≤10、求值系数绝对值≤10^7、求值点绝对值≤10；形式导数的输入系数绝对值≤10^6。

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

For p(x) = 4x^3 + 3x^2 + 2x - 1, p(2) = 47 and derivative p'(2) = 62.
