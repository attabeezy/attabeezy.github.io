#!/usr/bin/env bash
# Build the CV and copy it to the site root as beattabra_resume.pdf.
# The extra map file points pdfTeX at the URW Times fonts on TeX installs
# where updmap has not been run (it is harmless elsewhere).
set -euo pipefail
cd "$(dirname "$0")"
for _ in 1 2; do
  pdflatex -interaction=nonstopmode -halt-on-error \
    '\pdfmapfile{+times-urw.map}\input{cv}' >/dev/null
done
cp cv.pdf ../beattabra_resume.pdf
echo "Built cv.pdf and updated ../beattabra_resume.pdf"
