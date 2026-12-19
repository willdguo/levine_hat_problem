"""Check a four-dimensional image in pages of 65,536 lifts.

A page fixes the high bits of the four lifts. Each low part has four
free bits. The chart checker verifies the permutation, the proposed
prices, and coverage of every page. Run with 5/3307 from the upper project.
"""
from argparse import ArgumentParser
from itertools import combinations

import numpy as np

from adaptive_walsh import OUT, caps, choose, cuts, data, packed, tables
from bundle_walsh import route, routes
from pivot_walsh import plan_tree
from pivot_intervals import combine, ranges

HEADER = "import Levine.ChartWalshPageChoice\n"
GUARDED = "import Levine.ChartWalshPageEither\nimport Levine.PolarBatchData\n"


def rearrange(r):
    actual = list(range(4*r))
    wanted = [j*r+t for a,b in ((0,4),(4,r)) for j in range(4) for t in range(a,b)]
    moves = []
    for i,t in enumerate(wanted):
        j = actual.index(t)
        if i != j:
            moves.extend([(i,j),(j,i),(i,j)])
            actual[i],actual[j] = actual[j],actual[i]
    assert actual == wanted
    return str(moves)


def choose_page(prices, r, y, exceptions=None, lookup=None):
    i = np.arange(1 << 16,dtype=np.int32)
    cells = [0]
    for j in range(4):
        high = ((y >> ((r-4)*j)) & ((1 << (r-4))-1)) << 4
        value = (1 << j) + 16 * (high + ((i >> (4*j)) & 15))
        cells += [a ^ value for a in cells]
    score = np.broadcast_to(prices[0], (len(i),prices.shape[1])).copy()
    for a in cells[1:]:
        score += prices[a]
    left = score >= 0
    if exceptions is not None:
        # A location is only a hint. Lean recovers the full address and
        # checks the mask there, independently of this dictionary.
        hit = left.any(axis=1)
        for x in np.flatnonzero(~hit):
            dual = tuple(int(a[x]) for a in cells[1:])
            lookup.append((y, int(x), exceptions[dual]))
        left = left[hit]
    keep = []
    while len(left):
        t = int(left.sum(axis=0).argmax())
        if not left[:,t].any():
            raise ValueError(f"unpaid lift in page {y}")
        keep.append(t)
        left = left[~left[:,t]]
    return keep


def segments(name, check, groups):
    proof = []
    result = []
    for i,j in groups:
        proof.append(f"{name}{i}")
        result.append(f"private theorem {name}{i} : Segment {check} {i} {j} :=\n"
                      f"  @segment _ {i} {j-i} (by kernel_check_true)")
    return "\n".join(result), combine(proof)


