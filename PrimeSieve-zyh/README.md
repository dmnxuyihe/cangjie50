# PrimeSieve — 埃拉托斯特尼筛：素数分布

从p²开始标记合数，避免重复处理小倍数，输出不超过N的所有素数及按十进制区间的计数。N限制为0到100万，算法复杂度O(N log log N)。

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

There are 25 primes at most 100 and 168 primes at most 1000.
