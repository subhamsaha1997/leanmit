# Lean MIT

A colorful Beamer theme for mathematical and scientific talks. Catppuccin
Latte accents in light mode pair with Mocha accents on a deep dark background.
Latin Modern provides consistent text and mathematics; a small MIT-red mark
retains the institutional connection. This is not an official MIT template.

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

Latin Modern Roman is used for body text and headings, Latin Modern Mono for
code, and the matching traditional Latin Modern mathematics fonts for equations.
The family is included in standard TeX distributions; no system-font installation
or proprietary font is needed. Bold headings, slightly more generous leading,
and consistent serif typography keep mathematical slides coherent.

The theme uses `lmodern` with Beamer's serif and professional-font settings,
retaining traditional LaTeX and AMS math commands (including `\mathbb`,
`\mathcal`, `\boldsymbol`, and matrices). It does not load `unicode-math`.
`fonts=false` leaves font selection and math setup to the document.

Native `block`, `alertblock`, `exampleblock`, and theorem environments share
consistent spacing and padding. The old `alertbox`, `highlightbox`, and
`examplebox` environments remain available for existing documents, but are
not required. Legacy color names remain defined; `mitred` and `mitmaroon`
now mean actual MIT red, rather than the old coral/navy aliases. For readable
emphasis in either mode, prefer `\alert` over a hard-coded color.

## Palette

The theme uses selected [Catppuccin Latte and Mocha colors](https://catppuccin.com/palette/).
Blocks use pale tints in light mode and deeper tints in dark mode. Body text and
ordinary equations stay neutral. Blue and teal block titles are darkened in
light mode for readable contrast; the accent hues remain recognizable.

| Role | Light | Dark |
| --- | --- | --- |
| Canvas | White `#FFFFFF` | Mocha base `#1E1E2E` |
| Body | Latte text `#4C4F69` | Mocha text `#CDD6F4` |
| Headings / progress | Mauve `#8839EF` | Mauve `#CBA6F7` |
| Theory block accent | Blue `#1E66F5` | Blue `#89B4FA` |
| Example block accent | Teal `#179299` | Teal `#94E2D5` |
| Emphasis | Red `#D20F39` | Red `#F38BA8` |
| Secondary text | `#5C5F77` | `#BAC2DE` |
| Additional accents | Green `#40A02B`, peach `#FE640B` | Green `#A6E3A1`, peach `#FAB387` |

The opening and section slides combine a short MIT-red rule with mauve and teal
rules. MIT red (`#750014`) and silver gray (`#8B959E`) remain available as named
colors, following the [MIT Brand Guide](https://brand.mit.edu/color/).
The light canvas stays white so white-background figures blend naturally;
dark-mode figures retain their deliberate white panel.

The illustrative plot uses blue, orange, and teal from
[Paul Tol's Vibrant scheme](https://sronpersonalpages.nl/~pault/#sec:qualitative),
with different markers and line styles. These plot colors are separate from
the slide palette and are preserved in both modes. The theme never recolors
imported figures.

## Build the examples

Install a TeX distribution with Beamer, `fontspec`, `lmodern`, `tcolorbox`,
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
legacy boxes, figures nested in blocks, mathematical alphabets and symbols,
plain slides, and appendix numbering.
To run it locally, choose an engine and use:

```sh
latexmk -lualatex -halt-on-error -jobname=smoke-light tests/smoke.tex
latexmk -lualatex -halt-on-error -jobname=smoke-dark -usepretex='\def\DarkTest{1}' tests/smoke.tex
```
