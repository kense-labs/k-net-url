# k-net-url

K0401 · 统一地址解析 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

HTTP(S) 地址的分解、重组、相对引用及点路径处理，保留查询串和片段。未实现 IDNA。

## 架构与安装

公开接口与实现位于 [`net_url.k`](net_url.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import net_url;`：

```sh
k add kense-labs/k-net-url --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](net_url.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：端口 0..15 与 65528..65543 验证合法范围及往返。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
