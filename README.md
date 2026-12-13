
# Polyglot SAR Pipeline: SQL + Python + R

Polyglot structure–activity workflow combining **SQL** compound queries, **Python** applicability-domain distance checks, and **R** leave-one-series-out cross-validation.

```bash
python3 scripts/run_all.py

```


## Tests

`tests/testthat/` checks the claims in this README against the regenerated `results/`: models beat their baselines, error-rate and uncertainty summaries are valid, and summary tables agree with the detailed tables they come from. CI runs these tests after every full pipeline run.

    Rscript tests/run_tests.R
