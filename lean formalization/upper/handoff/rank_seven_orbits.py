"""Group the retained row 16 masks by linear changes of labels.

A move sends a representative edge index to the corresponding position
in a physical mask. Lean tests invertibility and checks the transported
basis directly on the supplied mask.
"""
from itertools import combinations, permutations
import re
from rank_seven_thirteen import span, pack
from rank_seven_sixteen import OUT, words


def retained(out=OUT):
    pages = sorted(out.glob("Page[0-9]*.lean"))
    return [int(m,16) for page in pages for m in re.findall("0x[0-9a-f]+",page.read_text().split("remaining :=")[1])]


def move(p, x):
    return sum(1<<j for i,j in enumerate(p) if (x >> i) & 1)


def stabilizer(cuts):
    full = set(cuts)
    for images in permutations(range(1,16),4):
        labels = span(images)[1:]
        if 0 in labels:
            continue
        p = [v-1 for v in labels]
        if all(move(p, cuts[1<<i]) in full for i in range(11)):
            yield p


def reduce_rows(rows, pivots):
    rows = list(rows)
    for a,e in enumerate(pivots):
        i = next((t for t in range(a,len(rows)) if (rows[t]>>e) & 1), None)
        if i is None:
            return None
        rows[a],rows[i] = rows[i],rows[a]
        x = rows[a]
        for j,y in enumerate(rows):
            if j != a and y>>e & 1:
                rows[j] ^= x
    return rows


def systematic(cuts, m):
    known = {0}
    base = []
    for i,x in enumerate(cuts):
        if m>>i & 1 and x not in known:
            base.append(x)
            known |= {z^x for z in known}
    assert len(known) == m.bit_count()
    best = None
    for pivots in combinations(range(15),len(base)):
        rows = reduce_rows(base,pivots)
        if rows is None:
            continue
        score = (sum(x.bit_count() for x in rows), max(x.bit_count() for x in rows))
        if best is None or score < best[0]:
            best = score,pivots,rows
    return best[1:]


def classify(out=OUT, chart=words, sizes=(194,48,10)):
    cuts = chart()
    index = {x:i for i,x in enumerate(cuts)}
    ms = retained(out)
    assert len(ms) == len(set(ms)) == sizes[0]
    group = list(stabilizer(cuts))
    assert len(group) == sizes[1]
    labels = {}
    bases = []
    for m in ms:
        if m in labels:
            continue
        pivots,rows = systematic(cuts,m)
        k = len(bases)
        bases.append((pivots,rows))
        for j,p in enumerate(group):
            addresses = [index[move(p,t)] for t in rows]
            target = sum(1<<x for x in span(addresses))
            if target in ms and target not in labels:
                labels[target] = (k,j,pack(addresses,11))
        print("case",k,"rank",len(rows),"masks",sum(a[0] == k for a in labels.values()),
              "cycles",sum(t.bit_count() for t in rows)-len(rows)-14,flush=True)
    assert len(bases) == sizes[2]
    return group,bases,[labels[m] for m in ms]


def vector(items):
    return "![" + ", ".join(map(str, items)) + "]"


def emit(group,bases,labels,out=OUT,name="Sixteen"):
    moves = ",\n  ".join(vector(p) for p in group)
    forms = ",\n  ".join(f"⟨{len(rows)}, ⟨{vector(pivs)}, {vector(rows)}⟩⟩" for pivs,rows in bases)
    records = ",\n  ".join(f"({a},{b},{hex(v)})" for a,b,v in labels)
    (out / "Orbits.lean").write_text(f"""import Levine.PhysicalBasisMove
import Levine.RankSeven{name}.Route

namespace Levine.RankSeven.{name}
open PhysicalBasis

structure Case where
  dim : ℕ
  form : Form dim

def forms : Fin {len(bases)} → Case := ![
  {forms}]

def moves : Fin {len(group)} → Move := ![
  {moves}]

def records : List (Fin {len(bases)} × Fin {len(group)} × ℕ) := [
  {records}]

end Levine.RankSeven.{name}
""")


if __name__ == "__main__":
    emit(*classify())
