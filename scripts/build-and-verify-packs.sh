#!/usr/bin/env bash
# ==============================================================================
# Build & Verify All Official Open-Source .knq Cartridges
# Ensures 100% KSP schema compliance and pure-OSS Kernuq import compatibility.
# ==============================================================================
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

KERNUQ_BIN="${KERNUQ_BIN:-}"
TMP_BIN=""
cleanup() {
  if [[ -n "$TMP_BIN" ]]; then
    rm -f "$TMP_BIN"
  fi
}
trap cleanup EXIT

if [[ -z "$KERNUQ_BIN" ]]; then
  TMP_BIN="$(mktemp -t kernuq-oss-pack-verifier)"
  echo "[packs] Building clean OSS kernuq verifier from ../kernuq ..."
  CGO_ENABLED=1 go -C "${ROOT_DIR}/../kernuq" build -tags "sqlite_omit_load_extension" -o "$TMP_BIN" ./cmd/kernuq
  KERNUQ_BIN="$TMP_BIN"
fi

OUT_DIR="${OUT_DIR:-dist}"
mkdir -p "$OUT_DIR"

COUNT=0
for PACK_DIR in "${ROOT_DIR}"/cartridges/*; do
  [[ -d "$PACK_DIR" ]] || continue
  NAME="$(basename "$PACK_DIR")"
  OUT_KNQ="${OUT_DIR}/${NAME}.knq"
  echo "[packs] Packing & verifying ${NAME} -> ${OUT_KNQ}"
  "$KERNUQ_BIN" cartridge pack --dir "$PACK_DIR" --out "$OUT_KNQ" --cipher none
  "$KERNUQ_BIN" cartridge verify "$OUT_KNQ"
  "$KERNUQ_BIN" cartridge import --dry-run "$OUT_KNQ"
  COUNT=$((COUNT + 1))
done

echo "[packs] Successfully built and verified ${COUNT} open-source .knq cartridge(s) in ${OUT_DIR}/"
