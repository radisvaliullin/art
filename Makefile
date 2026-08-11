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

gen-sha256-qc-math-principals:
	@openssl dgst -sha256 ./qc/math_principals_of_quantum_computer.tex ./qc/imgs/mpqc_binary_computer.tex ./qc/imgs/mpqc_binary_parallel_computer.tex ./qc/imgs/mpqc_turing_machine.tex ./qc/imgs/mpqc_everything_is_computer.tex

# used ubuntu26.04 base58, with flag -c to add checksum.
# need use bash -c otherwise make try execute each subcomand in subshell as result it returns wrong value.
gen-p2pkh-qc-math-principals:
	@bash -c "(printf '\x00' && openssl dgst -sha256 -binary ./qc/math_principals_of_quantum_computer.tex ./qc/imgs/mpqc_binary_computer.tex ./qc/imgs/mpqc_binary_parallel_computer.tex ./qc/imgs/mpqc_turing_machine.tex ./qc/imgs/mpqc_everything_is_computer.tex | openssl dgst -rmd160 -binary) | base58 -c && echo"

ltx-gen-pdf-qc-math-principals:
	@pdflatex --output-directory=build --jobname=out ./qc/math_principals_of_quantum_computer.tex
	@cp ./build/out.pdf ./qc/math_principals_of_quantum_computer.pdf

ltx-gen-svg-qc-math-principals:
	@latex --output-directory=build --jobname=out qc/imgs/mpqc_binary_computer.tex
	@dvisvgm ${SVG_ZOOM} --no-fonts --bbox=papersize build/out.dvi -o qc/imgs/mpqc_binary_computer.svg
	@latex --output-directory=build --jobname=out qc/imgs/mpqc_binary_parallel_computer.tex
	@dvisvgm ${SVG_ZOOM} --no-fonts --bbox=papersize build/out.dvi -o qc/imgs/mpqc_binary_parallel_computer.svg
	@latex --output-directory=build --jobname=out qc/imgs/mpqc_turing_machine.tex
	@dvisvgm ${SVG_ZOOM} --no-fonts --bbox=papersize build/out.dvi -o qc/imgs/mpqc_turing_machine.svg
	@latex --output-directory=build --jobname=out qc/imgs/mpqc_everything_is_computer.tex
	@dvisvgm ${SVG_ZOOM} --no-fonts --bbox=papersize build/out.dvi -o qc/imgs/mpqc_everything_is_computer.svg
