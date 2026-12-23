---
name: md-to-tex
description: >
  Convert Markdown, or a .tex file that is actually Markdown with a few LaTeX
  fragments, into proper LaTeX matching the existing report style. Use when
  asked to make an .md/.tex file "proper tex" or convert Markdown-to-LaTeX.
---

# Markdown to LaTeX

Convert the target file in place, preserving its meaning and matching the
surrounding report's macros and conventions. This skill is for files like a
Markdown draft saved with a `.tex` extension.

## Procedure

1. Read the target file completely.
2. Inspect the report preamble (`main.tex`) and nearby `.tex` files to discover:
   - custom commands such as `\reg{...}`
   - the code-block environment (`codeblock`, `lstlisting`, etc.)
   - heading/reference conventions
   - the build command (`make dpdf LAB=NN`, `build.sh`, etc.)
3. Convert in this order:
   - Markdown headings: `# Title` -> `\section{Title}`, `##` -> `\subsection`,
     `###` -> `\subsubsection`.
   - Inline backticks: use the project identifier macro, e.g.
     `` `system.h` `` -> `\reg{system.h}`; use `\texttt{...}` if no macro
     exists.
   - Escape LaTeX specials in prose: `_` -> `\_`, `&` -> `\&`, `%` -> `\%`,
     `#` -> `\#`, `$` -> `\$`.
   - Fenced code blocks: preserve contents verbatim and wrap them in the
     project's code-block environment. Keep indentation and do not escape
     characters inside the block. If the file name is known, use the report's
     title style, e.g.
     `\begin{codeblock}[title={\raggedright\footnotesize\texttt{uart.c}}]`.
     Add `firstnumber=N` when the start line in the source file is known.
   - Markdown lists -> `itemize` / `enumerate`.
   - Emphasis -> `\emph{...}` / `\textbf{...}`.
   - Links -> `\href{url}{text}` or `\url{url}`.
   - “see Appendix” / section mentions -> `Appendix~\ref{sec:...}` when the
     corresponding label exists.
4. Keep paragraphs separated by blank lines. Remove all Markdown syntax.
5. Compile the report if the file is linked. If it is not linked, create a
   temporary wrapper or test file, compile that, and delete the temporary file
   afterward. Do not leave test artifacts behind.
6. Search for leftover Markdown syntax before finishing:

```bash
rg -n '^#{1,6} |`|^\s*[-*] |^\s*[0-9]+\. |\*\*|^\s*```|\[[^]]+\]\([^)]+\)' file.tex
```

Example transformation:

```text
# Hardware and Software Setup
`UART_0_BASE` is defined in `system.h`.
```

becomes:

```latex
\section{Hardware and Software Setup}
\reg{UART\_0\_BASE} is defined in \reg{system.h}.
```
