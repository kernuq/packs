# Kernuq 官方开源卡带库 (`github.com/kernuq/packs`)

[English](README.md) | [简体中文](README.zh-CN.md)

官方开源 `.knq`（**Kernuq Cartridge，科努克智能卡带**）样板库，采用 `Apache-2.0` 协议发布。所有卡带严格遵循 KSP v1.0 正式契约（`cipher: "none"`），可在任意开源版 `kernuq`、商业版 `kernuq-pro` 及兼容衍生实例中即插即运行。

## 内置样板卡带

| 卡带目录 | 卡带 ID | 场景说明 |
| :--- | :--- | :--- |
| `cartridges/oss-issue-guardian` | `com.kernuq.packs.oss-issue-guardian` | GitHub 开源仓库 Issue 复现分诊与补丁审查编队 |
| `cartridges/indie-site-studio` | `com.kernuq.packs.indie-site-studio` | 超级个体独立站选题策划与多语种增长工作室 |
| `cartridges/office-coding-suite` | `com.kernuq.packs.office-coding-suite` | 办公四件套（`.docx`/`.xlsx`/`.pptx`/`.pdf`）生成与 ACP 编码委托团队 |
| `cartridges/enterprise-knowledge-sync` | `com.kernuq.ops.enterprise-knowledge-sync` | 飞书/钉钉/Notion/Dropzone 增量知识同步、文档与工程图纸解析、CalDAV 日程排期及交互卡片通知编队 |
| `cartridges/commerce-and-minigame-studio` | `com.kernuq.packs.commerce-and-minigame-studio` | 统一 `res://offer` 对话式电商选品收银、HTML5 Canvas 小游戏（含 `window.kernuqGame` 云存档榜单）与网文分章解锁样板 |
| `cartridges/customer-success-studio` | `com.kernuq.packs.customer-success-studio` | Customer 360 声明式 SDUI 客户成功剧本切面（`ui://custom/customer-facet-success-playbook`）、`5h/1week` 起步配额策略（`res://quota/starter-5h-1w`）与客户成功 MicroAgent 编队 |

## 构建与纯开源兼容性验收

```bash
./scripts/build-and-verify-packs.sh
```
