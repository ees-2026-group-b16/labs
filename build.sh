#!/usr/bin/env bash
set -euo pipefail

name="$(basename "$(dirname "$PWD")")"
mkdir -p build ../../out

latexmk -pdf -shell-escape \
    -jobname="${name}_report" \
    -outdir=../../out \
    -auxdir=build \
    -interaction=nonstopmode -halt-on-error main.tex
