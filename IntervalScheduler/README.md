# IntervalScheduler — 区间调度：活动选择

将活动按结束时间排序，贪心选择与前一活动不重叠的区间，以最大化活动数量。区间半开，允许前一场结束时下一场开始；不优化活动价值。

## 运行

仓颉 SDK 1.0.0，仅依赖标准库。在本目录执行：

```sh
cjpm clean
cjpm build
cjpm test
cjpm run
```

运行内置示例，测试覆盖常见操作和边界情况。源码与单元测试位于 src。

## Example behavior

The maximum schedule contains Talk B, Talk C and Talk D (3 talks); adjacent intervals are compatible.
