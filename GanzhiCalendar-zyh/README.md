# GanzhiCalendar — 干支纪年：六十甲子

使用天干十项与地支十二项的周期组合，按公历年份计算对应干支和生肖标签，演示模运算与最小公倍数。仅作公历年份标签，不计算农历新年或立春边界。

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

1984 and 2044 have the same Jia-Zi label. 2024 is Jia-Chen (Dragon) and 2026 is Bing-Wu (Horse).
