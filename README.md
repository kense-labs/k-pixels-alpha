# k-pixels-alpha

K1425 · 透明度合成 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K Porter-Duff Src-Over 透明度合成算子，支持直通与预乘 Alpha 模式，校验预乘色值不超 Alpha 不变量。

## 架构与安装

根门面 [`pixels_alpha.k`](pixels_alpha.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import pixels_alpha;`：

```sh
k add kense-labs/k-pixels-alpha --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](pixels_alpha.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：源/目标色值与 Alpha 边界、预乘模式合法性共 32 组合成验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
