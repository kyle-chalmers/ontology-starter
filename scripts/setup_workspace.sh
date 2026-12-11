#!/usr/bin/env bash
# Build a fresh analysis folder holding only the sample database.
# Usage: scripts/setup_workspace.sh <folder>
set -euo pipefail
dest="${1:?usage: setup_workspace.sh <folder>}"
here="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$dest"
rm -f "$dest/shop.duckdb" "$dest/ontology.md"
duckdb "$dest/shop.duckdb" < "$here/data/build.sql"
echo "Built $dest/shop.duckdb"
