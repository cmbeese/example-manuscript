.PHONY: all setup data results figures manuscript lint clean

all: setup data results figures

setup:
	Rscript scripts/00_setup.R

data: setup
	Rscript scripts/01_clean_data.R

results: data
	Rscript scripts/02_fit_models.R

figures: data
	Rscript scripts/03_make_figures.R

manuscript: figures
	Rscript scripts/04_render_manuscript.R

lint: setup
	Rscript scripts/05_lint_project.R

clean:
	rm -f data/processed/*.csv
	rm -f results/*.txt results/*.csv
	rm -f outputs/figures/*.png
	rm -f manuscript/*.html