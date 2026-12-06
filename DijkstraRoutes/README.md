# DijkstraRoutes — Dijkstra：最短交通路线

邻接矩阵实现非负权有向图最短路径，返回距离和前驱；-1表示无边或不可达，0权边合法。O(V²)，适用于小图。

## 运行

仓颉 SDK 1.0.0，仅依赖标准库。在本目录执行：

```sh
cjpm clean
cjpm build
cjpm test
cjpm run
```

运行内置示例，测试覆盖常见操作和边界情况。源码与单元测试位于 src。

## Example behavior

The route 0 -> 2 -> 1 -> 3 has total distance 6. Vertex 4 is unreachable.