def emit(rows, weights, r, k, out=OUT, guarded=False):
    if r not in (5,6):
        raise ValueError("expected rank five or six")
    cost, bs, masks = rows[r,k]
    weights = weights[weights.sum(axis=1) * (16 << (r+4)) <= (1 << 27)]
    raw = cuts(bs)
    top = caps(raw,weights)
    exceptions = {} if guarded else None
    def missing(dual):
        exceptions.setdefault(dual, len(exceptions))
    ids = choose(top,weights,masks,missing if guarded else None) or [0]
    evidence = ""
    if guarded:
        import batch_polar
        evidence = batch_polar.produce(r, k, list(map(int,raw)), list(exceptions))
    selected = np.ascontiguousarray(top[:,ids])
    code = plan_tree(selected,weights[ids],[m for m in masks if m != 65535], exceptions)
    hints = ",\n  ".join(packed(code[i:i+256],32) for i in range(0,len(code),256))
    certs = ",\n  ".join(f"⟨{packed(weights[j],16)}, {packed(top[:,j],32)}⟩" for j in ids)
    q = 4*(r-4)
    labels = [1,2,4,8]
    _,spectrum = tables(selected,weights[ids])
    prices = spectrum[len(top):]
    lookup = []
    choices = [choose_page(prices,r,y,exceptions,lookup) for y in range(1 << q)]
    bank = "\n".join(f"  | {j} => {v}" for j,v in enumerate(choices))
    small = "\n".join(f"  | {list(v)} => {route(4,v)}" for n in range(5)
                      for v in combinations(range(4),n))
    name = f"Pivot{r}_{k}"
    print(name,len(ids),len(code),len(lookup),sum(map(len,choices)),flush=True)
    checker = f"Pages.test {r} {q} grid4.rotate layout scheme plan prices"
    price_proof = f"""private theorem full : Pages.Pays {r} plan 66 :=
  Pages.pays (rot:=grid4.rotate) layout4.rotate layout scheme plan prices order split_ok"""
    apply_proof = "Pages.checked_of_pages"
    guard_proof = "(by intro n i j _ _ _ _ a b _ h; contradiction)"
    dummy = "private def guard (_ _ : ℕ) := false\n"
    if guarded:
        checker = f"Pages.checkOrGuard {r} {q} grid4.rotate layout scheme plan prices guard address"
        cases = "\n".join(f"  | {y}, {x} => {i}" for y,x,i in lookup)
        if cases:
            evidence += f"private def address : ℕ → ℕ → ℕ\n{cases}\n  | _, _ => 0\n\n"
        else:
            evidence += "private def address (_ _ : ℕ) := 0\n\n"
        price_proof = f"""private theorem inverse : layout.invertible = true := by kernel_check_true

private theorem full : Pages.Covered {r} plan guard 66 :=
  Pages.covered (rot:=grid4.rotate) layout4.rotate patterns{r} layout scheme plan prices guard
    address order split_ok rfl inverse"""
        apply_proof = "Pages.checked_of_cover"
        guard_proof = "guard_ok"
        dummy = ""
    rot = f"grid{r}.rotate" if r==5 else "rotation6"
    rotok = "layout5.rotate" if r==5 else "rotation6_ok"
    text = (GUARDED if guarded else HEADER) + f"""import Levine.ChartWalshRotation
import Levine.ChartWalshIntervals
import Levine.Quotient.Archive.Dims{r}

namespace Levine.ChartWalshPrice.{name}

open Adaptive SpaceCensus LocalDoubleCut.Grid GraphCutSpan.Kernel
open Pivot.Parallel.Bundle ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨{cost}, [
  {certs}]⟩

private def hints : Guide := #[
  {hints}]

private theorem valid : fastValid {r} {k} plan = true := by kernel_check_true

private def scheme : Scheme {4*r} := {routes(r,labels)}

private def localRoute : List ℕ → Route 16
{small}
  | _ => ⟨[], []⟩

private def layout : Pages.Layout {4*r} 16 := ⟨{rearrange(r)}, localRoute⟩

private theorem order : scheme.valid {r} 66 = true := by kernel_check_true
private theorem split_ok : Pages.valid {r} 4 {q} layout scheme = true := by kernel_check_true

private def prices : ℕ → List ℕ
{bank}
  | _ => []

{evidence}private def checkPage := {checker}

"""
    page_parts, all_pages = segments("page", "checkPage", [(j,j+1) for j in range(1 << q)])
    groups = [(i,min(j,66)) for i,j in ranges(text,1150) if i<66]
    proper_parts, all_proper = segments("part","checkImage",groups)
    text += page_parts + f"""

{price_proof}
    {all_pages}

{dummy}private def smaller (_ : FourSubspaces.Index) : Option (Sparse.Entry 16) := none
private def checkImage := atIndex (Sparse.test {rot} plan guard hints smaller)

{proper_parts}

private theorem proper (p : FourSubspaces.Index) (hp : p.val < 66) :
    Sparse.test {rot} plan guard hints smaller p = true := by
  have h : Segment checkImage 0 66 := {all_proper}
  simpa only [checkImage, atIndex, dif_pos p.isLt] using h p.val (Nat.zero_le _) hp

theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k}) :=
  {apply_proof} (Archive.dims{r} {k} (by decide) (by decide))
    patterns{r} plan guard hints valid
    {guard_proof}
    (rot:={rot}) {rotok} smaller proper full

end Levine.ChartWalshPrice.{name}
"""
    (out/(name+".lean")).write_text(text)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("keys",nargs="+",metavar="rank/index")
    parser.add_argument("--guarded",action="store_true")
    args = parser.parse_args()
    rows,weights = data()
    for key in args.keys:
        emit(rows,weights,*map(int,key.split("/")),guarded=args.guarded)
