# 维护活跃度统计接口草案

建议导入名为 `ecosystem_health`。以下为讨论用伪签名，未承诺 K ABI。

```text
count_activity(input, options) -> Result
health_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 仓库清单和版本状态，首个夹具使用「为维护活跃度统计构造最小有效仓库清单和版本状态，调用 count_activity。对照组覆盖两个测试仓库及重复登记请求」 |
| 成功 | 返回管理报告与变更计划，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。命名冲突时不得覆盖已有项目 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
