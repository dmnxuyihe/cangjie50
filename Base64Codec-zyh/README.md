# Base64Codec — Base64：二进制与文本转换

实现标准Base64（RFC 4648）的24位分组和6位字母映射，严格验证末尾填充及未使用的低位。输入输出为字节数组，演示UTF-8文本转换；不是加密。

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

RFC 4648 vectors include f -> Zg== and foobar -> Zm9vYmFy. Noncanonical padding is rejected.
