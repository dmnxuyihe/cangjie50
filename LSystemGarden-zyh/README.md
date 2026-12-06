# LSystemGarden — L系统：分形曲线生成

从F出发反复应用F→F+F−F−F+F规则（90度折线分形示例），用海龟方向和整数坐标解释F、+、-。将轨迹输出为ASCII图案，限制迭代次数0到3以控制图幅。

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

At depth 3 the expansion contains 125 forward commands, producing 126 path vertices.
