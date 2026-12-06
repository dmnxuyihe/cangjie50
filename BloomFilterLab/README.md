# BloomFilterLab — 布隆过滤器：概率型集合查询

用两个确定性散列组合出多个位位置，演示没有假阴性但可能有假阳性。使用Bool数组突出算法而不是位压缩；不支持删除，不用于密码学。

## 运行

仓颉 SDK 1.0.0，仅依赖标准库。在本目录执行：

```sh
cjpm clean
cjpm build
cjpm test
cjpm run
```

运行内置确定性示例，测试覆盖常见操作和边界情况。源码与单元测试位于 src。

## Example behavior

Inserted keys cangjie, compiler and the Chinese word for Cangjie must be reported as possibly present. Other keys can yield false positives.
