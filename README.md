
# Polyglot SAR Pipeline: SQL + Python + R

Polyglot structure–activity workflow combining **SQL** compound queries, **Python** applicability-domain distance checks, and **R** leave-one-series-out cross-validation.

```bash
python3 scripts/run_all.py

```


## Tests

`tests/testthat/` checks the claims in this README against the regenerated `results/`: models beat their baselines, error-rate and uncertainty summaries are valid, and summary tables agree with the detailed tables they come from. CI runs these tests after every full pipeline run.

    Rscript tests/run_tests.R

## Licence

Code is released under the [MIT Licence](LICENSE). To cite this repository, use [`CITATION.cff`](CITATION.cff).

Third-party datasets used or bundled by this project (for example R package datasets such as survival::lung or ISLR2::NCI60) remain under their original licences and are not covered by this licence.
