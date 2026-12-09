# Kernuq Official Packs (`github.com/kernuq/packs`)

[English](README.md) | [简体中文](README.zh-CN.md)

Official open-source `.knq` (**Kernuq Cartridge**) reference library licensed under `Apache-2.0`. Every cartridge follows formal KSP v1.0 schemas (`cipher: "none"`) and runs out of the box on any open-source `kernuq` or commercial `kernuq-pro` instance.

## Included Cartridges

| Directory | Cartridge ID | Description |
| :--- | :--- | :--- |
| `cartridges/oss-issue-guardian` | `com.kernuq.packs.oss-issue-guardian` | Automated GitHub issue reproduction, triage & patch review Formation |
| `cartridges/indie-site-studio` | `com.kernuq.packs.indie-site-studio` | Solo-founder website editorial planning & multilingual SEO growth studio |
| `cartridges/office-coding-suite` | `com.kernuq.packs.office-coding-suite` | Executive Office suite (`.docx`/`.xlsx`/`.pptx`/`.pdf`) + ACP coding delegation team |
| `cartridges/enterprise-knowledge-sync` | `com.kernuq.ops.enterprise-knowledge-sync` | Incremental Feishu/DingTalk/Notion/Dropzone sync, doc/CAD ingestion, CalDAV scheduling & interactive card notifications |
| `cartridges/commerce-and-minigame-studio` | `com.kernuq.packs.commerce-and-minigame-studio` | Unified `res://offer` conversational store, playable HTML5 Canvas mini-game (`window.kernuqGame`), and per-chapter web novel unlocking |
| `cartridges/customer-success-studio` | `com.kernuq.packs.customer-success-studio` | Customer 360 declarative SDUI playbook facet (`ui://custom/customer-facet-success-playbook`), starter `5h/1week` quota policy (`res://quota/starter-5h-1w`), and Customer Success MicroAgent |

## Build & Pure-OSS Compatibility Gate

```bash
./scripts/build-and-verify-packs.sh
```
