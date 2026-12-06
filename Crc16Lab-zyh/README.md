# Crc16Lab — CRC-16：传输差错检测

以CRC-16/CCITT-FALSE参数（多项式0x1021、初值0xffff、不反射、无最终异或）演示逐位模2除法。用于检错而非防篡改，标准向量123456789应得0x29b1。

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

The CRC for 123456789 is hexadecimal 29B1 (decimal 10673). A valid frame becomes invalid after a one-bit flip.
