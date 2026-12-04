#!/bin/sh
# Inventory of cloud cost and IaC artifacts under one folder. Reads file names only, never file contents.
# Usage: sh detect.sh <dir>   Prints "kind<TAB>relative path", sorted. Exit 0 ok, 2 bad input.
set -eu
dir=${1:-}
[ -n "$dir" ] && [ -d "$dir" ] || { echo "usage: detect.sh <dir>" >&2; exit 2; }
dir=${dir%/}
find "$dir" -type f | sort | while IFS= read -r f; do
  rel=${f#"$dir"/}
  base=$(basename "$f")
  case "$base" in
    *.tf) kind=terraform ;;
    *.bicep) kind=bicep ;;
    Chart.yaml) kind=helm-chart ;;
    values*.yaml) kind=helm-values ;;
    *runbook*.md) kind=runbook ;;
    *cost*.csv) kind=cost-export ;;
    *) continue ;;
  esac
  printf '%s\t%s\n' "$kind" "$rel"
done
