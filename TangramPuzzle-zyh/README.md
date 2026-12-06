# TangramPuzzle

将4×4正方形细分成64个小三角形。生成七巧板各凸多边形的旋转、镜像、平移候选，再通过精确覆盖回溯搜索无重叠拼法。当前目标为正方形。

## 编译与运行

在仓颉 SDK 1.0.0 环境执行：

```sh
cjpm build
cjpm test
cjpm run
```

Verified on Windows x86_64 with Cangjie SDK and cjpm 1.0.0: clean, build, test and run all passed.
