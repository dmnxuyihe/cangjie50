# HanoiAnimator — 汉诺塔：递归移动序列

以递归求解最少移动次数，并用独立的棋盘状态验证每一步只移动顶部圆盘且大盘不压小盘。支持0到15个圆盘，默认演示3层。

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

Three disks require seven moves. The independent state validator accepts the generated sequence.
