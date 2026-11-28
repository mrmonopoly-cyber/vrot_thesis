SRC := main.tex
OUT := main.pdf

ARTIFACTS := *.dvi *.fdb* *.fls *.log *.aux *.toc *.out $(OUT) \
			 *.acn *.glo *.xml *.xmp *.xmpi *.bcf *.ist *.synctex.gz \
			 *.blg *.bbl

build: $(SRC)
	latexmk --output-format=pdf $(SRC) 

clean:
	rm -f $(ARTIFACTS)

all: clean build
