# LogAnalyzer

分析 UTF-8 文本日志。约定每行以 INFO、WARN、ERROR 或 DEBUG 加空格开头，其他非空行标为 UNKNOWN。统计等级并按原顺序列出错误。

## 环境与运行

目标 SDK：仓颉 1.0.0 LTS。仅使用标准库。

```powershell
cjpm clean
cjpm build
cjpm test
cjpm run
```

默认示例应得到 INFO=2、WARN=1、ERROR=1、DEBUG=1、UNKNOWN=0，并列出 ERROR connection failed。

## 验证状态

Verified on Windows x86_64 with Cangjie SDK and cjpm 1.0.0: clean, build, test and run all passed.
