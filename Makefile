MAIN := mines-thesis-template
DATE := $(shell date +%Y%m%d)
DIST := mines-thesis-template.$(DATE).pdf

.PHONY: all pdf dist clean

all: pdf

pdf:
	latexmk -pdf -interaction=nonstopmode $(MAIN).tex

dist: pdf
	cp $(MAIN).pdf $(DIST)
	@echo "Built: $(DIST)"

clean:
	latexmk -C $(MAIN).tex
	rm -f $(DIST)
