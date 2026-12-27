"""Propose affine descent certificates for rank-six Walsh pages.

From the upper project, after building Levine.GraphBatchCoverage, run

    lake env lean --run handoff/GraphQueue.lean | python3 -B handoff/rank6_descent.py

This lists the remaining rank-six charts in order of increasing number of
retained full-image pages and three-dimensional images. To generate an
unverified proposal for a 67-image chart, use e.g.

    python3 -B handoff/star_walsh.py --page-descent --partial-prices \\
        --priced-packets --orbit --image-orbits 6/1

For 66-image charts omit --page-descent. Each proposal still needs a
Lean check. Only the proof of the affine action and strict descent can
discharge an omitted page.
"""

from contextlib import redirect_stdout
from io import StringIO
import sys

from adaptive_walsh import cuts, data
import image_walsh
import orbit_six


def schedule(k, words):
    """A retained page has no strictly decreasing page move in this search."""
    pages, moves = orbit_six._pages(orbit_six._actions(k, words))
    print(f"6/{k} page descent: kept {len(pages)} of 256 with {len(moves)} moves",
          flush=True)
    return pages, moves


def render(k, moves, pages, completed):
    """Check every page with dispatch, including the skipped ones."""
    actions = ",\n  ".join(moves)
    return f"""
open GraphCutSpan.Fixed
private def pageSteps : List (Symmetry.PageMove 6 24 8) := [
  {actions}]
private theorem step_ok : pageSteps.all (Symmetry.PageMove.valid {k} layout scheme) = true :=
  by kernel_check_true

private def checkPage := Symmetry.dispatch pageSteps (
  LocalDoubleCut.Six.Page.stackedTest grid4.rotate columns layout scheme lastPlan
    pagePrices pivots guard address)

{pages}

private theorem fullSafe : Pivot.Spaces.Safe 6 {k} (Symmetry.addressGate 6 scheme) :=
  LocalDoubleCut.Six.Page.safe_by_descent (rot:=grid4.rotate) layout4.rotate patterns6
    columns layout scheme lastPlan pagePrices pivots guard address
    columns_ok routes_ok order split_ok inverse (by kernel_check_true)
    (Star.rejects (Archive.dims6 {k} (by decide) (by decide)) patterns6 plan pool
      (by decide +kernel) (Star.Pool.of_fast star_ok) valid 66)
    guard_ok pageSteps step_ok
    {completed}

"""


def plan(lines):
    """Prioritize the keys printed by the Lean queue. No price search runs here."""
    rows, _ = data()
    costs = []
    for line in lines:
        rank, k = map(int, line.split("/"))
        if rank != 6:
            continue
        _, basis, masks = rows[rank, k]
        n = len(masks)
        if n not in (66, 67):
            raise ValueError(f"expected 66 or 67 images for 6/{k}")
        with redirect_stdout(StringIO()):
            pages, moves = schedule(k, cuts(basis)) if n == 67 else ([], [])
            omitted = image_walsh.schedule(6, k, n)
        triples = sum(p not in omitted for p in range(51, 66))
        costs.append((len(pages), triples, n - len(omitted), k, len(moves)))
    return sorted(costs)


if __name__ == "__main__":
    jobs = plan(sys.stdin)
    print("key\tpages\ttriples\timages\tpage_moves")
    for pages, triples, count, k, moves in jobs:
        print(f"6/{k}\t{pages}\t{triples}\t{count}\t{moves}")
