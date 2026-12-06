# GregorianCalendar — 公历月历：闰年与星期计算

从公元1年1月1日为星期一的延伸公历出发，计算月份天数、星期和月历。采用格里高利历闰年规则，支持1到9999年；历史日期按延伸公历处理，不模拟各国实际改历日期。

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

December 2026 begins on Tuesday; December 6 is Sunday. The sample prints a Monday-first month grid.
