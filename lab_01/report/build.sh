#!/usr/bin/env bash

OUT_DIR=./build
PDF_OPEN=firefox

build_pdf() {
  pdflatex -shell-escape -output-directory=$OUT_DIR main.tex
}

mkdir -p $OUT_DIR
build_pdf

if [ "$BIB" = "1" ]; then  
  bibtex $OUT_DIR/main.aux
  # We need to run pdflatex twice more https://www.latex-tutorial.com/tutorials/bibtex/
  # No, I'm not kidding...
  build_pdf
  build_pdf
fi
if [ "$OPEN" = "1" ]; then  
  $PDF_OPEN $OUT_DIR/main.pdf
fi
if [ "$FINAL" = "1" ]; then  
  cp $OUT_DIR/main.pdf lab_01_report.pdf
fi
