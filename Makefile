test:
	@echo "qwerty"

# latex generate pdf from source .tex
ltx-gen:
	# run as "make gen TEX=/path/file.tex"
	@pdflatex --output-directory=build --jobname=out $(TEX)

# for scale size of svg in pixels
# 1.883=854/453.543113 (desired_width/origin_width)
SVG_ZOOM="--zoom=1.883"

ltx-gen-svg:
	@latex --output-directory=build --jobname=out $(TEX)
	# zoom to size (854 x 480), 1.883=854/453.543113 (origin width divide to desired width)
	@dvisvgm ${SVG_ZOOM} --no-fonts --bbox=papersize build/out.dvi -o build/out.svg
