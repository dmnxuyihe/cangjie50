# KnapsackPlanner — 0/1背包：资源选择

二维动态规划求容量约束下的最高价值，并回溯选择的物品编号。每件最多一次，正整数重量、非负价值；容量和件数受限以控制内存。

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

Capacity 5 selects items 0 and 1, with total weight 5 and value 16.
