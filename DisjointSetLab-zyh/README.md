# DisjointSetLab — 并查集：动态连通性

以路径压缩和按规模合并维护集合。模拟网络节点逐步连接，不需要重新遍历整张图。节点编号从0开始；重复合并不改变组件数。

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

After joining 0-1, 2-3 and 1-2, nodes 0 and 3 are connected, their component has size 4, and 3 components remain.
