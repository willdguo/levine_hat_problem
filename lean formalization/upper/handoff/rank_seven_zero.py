"""Generate certificates for row 0 using the five weighted prices.

The signed checks and Walsh transforms run in Lean. The generators use
only integer arithmetic and the quotient data stored with this project.
"""
from ast import literal_eval
from rank_seven_thirteen import ROOT, cache, pack
from rank_seven_sixteen import words
from rank_seven_four import bank, charge_proofs, lifts


OUT = ROOT / "RankSevenZero"
NS = "Levine.RankSeven.Zero"
SLOTS = [0, 1, 3, 7, 11, 12, 13, 14, 0]


def project(c):
    return sum(((c >> e) & 1) << i for i, e in enumerate(SLOTS))


def tables():
    cuts = words(0, 412)
    src = (OUT / "Restrictions.lean").read_text()
    def data(name):
        expr = src.split("def " + name + " : ")[1].split(":= ")[1].split("\n\n")[0]
        return literal_eval(expr.replace("!", ""))
    flags, weights, edges = map(data, ("prices", "weights", "edges"))
    units = [10, 8, 8, 8, 0]
    charges, gains = [], []
    for j, (pairs, w) in enumerate(zip(flags, weights, strict=True)):
        b = [sum(y for y, a in zip(w, cuts[1:16]) if (a >> i) & 1) for i in range(15)]
        assert b == edges[j]
        marked = set(pairs)
        for _, y in pairs:
            for a in cuts[:16]:
                if project(a) == y:
                    assert all(b[i] >= units[j] for i in range(15) if a >> i & 1)
        def score(c):
            p = project(c)
            if (p, 0) in marked:
                return 0
            return max(sum(b[i] for i in range(15) if (c & a) >> i & 1)
                       - 2*units[j]*((p, project(a)) in marked) for a in cuts[:16])
        caps = [score(c) for c in cuts]
        assert 0 <= min(caps) and max(caps) < 256
        charges.append(caps)
        gains.append([16*sum(w)-5*v for v in caps])
    return charges, gains


def values(charges, gains):
    packed = ",\n  ".join(hex(pack(row, 8)) for row in charges)
    bases = [g[0] for g in gains]
    (OUT / "Values.lean").write_text(f"""import Levine.RankSevenZero.Bank
import Levine.ChartWalshCache

namespace {NS}

scoped instance (n : ℕ) : OfNat (Quotient.Table 0) n := ⟨(n : ℤ)⟩
scoped instance : Neg (Quotient.Table 0) := ⟨Int.neg⟩

private def packedCharges : Fin 5 → ℕ := ![
  {packed}]

def amount (j : Fin 7) (x : ℕ) : ℕ :=
  (packedCharges ⟨j.val%5, Nat.mod_lt _ (by decide)⟩ >>> (8*x)) % 256

def base (j : Fin 7) : ℤ := !{bases} ⟨j.val%5, Nat.mod_lt _ (by decide)⟩
def gain (j : Fin 7) (x : ℕ) : ℤ := base j - 5 * (amount j x : ℤ)

end {NS}
""")
    for j, g in enumerate(gains):
        cache(j, g, OUT)


def main():
    charges, gains = tables()
    bank(gains, OUT, NS)
    values(charges, gains)
    lifts(OUT, NS)
    charge_proofs(OUT, NS)
    for m in ("Digits", "Checked"):
        src = (ROOT / "RankSevenFour" / f"{m}.lean").read_text()
        src = (src.replace("RankSevenFour", "RankSevenZero")
               .replace("RankSeven.Fourth", "RankSeven.Zero")
               .replace("basis 7 4", "basis 7 0")
               .replace("dims7 4", "dims7 0").replace("(k:=4)", "(k:=0)"))
        (OUT / f"{m}.lean").write_text(src)


if __name__ == "__main__":
    main()
