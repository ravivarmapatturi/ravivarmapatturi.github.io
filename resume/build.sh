#!/usr/bin/env bash
# Compile the resume (Jake's Resume LaTeX template) locally with Docker and copy it to the site.
set -e
cd "$(dirname "$0")"
docker run --rm -v "$PWD":/work -w /work texlive/texlive:latest-medium sh -c "
  tlmgr install preprint titlesec marvosym enumitem fancyhdr || tlmgr install preprint titlesec marvosym enumitem fancyhdr
  latexmk -g -pdf -interaction=nonstopmode resume.tex
  rm -f resume.aux resume.log resume.out resume.fls resume.fdb_latexmk
  chown $(id -u):$(id -g) resume.pdf"
cp resume.pdf ../public/assets/pdf/Ravivarma_Patturi_Resume.pdf
cp resume.pdf ../assets/pdf/Ravivarma_Patturi_Resume.pdf
