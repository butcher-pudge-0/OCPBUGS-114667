#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: $0 <hypershift-checkout>" >&2
  exit 1
fi

ROOT="$(cd "$1" && pwd)"
PATCH="$(cd "$(dirname "$0")/.." && pwd)/patches/remove-redhat-marketplace-catalog-e2e.patch"

if [[ ! -d "$ROOT/.git" ]]; then
  echo "error: $ROOT is not a git checkout" >&2
  exit 1
fi

git -C "$ROOT" apply --check "$PATCH"
git -C "$ROOT" apply "$PATCH"
echo "Applied $PATCH to $ROOT"
