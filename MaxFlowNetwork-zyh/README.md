# MaxFlowNetwork — Edmonds–Karp：最大流

BFS寻找残量网络增广路，支持有向边、平行边累加和反向残量。每次调用独立求解；容量为非负整数，演示小型管网运输上限。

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

The sample network has maximum flow 5; running the solver again gives the same result.
