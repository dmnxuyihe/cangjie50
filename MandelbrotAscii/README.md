# MandelbrotAscii — 曼德布罗集：复数迭代艺术

用实部和虚部分别计算z(n+1)=z(n)^2+c，按逃逸迭代次数映射ASCII字符。有限次数内未逃逸不等于证明属于集合。渲染区域为实轴[-2.1,0.8]、虚轴[-1.2,1.2]。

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

A 76 x 30 ASCII image illustrates escape-time coloring. The origin does not escape within the given iteration limit.
