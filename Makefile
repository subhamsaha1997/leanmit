example: example.tex
	latexmk -lualatex -interaction=nonstopmode -synctex=1 -use-make example.tex
	latexmk -c
	rm weeks/*.aux

.PHONY: clean

clean:
	latexmk -c
