# WaterJugSolver — 水壶谜题：状态图广度优先搜索

两个容量1到100的无刻度水壶，可装满、倒空和相互倒水。以(a,b)表示状态，用BFS求让任一水壶恰好达到目标量的最少操作序列，无解时返回空数组。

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

For capacities 3 and 5 and target 4, BFS finds a solution in six operations, plus the initial state.
