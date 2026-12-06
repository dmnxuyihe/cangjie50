# PrefixTrie — 字典树：自动补全

用26路节点索引实现小写英文词典，支持插入、精确查询、前缀计数与字典序补全。节点池容量固定，可通过构造参数控制。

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

The prefix ca yields car, cart and cat in that order. Duplicate insertion does not create another entry.
