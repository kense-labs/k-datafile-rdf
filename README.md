# k-datafile-rdf

K1933 · 资源描述图 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

RDF 资源描述三元组图有界广度优先遍历器，按谓词过滤并防止图环死循环，统计从起始主体可达的资源数。

## 架构与安装

根门面 [`datafile_rdf.k`](datafile_rdf.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import datafile_rdf;`：

```sh
k add kense-labs/k-datafile-rdf --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](datafile_rdf.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：起始节点、谓词过滤与有环三元组图共 16 组 RDF 图遍历验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
