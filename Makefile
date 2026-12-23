LATEXMK ?= latexmk
LATEXFLAGS = -lualatex -interaction=nonstopmode -halt-on-error -file-line-error

.PHONY: all clean ctan
all: example.pdf example-dark.pdf

example.pdf: example.tex examples/content.tex examples/results.pdf beamerthemeleanmit.sty
	$(LATEXMK) $(LATEXFLAGS) example.tex

example-dark.pdf: example-dark.tex examples/content.tex examples/results.pdf beamerthemeleanmit.sty
	$(LATEXMK) $(LATEXFLAGS) example-dark.tex

clean:
	$(LATEXMK) -c example.tex example-dark.tex

ctan: all
	rm -rf build
	mkdir -p build/leanmit
	cp beamerthemeleanmit.sty ctan/README.md ctan/leanmit-doc.tex build/leanmit/
	cp examples/results.py build/leanmit/leanmit-example-plot.py
	sed -i 's/with_suffix(".pdf")/with_name("leanmit-example-plot.pdf")/' build/leanmit/leanmit-example-plot.py
	cp examples/results.pdf build/leanmit/leanmit-example-plot.pdf
	sed 's|examples/results.pdf|leanmit-example-plot.pdf|' examples/content.tex > build/leanmit/leanmit-example-content.tex
	sed 's|examples/content|leanmit-example-content|' example.tex > build/leanmit/leanmit-example.tex
	sed 's|examples/content|leanmit-example-content|' example-dark.tex > build/leanmit/leanmit-example-dark.tex
	cd build/leanmit && $(LATEXMK) $(LATEXFLAGS) leanmit-doc.tex leanmit-example.tex leanmit-example-dark.tex
	cd build/leanmit && $(LATEXMK) -c && rm -f *.nav *.snm *.vrb
	cd build && zip -qr leanmit.zip leanmit
