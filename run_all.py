import duckdb, pandas as pd
from pathlib import Path

root = Path(__file__).parent
expected = root / "expected"
expected.mkdir(exist_ok=True)

con = duckdb.connect()

con.execute((root / "queries" / "00_setup.sql").read_text())

for fname in ["01_joins.sql", "02_aggregations.sql", "03_cte.sql", "04_window.sql", "05_extra.sql"]:
    sql = (root / "queries" / fname).read_text()
    res = con.execute(sql).fetchdf()
    out_csv = expected / (fname.replace(".sql", ".csv"))
    res.to_csv(out_csv, index=False)
    print(f"Wrote {out_csv}")
