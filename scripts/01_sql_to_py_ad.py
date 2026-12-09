import sqlite3
from pathlib import Path

import numpy as np
import pandas as pd

sql_q = Path("sql/01_extract_sar_series.sql").read_text(encoding="utf-8")
conn = sqlite3.connect(":memory:")
cur = conn.cursor()
cur.execute(
    "CREATE TABLE sar_compounds "
    "(compound_id TEXT, chem_series TEXT, clogp REAL, mw_norm REAL, pic50 REAL)"
)

rng = np.random.default_rng(42)
rows = []
for s_idx in range(1, 7):
    ser = f"SER_{s_idx:02d}"
    shift = rng.normal(0.0, 0.5)
    for c_idx in range(1, 13):
        cid = f"C_{s_idx:02d}_{c_idx:02d}"
        clogp = round(float(2.5 + 0.4 * shift + rng.normal(0, 0.7)), 3)
        mw_n = round(float(rng.normal(0, 1)), 3)
        pic50 = round(
            float(6.3 + shift + 0.35 * (clogp - 2.5) - 0.25 * mw_n + rng.normal(0, 0.3)),
            3,
        )
        rows.append((cid, ser, clogp, mw_n, pic50))

cur.executemany("INSERT INTO sar_compounds VALUES (?, ?, ?, ?, ?)", rows)
res = cur.execute(sql_q)
cols = [d[0] for d in res.description]
df = pd.DataFrame(res.fetchall(), columns=cols)

X = df[["clogp", "mw_norm"]].to_numpy(dtype=float)
std = X.std(axis=0)
X_sc = (X - X.mean(axis=0)) / np.where(std == 0, 1.0, std)
dmat = np.linalg.norm(X_sc[:, None, :] - X_sc[None, :, :], axis=2)
np.fill_diagonal(dmat, np.nan)
df["mean_nn_dist"] = np.round(np.nanmean(dmat, axis=1), 4)
df["outside_ad_90"] = df["mean_nn_dist"] >= np.percentile(df["mean_nn_dist"], 90)

out_path = Path("results/py_sar_ad_table.csv")
df.to_csv(out_path, index=False)
print(f"Python AD stage wrote {len(df)} rows to {out_path}")
