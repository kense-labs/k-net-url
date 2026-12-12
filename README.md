# k-net-url

K 语言的统一地址解析库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

HTTP(S) 地址的分解、重组、相对引用及点路径处理，保留查询串和片段。未实现 IDNA。

## 使用

```k
import net_url from "kense-labs/k-net-url@main";
```

[实际接口](net_url.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为端口 0..15 与 65528..65543 验证合法范围及往返。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
