# MagicSquare — 洛书与奇数阶幻方

用暹罗法构造奇数阶正规幻方，填1至n²；每次右上移动，若已占用则从原格向下。验证每行、每列、两条对角线和数字唯一性。支持1到99的奇数阶。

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

The 3 x 3 magic square uses 1 through 9; each row, column and main diagonal sums to 15.
