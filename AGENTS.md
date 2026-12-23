# Agent Instructions

## Building reports

- **Do not build or compile the report unless the user explicitly asks you to.**
- When a build is requested, use the Docker-backed `d<entry>` make targets, e.g.:

```bash
make dpdf LAB=03
```

  Use `make dwatch LAB=03` for the watching variant. Avoid the local `pdf` and
  `watch` targets unless the user specifically requests them.

- `LAB` must be a two-digit lab number matching `lab_<LAB>/report/main.tex`.
- Built reports are written to `out/lab_<LAB>_report.pdf`.
