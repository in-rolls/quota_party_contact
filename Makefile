.PHONY: restore check analysis

restore:
	Rscript -e 'renv::restore(prompt = FALSE)'
	Rscript reproduction/setup.R

check:
	./run_checks.sh
	git diff --exit-code -- reproduction/results findings

analysis:
	Rscript reproduction/analysis.R --skip-pdf

.PHONY: counts
counts:
	python3 reproduction/counts.py
