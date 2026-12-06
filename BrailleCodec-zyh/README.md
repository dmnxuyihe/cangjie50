# BrailleCodec — 六点盲文：字母与点阵编码

采用英语非缩写盲文的小写26字母及空格映射，把文本转换成Unicode六点盲文并还原。示例不包含缩写、数字标记、大写标记、标点或中文盲文，因此遇到不支持的字符会报错。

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

The sample hello world round-trips using Unicode six-dot Braille; unsupported characters are rejected.
