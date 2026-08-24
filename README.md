# Lean MIT Beamer Theme

A minimal MIT-inspired Beamer theme for creating clean, academic presentations with LuaLaTeX.

The theme uses **Cormorant Garamond** as its primary font and provides a restrained MIT-inspired color palette, custom list styling, colored content boxes, and a minimal page-number footline.

## Requirements

You will need:

- A working LaTeX installation with **LuaLaTeX**
- `latexmk`
- The following LaTeX packages:
  - `beamer`
  - `fontspec`
  - `ragged2e`
  - `tcolorbox`
  - `tikz`
  - `enumitem` (if used elsewhere in the project)
- **Cormorant Garamond** installed on your system

The theme is intended to be compiled with **LuaLaTeX** or XeLaTeX.

## Project structure

```text
.
├── Makefile
├── example.tex
└── beamerthemeleanmit.sty
```

The exact project structure may contain additional files depending on how the theme is developed.

## Building the example

The `Makefile` provides a default build target:

```shell
make
```

This runs:

```shell
latexmk -pdflua -use-make example.tex
```

- The `-pdflua` option tells `latexmk` to compile the document using LuaLaTeX.
- The `-use-make` option allows `latexmk` to use `Makefile` rules when resolving dependencies.

After compilation, the `Makefile` runs `latexmk -c`, which removes auxiliary LaTeX files while leaving the generated PDF.

### Cleaning the project

To remove generated auxiliary files:

```shell
make clean
```

This executes:

```shell
latexmk -c
```

The generated PDF is preserved by this command.

## Editor Configuration (TeXShop, VS Code, etc.)

Because this theme relies on system fonts via `fontspec`, it **must** be compiled with LuaLaTeX or XeLaTeX. You will need to configure your editor to use `lualatex` instead of the default `pdflatex`.

### Universal Method (Magic Comments)
The easiest way to tell almost any modern LaTeX editor (TeXShop, TeXworks, LaTeX Workshop) to use LuaLaTeX is to add this "magic comment" to the very first line of your main `.tex` file:

```latex
% !TEX TS-program = lualatex
```

### TeXShop (macOS)
- **Option 1:** Add the magic comment above to your file.
- **Option 2:** Use the dropdown menu at the top of your document window and select **LuaLaTeX**.
- **Option 3:** To set it globally, go to **TeXShop > Preferences > Typesetting**, and under the **Default Command** section, select **LuaTeX**.

### VS Code (LaTeX Workshop)
If you prefer not to use the magic comment, you can set LuaLaTeX as your default recipe in your VS Code `settings.json`:

```json
"latex-workshop.latex.recipes": [
  {
    "name": "latexmk (lualatex)",
    "tools": ["lualatexmk"]
  }
],
"latex-workshop.latex.tools": [
  {
    "name": "lualatexmk",
    "command": "latexmk",
    "args": [
      "-synctex=1",
      "-interaction=nonstopmode",
      "-file-line-error",
      "-lualatex",
      "-outdir=%OUTDIR%",
      "%DOC%"
    ]
  }
]
```

## Theme features

The `leanmit` theme provides:

### Typography

The theme uses Cormorant Garamond:

```latex
\setmainfont{Cormorant Garamond}
```

LuaLaTeX or XeLaTeX is therefore required to load system fonts.

### Color palette

The theme defines three primary colors:

| Color       | Hex       | Purpose                  |
| :---        | :---      | :---                     |
| `mitmaroon` | `#750013` | Primary structural color |
| `mitred`    | `#FF1323` | Accent color             |
| `mitgrey`   | `#8B959E` | Secondary text           |

### Colored boxes

Three custom `tcolorbox` environments are available:

```latex
\begin{alertbox}
Important information.
\end{alertbox}

\begin{highlightbox}
Highlighted information.
\end{highlightbox}

\begin{examplebox}
An example or positive result.
\end{examplebox}
```

### Minimal footline

Navigation symbols are disabled, and the current frame number is displayed in a small circle in the upper-right corner of each slide.

### Lists

The theme provides custom colors and symbols for nested `itemize` lists.

## Example

A minimal presentation using the theme looks like:

```latex
\documentclass[aspectratio=169,11pt]{beamer}

\usetheme{leanmit}

\title{My Presentation}
\subtitle{A Lean MIT-style Beamer Theme}
\author{Your Name}
\date{\today}

\begin{document}

\begin{frame}
    \titlepage
\end{frame}

\begin{frame}{An Example}

    \begin{itemize}
        \item First point
        \item Second point
        \item Third point
    \end{itemize}

    \begin{highlightbox}
        This is a highlighted result.
    \end{highlightbox}

\end{frame}

\end{document}
```

## Development

To modify the theme, edit:

```text
beamerthemeleanmit.sty
```

Then rebuild the example with:

```shell
make
```

For a clean rebuild:

```shell
make clean
make
```

## Notes

The theme is intentionally lightweight and does not attempt to reproduce the official MIT Beamer branding. It is an MIT-inspired academic presentation theme focused on simplicity, typography, and restrained visual elements.
