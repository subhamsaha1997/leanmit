LATEXMK ?= latexmk
LATEXFLAGS = -lualatex -interaction=nonstopmode -halt-on-error -file-line-error

.PHONY: all clean
all: example.pdf example-dark.pdf

example.pdf: example.tex examples/content.tex examples/results.pdf beamerthemeleanmit.sty
	$(LATEXMK) $(LATEXFLAGS) example.tex

example-dark.pdf: example-dark.tex examples/content.tex examples/results.pdf beamerthemeleanmit.sty
	$(LATEXMK) $(LATEXFLAGS) example-dark.tex

clean:
	$(LATEXMK) -c example.tex example-dark.tex
