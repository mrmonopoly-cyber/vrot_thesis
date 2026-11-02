SRC := report.tex
OUT := report.pdf


all: $(SRC)
	latexmk --output-format=pdf $(SRC) 

clean:
	rm -f *.dvi *.fdb* *.fls *.log *.aux *.toc *.out $(OUT)
