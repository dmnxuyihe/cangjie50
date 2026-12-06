# PageReplacement

对相同页面访问序列比较 FIFO、LRU 与 OPT 页面置换。每种策略独立模拟，返回缺页次数；空序列缺页为零，页框数必须为正。

## 环境与运行

目标 SDK：仓颉 1.0.0 LTS。仅使用标准库。

```powershell
cjpm clean
cjpm build
cjpm test
cjpm run
```

默认运行预期 FIFO=6/8、LRU=7/8、OPT=5/8。测试包含 Belady 异常。

## 验证状态

Verified on Windows x86_64 with Cangjie SDK and cjpm 1.0.0: clean, build, test and run all passed.
