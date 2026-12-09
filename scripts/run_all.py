import subprocess
import sys
import time

steps = [
    [sys.executable, "scripts/01_sql_to_py_ad.py"],
    ["Rscript", "scripts/02_r_group_cv_eval.R"],
]

for cmd in steps:
    t0 = time.perf_counter()
    res = subprocess.run(cmd, check=False)
    if res.returncode != 0:
        raise RuntimeError(
            f"Failed running {' '.join(cmd)} (exit code {res.returncode})"
        )
    print(f"Completed {' '.join(cmd)} in {time.perf_counter() - t0:.2f}s")
