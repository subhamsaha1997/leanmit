# Lean MIT

A Beamer theme for mathematical and scientific talks. Deep navy headings,
MIT burgundy, teal, and muted ochre give the slides a restrained academic
palette. Choose Latin Modern (default) or Palatino for text and mathematics. A
charcoal dark edition uses softer blue, sage, and rose accents. This is not an
official MIT template.

| Light | Dark |
| --- | --- |
| ![Light preview](previews/light.png) | ![Dark preview](previews/dark.png) |

Review the complete [light example](example.pdf) and [dark example](example-dark.pdf).
Both use the same content, including equations, a theorem, a plot, a table,
a wrapping heading, and backup material. The examples and previews use Palatino
in 4:3 at 10 pt.

## Use it

Place `beamerthemeleanmit.sty` beside your presentation and compile with
**LuaLaTeX or XeLaTeX**. No custom content commands are needed.

```latex
\documentclass[aspectratio=169,11pt]{beamer}
\usetheme{leanmit} % use \usetheme[dark]{leanmit} for dark mode

\title{A clear research question}
\subtitle{Evidence, assumptions, and interpretation}
\author{Your Name}
\institute{Your Institution}
\date{Your Event}

\begin{document}
\maketitle
\section{Motivation}
\begin{frame}{The central idea}
  \begin{itemize}
    \item State the claim clearly.
    \item Use \alert{emphasis} deliberately.
  \end{itemize}
  \begin{block}{Evidence}
    Explain what supports the claim.
  \end{block}
\end{frame}
\end{document}
```

`\maketitle` creates a plain, unnumbered title slide. If using `\titlepage`
inside your own frame, use `\begin{frame}[plain,noframenumbering,c]`.
Section slides are automatic and unnumbered; subsection slides are off by
default. Standard `[c]` frames can override the default top alignment.
The progress bar measures main-talk frames, not overlays or section dividers.
After `\appendix`, the footer shows “Backup” and a separate slide number;
backup frames do not extend the main progress bar. Compile twice to resolve totals.

## Figures

Use the standard `figure` environment and `\includegraphics`:

```latex
\begin{figure}
  \includegraphics[width=\linewidth]{my-plot.pdf}
  \caption{A concise explanation of the result.}
\end{figure}
```

Images added with `\includegraphics` blend into the slide or block behind them:

- **Light mode:** white areas take on the background color.
- **Dark mode:** lightness is inverted and hues are kept, so white becomes the
  background and black text becomes ivory. The files are not modified.

Photographs and logos should not be inverted. Keep their colors with a scoped
switch:

```latex
{\leanmitoriginalfigures\includegraphics[width=\linewidth]{photo.jpg}}
```

Blending relies on PDF blend modes, so check it in the viewer you present with.
Drawings made directly in TikZ are not filtered; use theme colors for those.

## Optional theme settings

The defaults are sufficient for a complete talk. Options can be combined:

```latex
\usetheme[dark,progress=false,sections=false]{leanmit}
```

| Option | Default | Effect |
| --- | --- | --- |
| `dark` / `light` | `light` | Select the palette |
| `progress=false` | `true` | Hide the progress bar; retain slide numbers |
| `sections=false` | `true` | Disable automatic section slides |
| `subsections=true` | `false` | Enable automatic subsection slides |
| `figureblend=false` | `true` | Leave imported images unchanged |
| `figurepanels=true` | `false` | Put `figure` environments on white cards, unfiltered |
| `font=palatino` | `latinmodern` | Palatino text (TeX Gyre Pagella) with `mathpazo` math |
| `fonts=false` | `true` | Keep the document's font choices |

### Fonts

| Setting | Text | Mathematics | Code |
| --- | --- | --- | --- |
| `font=latinmodern` (default) | Latin Modern Roman | Latin Modern (`lmodern`) | Latin Modern Mono |
| `font=palatino` | TeX Gyre Pagella | `mathpazo` | Latin Modern Mono |

```latex
\usetheme[font=palatino]{leanmit}
```

