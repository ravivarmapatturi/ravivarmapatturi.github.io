#!/usr/bin/env bash
# Rebuild the downloadable resume PDF from resume/resume.html
set -e
cd "$(dirname "$0")/.."
google-chrome --headless=new --no-pdf-header-footer --print-to-pdf=public/assets/pdf/Ravivarma_Patturi_Resume.pdf resume/resume.html
cp public/assets/pdf/Ravivarma_Patturi_Resume.pdf assets/pdf/Ravivarma_Patturi_Resume.pdf
pdfinfo public/assets/pdf/Ravivarma_Patturi_Resume.pdf | grep Pages
