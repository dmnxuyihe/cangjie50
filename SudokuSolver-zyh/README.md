# SudokuSolver — 数独：约束传播与回溯

求解9×9数独，0表示空格，使用行、列和3×3宫约束筛选候选，优先搜索候选最少的空格。拒绝矛盾的初始盘面，无解时返回空数组；找到第一个解，不检查唯一性。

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

The example starts with 5, 3 and a blank; the first solved row is 5 3 4 6 7 8 9 1 2. The original clues are preserved.
