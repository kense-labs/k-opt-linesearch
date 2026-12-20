# k-opt-linesearch

K1679 · 步长选择 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

回溯 Armijo 充分下降条件步长搜索器，校验下降方向 g*p < 0 并保证接受步长满足 f(x+a*p) <= f(x)+c1*a*g*p。

## 架构与安装

根门面 [`opt_linesearch.k`](opt_linesearch.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import opt_linesearch;`：

```sh
k add kense-labs/k-opt-linesearch --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](opt_linesearch.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：初始步长、下降方向符号与回溯次数限制共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
