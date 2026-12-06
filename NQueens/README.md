# NQueens — N皇后：回溯与对角线约束

逐行放置皇后，用列及两条对角线布尔数组进行O(1)冲突判断。计算全部解的数量，并保存第一个解展示棋盘。支持1到12阶，不对对称解去重。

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

The 8-queens puzzle has 92 solutions, including symmetric solutions; one board is displayed.
