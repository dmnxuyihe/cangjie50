# RunLengthCodec — 游程编码：无损压缩

将连续相同的Unicode标量编码为字符与次数，解码时验证总长度上限，避免异常大的展开。展示无损压缩和连续重复数据的关系；输出是结构化游程而非压缩文件格式。

## 运行

仓颉 SDK 1.0.0，仅依赖标准库。在本目录执行：

```sh
cjpm clean
cjpm build
cjpm test
cjpm run
``

运行内置示例，测试覆盖正常操作和边界情况。源码与单元测试位于 src。

## Example behavior

The sample produces three runs of lengths 3, 2 and 2. Decoding reconstructs the original string exactly.
