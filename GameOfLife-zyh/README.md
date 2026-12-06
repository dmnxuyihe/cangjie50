# GameOfLife — 康威生命游戏：元胞自动机

在有限矩形网格中同步更新所有细胞，使用八邻域计数与B3/S23规则，边界外始终死亡。演示振荡器、稳定结构和代际更新；不使用随机数，结果可复现。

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

The three-cell blinker oscillates every two generations with population 3.
