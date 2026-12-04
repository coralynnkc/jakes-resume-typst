example: example.pdf preview.png

example.pdf: example.typ lib.typ
	typst compile example.typ example.pdf

preview.png: example.typ lib.typ
	typst compile example.typ preview.png --ppi 150

watch:
	typst watch example.typ example.pdf

.PHONY: example watch
