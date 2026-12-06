# MinimumSpanningForest — Kruskal：最小生成森林

按权重排序并用并查集拒绝闭环，输出最小生成森林的边集与总权重。支持不连通图和负权，顶点编号从0开始。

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

The four-vertex example selects weights 1, 2 and 3 for a total cost of 6.
