#!/usr/bin/env bash
# Build the PDF of the literature review from its Markdown source.
# Requires pandoc >= 3 and LuaLaTeX (TeX Live) with the TeX Gyre and DejaVu fonts.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(dirname "$here")"
src="$root/reports/Formalizing ambitious interpretability.md"
out="$root/reports/Formalizing ambitious interpretability.pdf"
pandoc "$src" -o "$out" \
  --pdf-engine=lualatex \
  -H "$here/header.tex" \
  --lua-filter "$here/appendix.lua" \
  -V geometry:margin=1in -V fontsize=11pt \
  -V colorlinks=true -V linkcolor=linkblue -V urlcolor=linkblue -V citecolor=linkblue
echo "Wrote $out"
