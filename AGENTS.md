# Kernuq Official Packs — Agent Engineering Rules

Respond to the human user in their language (Simplified Chinese when prompted in Chinese; English when prompted in English).

## Repository Rules

1. **100% Pure-OSS Compatibility**: Every cartridge in `github.com/kernuq/packs` must use `cipher: "none"` and pass `kernuq cartridge import --dry-run` on an unmodified open-source `kernuq` binary (see [`../kernuq/kernuq-cartridge-author`](../kernuq/.agents/skills/kernuq-cartridge-author/SKILL.md)).
2. **Zero Proprietary or Secret Leakage**: Never include customer-specific prompts, commercial encrypted bundles, or real credentials (see [`../kernuq/kernuq-repo-boundary`](../kernuq/.agents/skills/kernuq-repo-boundary/SKILL.md)).
3. **Bilingual Parity**: Keep `README.md` (English) and `README.zh-CN.md` (Simplified Chinese) synchronized in the same commit.

## Before Delivering Changes

Run `./scripts/build-and-verify-packs.sh` to verify all cartridges pack, verify, and dry-run import cleanly.
