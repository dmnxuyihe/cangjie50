# SlidingWindowStats — 单调队列：滑动窗口峰值

用下标队列保持窗口内候选值递减，每个下标最多入队出队一次，实现O(n)的滑动最大值。窗口必须大于0且不超过序列长度。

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

The width-3 peak sequence is 8, 8, 8, 9, 9.
