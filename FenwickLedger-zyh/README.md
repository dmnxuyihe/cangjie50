# FenwickLedger — 树状数组：动态区间统计

以低位贡献维护前缀和，支持单点增量及半开区间[left,right)求和，单次操作O(log n)。用日消费变化演示；数值应保持在Int64范围内。

## 运行

仓颉 SDK 1.0.0，仅依赖标准库。在本目录执行：

```sh
cjpm clean
cjpm build
cjpm test
cjpm run
```

运行内置确定性示例，测试覆盖常见操作和边界情况。源码与单元测试位于 src。

## Example behavior

The seven-day total is 121. After a refund of 10 on day 4, days 3 through 5 total 48.
