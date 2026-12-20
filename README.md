# k-collab-ot

K1919 · 操作变换 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

并发协同编辑操作变换 (OT) 插入-插入转换引擎，按站点 ID 确定性打破同位冲突，严格满足 TP1 收敛不变量。

## 架构与安装

根门面 [`collab_ot.k`](collab_ot.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collab_ot;`：

```sh
k add kense-labs/k-collab-ot --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](collab_ot.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：两名成员并发插入位置与站点优先级共 16 组 OT 变换与收敛验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
