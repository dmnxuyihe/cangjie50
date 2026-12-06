# MatrixTransform — 矩阵变换：像素旋转和镜像

用二维坐标映射旋转或镜像矩形像素矩阵。顺时针90度旋转支持非正方形，连续4次恢复原矩阵；操作返回新矩阵，不修改输入。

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

The 2 x 3 matrix [1 2 3; 4 5 6] rotates into [4 1; 5 2; 6 3].
