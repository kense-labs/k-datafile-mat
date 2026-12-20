# k-datafile-mat

K1927 · 数值工作区文件 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

MATLAB Level-5 (.mat) 数值工作区文件头解析，校验 "MATLAB" 标识、版本 0x0100、MI/IM 字节序与矩阵维度。

## 架构与安装

根门面 [`datafile_mat.k`](datafile_mat.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import datafile_mat;`：

```sh
k add kense-labs/k-datafile-mat --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](datafile_mat.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：前缀、字节序标识、版本号与维度共 16 组 MAT 文件加载验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
