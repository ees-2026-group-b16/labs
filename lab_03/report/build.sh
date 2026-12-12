#!/usr/bin/env bash

OUT_DIR=./build
PDF_OPEN=firefox

mkdir -p $OUT_DIR
pdflatex -shell-escape -output-directory=$OUT_DIR main.tex
if [ "$OPEN" = "1" ]; then  
  $PDF_OPEN $OUT_DIR/main.pdf
fi
if [ "$FINAL" = "1" ]; then  
  cp $OUT_DIR/main.pdf lab_03_report.pdf
fi
