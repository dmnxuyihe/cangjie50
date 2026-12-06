# KmpSearch — KMP：Unicode字符串模式匹配

构造最长相等真前后缀表，在线性时间查找所有匹配（含重叠）。位置按Unicode标量值而不是UTF-8字节计数；空模式匹配每个边界。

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

The five-code-point example contains matches starting at code-point offsets 0 and 2. Overlapping matches are retained.
