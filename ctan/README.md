# leanmit

A Beamer theme for mathematical and scientific talks, with light and dark
editions, Latin Modern or Palatino fonts, and figures that blend into the slide
background. It is an independent project, not an official MIT template, and is
not affiliated with or endorsed by MIT.

```latex
\documentclass{beamer}
\usetheme{leanmit} % options: dark, font=palatino
```

## Requirements

LuaLaTeX or XeLaTeX (pdfLaTeX is not supported). The theme uses `beamer`,
`fontspec`, `iftex`, `tcolorbox`, TikZ/PGF, `etoolbox` and `lmodern`.
`font=palatino` also needs `mathpazo` and TeX Gyre Pagella. The examples use
`amsmath` and `booktabs`.

## Files

| File | Contents |
| --- | --- |
| `beamerthemeleanmit.sty` | The theme |
| `leanmit-doc.tex`, `.pdf` | Documentation |
| `leanmit-example.tex`, `.pdf` | Light example |
| `leanmit-example-dark.tex`, `.pdf` | Dark example |
| `leanmit-example-content.tex` | Slides shared by both examples |
| `leanmit-example-plot.py`, `.pdf` | Example plot (synthetic data) and its source |

## License

Copyright 2026 Subham Saha <subhamsaha0216@gmail.com>.

This material is subject to the
[LaTeX Project Public License 1.3c](https://www.latex-project.org/lppl/lppl-1-3c/)
or any later version. LPPL maintenance status: maintained.
