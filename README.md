# DKU DNAS paper template

Open [main.tex](main.tex) and replace the bracketed fields. Double-click [build.cmd](build.cmd) on Windows or run `latexmk -xelatex main.tex` in this directory. The finished PDF is `main.pdf`. Auxiliary files go into `build/` and can be regenerated.

## Files to keep together

| File | Purpose |
| --- | --- |
| [main.tex](main.tex) | Title fields, the required DKU pages, chapter placeholders, example figure and table, citations and personal narrative |
| [dku-dnas.sty](dku-dnas.sty) | Formatting, Times New Roman, chapter headings, captions and numbered citations |
| [references.bib](references.bib) | Placeholder article and book records for `\cite{source1,source2}` |
| [latexmkrc](latexmkrc) and [build.cmd](build.cmd) | XeLaTeX and automatic BibTeX build settings |
| [texlive-packages.txt](texlive-packages.txt) | TeX Live package names for the build tools, document class, bibliography style and LaTeX packages |

Keep the complete folder when sharing edits to the style or bibliography. In a fresh directory, `main.tex` alone uses its embedded default layout and two inline references. These defaults do not track edits to the external files. No files from the parent manuscript are required.

## Local installation

Use an installed copy of Times New Roman with regular, bold and italic faces. The font is supplied by the operating system or a licensed font installation. XeLaTeX reads it directly.

The full template uses XeLaTeX, latexmk, BibTeX and the `unsrtnat` style supplied by `natbib`. The package list was checked against TeX Live 2025. On a machine with TeX Live already installed, the following optional PowerShell commands install the listed packages from the configured TeX Live repository.

```powershell
$packages = Get-Content -LiteralPath .\texlive-packages.txt
tlmgr install @packages
```

A working installation needs no download to compile. When building without latexmk, run XeLaTeX, then BibTeX, then XeLaTeX twice from this folder.

```powershell
xelatex main.tex
bibtex main
xelatex main.tex
xelatex main.tex
```

[Official DKU templates](https://signature-work.dukekunshan.edu.cn/signature-work-product-templates/) · [Scholarly project requirements](https://signature-work.dukekunshan.edu.cn/scholarly-projects/)
