# Kernuq 官方开源卡带库 (`github.com/kernuq/packs`)

[English](README.md) | [简体中文](README.zh-CN.md)

官方开源 `.knq`（**Kernuq Cartridge，科努克智能卡带**）样板库，采用 `Apache-2.0` 协议发布。所有卡带严格遵循 KSP v1.0 正式契约（`cipher: "none"`），可在任意开源版 `kernuq`、商业版 `kernuq-pro` 及兼容衍生实例中即插即运行。

## 内置样板卡带

| 卡带目录 | 卡带 ID | 场景说明 |
| :--- | :--- | :--- |
| `cartridges/oss-issue-guardian` | `com.kernuq.packs.oss-issue-guardian` | GitHub 开源仓库 Issue 复现分诊与补丁审查编队 |
| `cartridges/indie-site-studio` | `com.kernuq.packs.indie-site-studio` | 超级个体独立站选题策划与多语种增长工作室 |
| `cartridges/office-coding-suite` | `com.kernuq.packs.office-coding-suite` | 办公四件套（`.docx`/`.xlsx`/`.pptx`/`.pdf`）生成与 ACP 编码委托团队 |

## 构建与纯开源兼容性验收

```bash
./scripts/build-and-verify-packs.sh
```
