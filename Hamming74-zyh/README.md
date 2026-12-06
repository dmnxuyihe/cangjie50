# Hamming74 — 汉明码：单比特纠错

Hamming(7,4)将4位数据映射到7位码字，偶校验综合征定位并修复单比特错误。整数最低位对应位置1。不能保证识别双比特错误，非加密算法。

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

Flipping position 5 of the codeword for data 11 yields syndrome 5 and recovers data 11. Tests exhaust all 16 data values and every single-bit position.
