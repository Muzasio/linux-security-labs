#!/usr/bin/env bash
# Build the PDF of every lab sheet. Needs pdflatex.
# Usage: bash build.sh
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf -- "$tmp"' EXIT
export TEXINPUTS="$root/style:"
for f in "$root"/labs/*/lab-sheet.tex; do
  [ -e "$f" ] || continue
  for _ in 1 2 3; do
    pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$tmp" "$f" >"$tmp/out.txt" ||
      { tail -n 25 "$tmp/out.txt"; exit 1; }
  done
  cp -- "$tmp/lab-sheet.pdf" "${f%.tex}.pdf"
  echo "Built ${f%.tex}.pdf"
done
