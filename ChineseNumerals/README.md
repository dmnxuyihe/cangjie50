# ChineseNumerals

普通中文整数与阿拉伯数字互转，并将以分为单位的金额转换为人民币大写。首版支持 0 至 99,999,999 的整数，金额最大 99,999,999.99 元，拒绝超范围或非规范数字。

## 环境与运行

目标 SDK：仓颉 1.0.0 LTS。仅使用标准库。

```powershell
cjpm clean
cjpm build
cjpm test
cjpm run
```

默认运行预期输出二千零二十六、2026、贰仟零贰拾陆元零伍分。金额使用整数分避免浮点误差。

## 验证状态

Verified on Windows x86_64 with Cangjie SDK and cjpm 1.0.0: clean, build, test and run all passed.
