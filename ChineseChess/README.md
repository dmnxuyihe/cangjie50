# ChineseChess

象棋残局有限深度求解，包含各棋子走法、将帅照面、自陷将军检查和强制胜局搜索。不处理重复局面裁定。棋子 1将帅、2车、3马、4炮、5士、6象、7兵卒；正数红方，负数黑方。

## 编译与运行

在仓颉 SDK 1.0.0 环境执行：

```sh
cjpm build
cjpm test
cjpm run
```

Verified on Windows x86_64 with Cangjie SDK and cjpm 1.0.0: clean, build, test and run all passed.
