# k-locale-timezone

K1314 · 时区名称本地化 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

时区偏移名称本地化格式化器，校验 UTC 偏移范围 [-720, +840] 分钟并计算标准/夏令时实际小时与分钟分量。

## 架构与安装

根门面 [`locale_timezone.k`](locale_timezone.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import locale_timezone;`：

```sh
k add kense-labs/k-locale-timezone --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](locale_timezone.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：UTC 基准偏移、夏令时开关与越界值共 48 组时区显示验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
