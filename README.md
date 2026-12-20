# k-transfer-ipfs

K0510 · 内容网关客户端 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

IPFS 内容寻址网关校验：识别 CIDv0 (Qm...) 与 CIDv1 (bafy...) 格式并验证拉取数据块完整性摘要。

## 架构与安装

根门面 [`transfer_ipfs.k`](transfer_ipfs.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import transfer_ipfs;`：

```sh
k add kense-labs/k-transfer-ipfs --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](transfer_ipfs.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：CIDv0/CIDv1/非法 CID、数据块摘要一致与篡改、最大块尺寸边界组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
