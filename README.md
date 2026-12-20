# k-industry-quality

K1849 · 测量质量标识 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

工业测量质量标识判定引擎，依据传感器在线状态、工程量程上下限 [lo, hi] 与缺测哨兵值判定 GOOD/OUT_OF_RANGE/BAD 质量码。

## 架构与安装

根门面 [`industry_quality.k`](industry_quality.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import industry_quality;`：

```sh
k add kense-labs/k-industry-quality --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](industry_quality.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：正常量程内、超上限/下限、传感器故障与倒置量程共 24 组质量标记验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
