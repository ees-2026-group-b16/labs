#!/usr/bin/env bash
set -euo pipefail

name="$(basename "$(dirname "$PWD")")"
mkdir -p build ../../out

latexmk -f -g -pvc -pdf -shell-escape -view=none \
    -jobname="${name}_report" \
    -outdir=../../out \
    -auxdir=build \
    -interaction=nonstopmode -halt-on-error main.tex
