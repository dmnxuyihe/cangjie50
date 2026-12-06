# RationalCalculator — 分数运算：精确有理数

使用欧几里得算法约分，维护正分母、零的唯一表示，支持加减乘除。约分后的分子绝对值与分母限制为10^9，拒绝超范围结果及零除数，以避免Int64溢出。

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

1/3 + 1/6 = 1/2 and 1/3 divided by 1/6 = 2/1, with exact arithmetic.