These fonts come with standard TeX distributions. Both choices keep traditional
LaTeX and AMS math commands (including `\mathbb`, `\mathcal`, `\boldsymbol`,
and matrices) and do not load `unicode-math`. `fonts=false` leaves font selection
and math setup to the document.

Native `block`, `alertblock`, `exampleblock`, and theorem environments share
consistent spacing and padding. The old `alertbox`, `highlightbox`, and
`examplebox` environments remain available for existing documents, but are
not required. Legacy color names remain defined; `mitred` and `mitmaroon`
now mean actual MIT red, rather than the old coral/navy aliases. For readable
emphasis in either mode, prefer `\alert` over a hard-coded color.

## Palette

The palette concentrates color in headings, block accents, plots, and section
slides. Body text and ordinary equations stay neutral. Theory blocks use pale
blue, examples use pale sage, and emphasis blocks use warm cream with burgundy
headings. Dark mode pairs charcoal with softer blue, sage, and rose accents.

| Role | Light | Dark |
| --- | --- | --- |
| Canvas | White `#FFFFFF` | Charcoal `#20252B` |
| Body | Charcoal `#282828` | Warm ivory `#E8E6E0` |
| Headings | Oxford navy `#20354D` | Soft blue `#B6C9DD` |
| Theory block accent | Blue `#355C7D` | Blue `#A7BDD3` |
| Example block accent | Deep teal `#276A65` | Sage `#A8C2B2` |
| Emphasis / progress | MIT burgundy `#750014` | Rose `#D4A0A8` |
| Secondary accent | Muted ochre `#A77B32` | Ochre `#C8AE78` |
| Secondary text | `#59636C` | `#B6BDC4` |
| Theory block fill | `#EDF1F5` | Blue mixed 9% into charcoal |
| Example block fill | `#EDF3EF` | Sage mixed 10% into charcoal |
| Emphasis block fill | Warm cream `#F7F2E6` | Ochre mixed 9% into charcoal |

Opening and section slides use a short MIT-red rule. MIT red (`#750014`) and
silver gray (`#8B959E`) remain available as named colors, following the
[MIT Brand Guide](https://brand.mit.edu/color/). The other colors are custom
theme choices. Ochre is used for secondary decoration and plot marks rather
than small text on light backgrounds.

The light canvas is white. The illustrative plot uses navy, teal, and ochre with
different markers and line styles, so series stay distinct in both modes.

## Build the examples

Install a TeX distribution with Beamer, `fontspec`, `lmodern`, `tcolorbox`,
TikZ, `etoolbox`, and `latexmk`. The examples also need `mathpazo` and TeX Gyre
Pagella. Then run:

```sh
make             # builds example.pdf and example-dark.pdf
make clean       # removes auxiliary files, preserves PDFs
```

The examples use 4:3 at 10 pt; set the aspect ratio and size in `example.tex` and
`example-dark.tex`. The theme also supports widescreen (`aspectratio=169`). Check
for reflow after changing either, and keep body text readable instead of
shrinking an entire slide.

The plot in `examples/results.pdf` uses synthetic data and is included for
reproducibility; its source is `examples/results.py` (requires Matplotlib).
`examples/content.tex` is shared by both example entry points. The checked-in
PDFs and preview images are intentional review artifacts; auxiliary files
are ignored.

## Compatibility checks

The sample in `tests/smoke.tex` covers long titles, optional dividers, overlays,
fragile code, legacy boxes, figures nested in blocks, mathematical alphabets and
symbols, plain slides, and appendix numbering.
To run it, choose an engine and use:

```sh
latexmk -lualatex -halt-on-error -jobname=smoke-light tests/smoke.tex
latexmk -lualatex -halt-on-error -jobname=smoke-dark -usepretex='\def\DarkTest{1}' tests/smoke.tex
```

## CTAN release

```sh
make ctan        # builds build/leanmit.zip
```

## License

Copyright 2026 Subham Saha <subhamsaha0216@gmail.com>.

This material is subject to the
[LaTeX Project Public License 1.3c](https://www.latex-project.org/lppl/lppl-1-3c/)
or any later version. LPPL maintenance status: maintained.
