# Lean MIT

A Beamer theme for research talks, with warm light and charcoal dark editions.
MIT red and silver gray sit alongside muted navy, linen, and blush. The layout
uses a display serif for opening and section slides and a readable sans serif
for content. It is MIT-inspired, not an official MIT template.

| Light | Dark |
| --- | --- |
| ![Light preview](previews/light.png) | ![Dark preview](previews/dark.png) |

Review the complete [light example](example.pdf) and [dark example](example-dark.pdf).
Both use the same content, including equations, a theorem, a plot, a table,
a wrapping heading, and backup material.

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

Figures and captions sit on a white panel with consistent padding in **both**
modes. This blends into the light canvas and gives existing plots a deliberate,
readable surface in dark mode, including figures inside tinted blocks. Use
`\linewidth` to fit the available panel width. Image pixels, transparency,
embedded labels, and graphics options are not modified. Off-white backgrounds
and borders embedded in an image will remain visible.

Inline images outside `figure` are untouched. For graphics already prepared
for the selected slide background, disable panels with `figurepanels=false`.
Transparent plots must have appropriate label and axis colors for their background.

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
| `figurepanels=false` | `true` | Leave standard figure backgrounds unchanged |
| `fonts=false` | `true` | Keep the document's font choices |

Font selection uses Cormorant Garamond when installed, with TeX Gyre Pagella
or Latin Modern Roman as fallbacks. Body text uses TeX Gyre Heros, Nimbus Sans,
or Latin Modern Sans, in that order. No proprietary font is required.
Mathematics retains Beamer's standard math setup.

Native `block`, `alertblock`, `exampleblock`, and theorem environments share
consistent spacing and padding. The old `alertbox`, `highlightbox`, and
`examplebox` environments remain available for existing documents, but are
not required. Legacy color names remain defined; `mitred` and `mitmaroon`
now mean actual MIT red, rather than the old coral/navy aliases. For readable
emphasis in either mode, prefer `\alert` over a hard-coded color.

## Palette

MIT core colors follow the [MIT Brand Guide](https://brand.mit.edu/color/).
Silver gray is used for decorative elements; secondary text uses darker or
lighter neutrals for readability.

| Role | Light | Dark |
| --- | --- | --- |
| Canvas | `#FFFFFF` | `#20252B` |
| Body | `#24201E` | `#EEEAE4` |
| Headings | `#263B50` | `#EEEAE4` |
| Readable accent | MIT red `#750014` | Soft rose `#E4A0AA` |
| Secondary text | `#59636C` | `#B6BDC4` |
| Neutral block | `#F2EEE8` | `#2B323A` |
| Highlight block | `#F5E7E8` | `#39292F` |
| Decorative gray | MIT silver gray `#8B959E` | MIT silver gray `#8B959E` |

MIT red remains in the opening and section-slide rules in dark mode. Rose
carries readable emphasis against dark surfaces. Saffron and bright coral
are no longer part of the visual palette.

## Build the examples

Install a TeX distribution with Beamer, `fontspec`, `tcolorbox`,
TikZ, `etoolbox`, and `latexmk`. Then run:

```sh
make             # builds example.pdf and example-dark.pdf
make clean       # removes auxiliary files, preserves PDFs
```

The example uses widescreen 16:9 at 11 pt. The theme also supports 4:3;
content may need reflowing to fit the narrower canvas. Keep body text readable
instead of shrinking an entire slide.

The plot in `examples/results.pdf` uses synthetic data and is included for
reproducibility; its source is `examples/results.py` (requires Matplotlib).
`examples/content.tex` is shared by both example entry points. The checked-in
PDFs and preview images are intentional review artifacts; auxiliary files
are ignored.

## Compatibility checks

GitHub Actions builds both examples and the 4:3 compatibility sample with
LuaLaTeX and XeLaTeX, and rejects overflowing boxes or missing characters.
The sample covers long titles, optional dividers, overlays, fragile code,
legacy boxes, figures nested in blocks, plain slides, and appendix numbering.
To run it locally, choose an engine and use:

```sh
latexmk -lualatex -halt-on-error -jobname=smoke-light tests/smoke.tex
latexmk -lualatex -halt-on-error -jobname=smoke-dark -usepretex='\def\DarkTest{1}' tests/smoke.tex
```
