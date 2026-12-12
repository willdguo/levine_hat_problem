"""Construct a signing and path certificates for systematic cut matrices."""
from collections import deque
from random import Random


def forest(rows):
    d = len(rows)
    edges = [(t, v) for t, row in enumerate(rows) for v in range(15) if row >> v & 1]
    rng = Random(0)
    for _ in range(1000):
        paths = {}
        tree = set()
        pending = list(range(d+15))
        rng.shuffle(pending)
        for root in pending:
            if root in paths:
                continue
            paths[root] = []
            todo = deque([root])
            while todo:
                a = todo.popleft()
                for t, v in edges:
                    if a not in (t, v+d):
                        continue
                    b = t + v + d - a
                    if b in paths:
                        continue
                    paths[b] = [(t, v)] + paths[a]
                    tree.add((t, v))
                    todo.append(b)
        cycles = {}
        for t, v in edges:
            if (t, v) in tree:
                continue
            left, right = paths[t][:], paths[v+d][:]
            while left and right and left[-1] == right[-1]:
                left.pop()
                right.pop()
            loop = [(t,v)] + right + left[::-1]
            rs, cs = zip(*loop[::2])
            if any((i, j) in edges and (i, j) not in loop for i in rs for j in cs):
                break
            cycles[t, v] = (rs, cs)
        else:
            a = [sum(1 << t for t, j in edges if j == v) for v in range(15)]
            n = [sum(1 << t for (t, j), (rs, _) in cycles.items()
                     if j == v and len(rs) % 2) for v in range(15)]
            return a, n, [paths[i] for i in range(d+15)], cycles
    raise ValueError("No induced fundamental cycle basis found")

def vec(xs):
    return "![" + ", ".join(map(str, xs)) + "]"


def signing(i, rows, name="Sixteen"):
    a, n, paths, cycles = forest(rows)
    d, k = len(rows), len(cycles)
    links = {}
    for p in paths:
        for t, v in p:
            if (t, v) not in links:
                links[t, v] = f"e{t}_{v}"
    def path(p):
        return "[" + ", ".join(links[e] for e in p) + "]"
    data = [f"private def {name} : Support mat := link mat {t} {v} (by decide +kernel)"
            for (t, v), name in links.items()]
    for j, (rs, cs) in enumerate(cycles.values()):
        data.append(f"""private def q{j} : Cycle mat where
  size := {len(rs)}
  row := ⟨{vec(rs)}, by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ {vec(cs)}
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel
""")
    qs = vec(f"q{j}" for j in range(k)) if k else "Fin.elim0"
    branch = "[]"
    for j, (t, v) in enumerate(cycles):
        branch = f"if t == {t} && v == {v} then [{j}] else {branch}"
    lines = "\n".join(data)
    return f"""import Levine.GradientSigning
import Levine.RankSeven{name}.Orbits

namespace Levine.RankSeven.{name}.Sign{i}

open Anchor CutSpace QuotientBridge GradientSigning GraphicGradient
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def form : PhysicalBasis.Form {d} := (forms {i}).form
def a := GradientSigning.columns {vec(a)}
def n := GradientSigning.columns {vec(n)}
private def mat := binary form

{lines}
private def cycles : Fin {k} → Cycle mat := {qs}
private def p : Fin {d} → List (Support mat) := {vec(map(path, paths[:d]))}
private def c : Fin 15 → List (Support mat) := {vec(map(path, paths[d:]))}
private def split (t : Fin {d}) (v : Fin 15) : List (Fin {k}) :=
  {branch}

private theorem allPaths : Verified cycles p c split := by
  unfold Verified
  decide +kernel

theorem signed : Certified (binary form) a n := by
  refine ⟨?_, {k}, cycles, spans cycles p c split allPaths, ?_⟩
  · decide +kernel
  · decide +kernel

end Levine.RankSeven.{name}.Sign{i}
"""


if __name__ == "__main__":
    from rank_seven_orbits import classify, OUT
    for i, (_, rows) in enumerate(classify()[1]):
        (OUT / f"Sign{i}.lean").write_text(signing(i, rows))
