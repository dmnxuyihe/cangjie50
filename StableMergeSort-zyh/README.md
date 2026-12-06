# StableMergeSort — 归并排序：稳定性演示

对包含分数和原始编号的记录执行归并排序，相同分数保留原有顺序。展示排序稳定性及分治思想，时间O(n log n)，额外空间O(n)。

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

The records appear in order B, D, A, C; A and C keep their original relative order.
