# k-source-dap

K0907 · 调试适配协议 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

调试适配协议（DAP）状态机，管理 paused/running/terminated 状态切换与单步/继续/断电控制，禁止在运行态直接单步执行。

## 架构与安装

根门面 [`source_dap.k`](source_dap.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import source_dap;`：

```sh
k add kense-labs/k-source-dap --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](source_dap.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 种调试状态 × 4 类控制命令共 24 组 DAP 状态迁移验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
