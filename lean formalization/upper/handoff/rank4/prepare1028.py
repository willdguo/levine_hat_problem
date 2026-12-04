"""Regenerate the chart-specific witness sources from the native search output."""
from termanalyze import analyze, d, json

links = json.loads((d / "links1028.json").read_text())
rows = [analyze(stars, {}) for stars in links["canon"]]
assert len(rows) == 44 and all(not r["uniform"] for r in rows)
(d / "nonterminal1028.json").write_text(json.dumps(rows, separators=(",", ":")))
