# Mines Thesis Template Modern

Unofficial LaTeX template for theses and dissertations at Colorado School of
Mines. This repository modernizes the community Mines thesis template with a
repeatable build workflow, clearer project structure, manuscript-style chapter
examples, appendix/SI examples, and notes for local and Overleaf users.

This is not an official Mines OGS template. Always compare your compiled PDF
against the current Office of Graduate Studies formatting requirements before
submission.

## Quick Start

Build locally with:

```sh
make pdf
```

or run LaTeX directly:

```sh
latexmk -pdf -interaction=nonstopmode mines-thesis-template.tex
```

Clean generated files with:

```sh
make clean
```

## Overleaf

To use this template in Overleaf:

1. Download or fork this repository.
2. Upload the project files to Overleaf, or connect the repository through
   Overleaf's GitHub integration.
3. Set `mines-thesis-template.tex` as the main file.
4. Compile with pdfLaTeX.

Overleaf is a convenient editor and compiler, but it does not remove the need
to check the final PDF against current Mines OGS requirements.

## Directory Structure

```text
.
├── mines-thesis-template.tex     # main file
├── mines-thesis.cls              # Mines thesis/dissertation class
├── Makefile                      # local build commands
├── Chapters/
│   ├── chapter1.tex              # traditional chapter example
│   ├── manuscript-chapter.tex    # manuscript-style chapter example
│   └── appendixA.tex             # appendix/SI example
├── Figures/
│   ├── fig1.pdf
│   └── fig4.pdf
└── References/
    └── referenceAll.bib
```

## Manuscript-Based Dissertations

For a manuscript-style dissertation, keep each manuscript chapter in a separate
file under `Chapters/` and include it from `mines-thesis-template.tex`.

Recommended pattern:

```tex
\include{Chapters/chapter1}
\include{Chapters/manuscript-chapter}

\appendix
\include{Chapters/appendixA}
```

If you draft in Word or Google Docs, convert the current manuscript version to
LaTeX with a document conversion tool such as Pandoc, then clean the generated
LaTeX before compiling. Complex tables, citations, captions, and cross
references usually need manual review after conversion.

## Figures, Tables, and Appendices

Figures and tables should use normal LaTeX `figure` and `table` environments
with `\caption{...}` and `\label{...}`. LaTeX will include them in the List of
Figures and List of Tables.

After `\appendix`, chapter numbers become letters, so appendix figures and
tables should appear as `Figure A.1`, `Table A.1`, etc. This template includes
an appendix example to demonstrate that behavior.

## Bibliography

The example uses `natbib` and the widely available `apalike` bibliography style:

```tex
\usepackage{natbib}
\bibliographystyle{apalike}
\bibliography{References/referenceAll.bib}
```

You can replace the bibliography style if your department or advisor prefers a
different citation format. Zotero can export a `.bib` file for use with BibTeX.

## Formatting Checklist

Before submission, verify at least:

- title page information and title capitalization
- copyright page
- submittal/signature page
- abstract
- acknowledgments and dedication, if used
- table of contents
- list of figures
- list of tables
- chapter titles and heading levels
- figure and table captions
- appendix titles and appendix figure/table numbering
- bibliography style and spacing
- page margins, page numbering, and PDF rendering

## Original Template

This project is based on the community template by Ming Li and Jian Lin:

<https://github.com/miligithub/MinesThesisTemplate>

The original template was placed second in the Mines LaTeX template competition
in 2019-2020.
