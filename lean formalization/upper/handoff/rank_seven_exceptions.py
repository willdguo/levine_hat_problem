"""Deterministic witness search for the proper images of archive row 16.

The output contains the unpaid slot indices, proposed four-row minors,
and exact masks requiring a separate proof. Lean recomputes all tests,
so errors or collisions in this program cannot discharge a graph.
"""
from collections import defaultdict
from itertools import combinations
import random
import re
from rank_seven_thirteen import ROOT, tree, pack, walsh
from rank_seven_sixteen import OUT, words, table


def constants():
    raw = (ROOT / "FourSubspaceData.lean").read_text()
    masks = list(map(int, re.findall(r"\d+", raw.split("def masks")[1].split("#[")[1].split("]")[0])))
    raw = (ROOT / "GraphicMinorForbidden.lean").read_text()
    roster = [int(x, 16) for x in re.findall("0x[0-9a-f]+", raw.split("def roster")[1].split("def examples")[0])]
    assert len(masks) == 67 and len(roster) == 25
    return masks, roster


def directions(mask):
    values = [sum(((s & a).bit_count() & 1) << s for s in range(16)) & mask for a in range(16)]
    return list(reversed(dict.fromkeys(reversed(values))))


def scores(gs):
    levels = []
    for g in gs:
        f = walsh(g)
        for j in range(10,3,-1):
            n = 1 << j
            f = [min(x, y) for x, y in zip(f[:n], f[n:2*n])] + f
        levels.append([0]*16 + f)
    return [pack([x + 2**18 for x in row],32) for row in zip(*levels)]


def exceptions(mask, values):
    """The slot order matches LiftBatch.join, with the first direction outermost."""
    cs = directions(mask)
    ss = [s for s in range(1,16) if mask >> s & 1]
    shifts = [[(a >> s) & 1 for s in ss] for a in cs]
    ones = 1 + (1 << 32) + (1 << 64)
    start = values[2048] + ((1 << 31) - (len(ss)+1)*(1 << 18))*ones
    guard = (1 << 31)*ones
    def visit(w, xs, ix):
        if (start + sum(values[w+x] for x in xs)) & guard:
            return
        if w == 2048:
            yield ix, xs
            return
        for digit, step in enumerate(shifts):
            yield from visit(2*w, [x+w*b for x,b in zip(xs,step)], ix*len(cs)+digit)
    yield from visit(16,ss,0)


def normal(z):
    x = 1
    for j in range(11):
        size = 1 << j
        upper = x ^ ((1 << size)-1) if z >> j & 1 else x
        x |= upper << size
    return x


def basis(zs):
    """A basis for the simultaneous kernel of the proposed frequencies."""
    rows = [1 << i for i in range(11)]
    for z in zs:
        hit = [x for x in rows if (x&z).bit_count() & 1]
        if not hit:
            continue
        rows = [x ^ hit[0] if x in hit else x for x in rows if x != hit[0]]
    return rows


def witness(cuts, zs, allowed, orders):
    base = basis(zs)
    r = len(base)
    for order in orders:
        rows = base[:]
        pivots = []
        for e in order:
            pivot = next((x for x in rows[len(pivots):] if cuts[x]>>e & 1), None)
            if pivot is None:
                continue
            rows.remove(pivot)
            rows = [x ^ pivot if cuts[x] >> e & 1 else x for x in rows]
            rows.insert(len(pivots), pivot)
            pivots.append(e)
            if len(pivots) == r:
                break
        assert len(pivots) == r
        columns = [sum(((cuts[x]>>e)&1) << i for i,x in enumerate(rows)) for e in range(15)]
        for sel in combinations(range(r),4):
            support = 0
            for c in columns:
                support |= 1 << (((c>>sel[0]) & 1) + ((c>>sel[1] & 1)<<1)
                    + ((c>>sel[2] & 1)<<2) + ((c>>sel[3] & 1)<<3))
            if not allowed[support]:
                indices = list(sel) + [j for j in range(r) if j not in sel]
                low = pack([rows[i] for i in sel],11)
                high = pack([pivots[i] for i in indices],4)
                return (low + (high << 44)) << 1
    return None


P = 2305843009213693951
Q = 2305843009213693921
R = 2305843009213693907


def proposal_table(items):
    """Place one proposal per slot. The keys need not be trusted on replay."""
    n = 1 << (max(16, len(items)*5//4)-1).bit_length()
    while True:
        bins = n//4
        entries = [0]*n
        seeds = [0]*bins
        used = set()
        groups = defaultdict(list)
        for key in items:
            groups[(key%P)%bins].append(key)
        for bucket, keys in sorted(groups.items(), key=lambda t: -len(t[1])):
            for seed in range(512):
                indices = [(k%Q + seed*(1 + k%R%(n-1)))%n for k in keys]
                if len(set(indices)) == len(keys) and not used.intersection(indices):
                    used.update(indices)
                    seeds[bucket] = seed
                    for i,k in zip(indices,keys):
                        entries[i] = items[k]
                    break
            else:
                break
        else:
            return seeds, entries
        n *= 2
        if n > 65536:
            raise ValueError("cannot place proposals")


def generate(p, mask, cuts, values, allowed, orders):
    cs = directions(mask)
    d = len(cs).bit_length()-1
    depth = {2:2,3:3}[d]
    width = len(cs)**(7-depth)
    positions = [[] for _ in range(len(cs)**depth)]
    items = {}
    residual = []
    normals = {}
    for ix,zs in exceptions(mask,values):
        a,b = divmod(ix,width)
        positions[a].append(b)
        cut_mask = (1<<2048)-1
        for z in zs:
            if z not in normals:
                normals[z] = normal(z)
            cut_mask &= normals[z]
        cert = witness(cuts,zs,allowed,orders)
        if cert is None:
            cert = 2*len(residual)+1
            residual.append(cut_mask)
        assert cut_mask not in items
        items[cut_mask] = cert
    if not items:
        return None
    seeds,entries = proposal_table(items)
    print(f"image {p}  exceptions {len(items)}  remaining {len(residual)}  slots {len(entries)}", flush=True)
    return depth, positions, seeds, entries, residual


def search():
    masks, roster = constants()
    allowed = [False]*65536
    for mask in roster:
        s = mask
        while s:
            allowed[s] = True
            s = (s-1) & mask
    rng = random.Random(4401)
    orders = [list(range(15))] + [rng.sample(range(15),15) for _ in range(20)]
    cuts = words()
    values = scores(table(cuts)[1][:3])
    for p in range(16,66):
        data = generate(p,masks[p],cuts,values,allowed,orders)
        if data is not None:
            yield p,data


def index_tree(xs):
    if len(xs) == 1:
        return f"(.leaf {xs[0]})"
    mid = len(xs)//2
    return f"(.fork {mid.bit_length()-1}\n{index_tree(xs[:mid])}\n{index_tree(xs[mid:])})"


def emit(p, data):
    depth, positions, seeds, entries, residual = data
    count = 11 - depth
    masks = ",\n    ".join(map(hex,residual))
    (OUT / f"Page{p}.lean").write_text(f"""import Levine.RankSevenSixteen.Page

namespace Levine.RankSeven.Sixteen
open SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def positions : CensusTable.Tree (List ℕ) :=
{index_tree(positions)}

private def proposals : CensusTable.Tree ℕ :=
{tree(entries,96)}

def page{p} : Page where
  positions := positions
  bins := {len(seeds)}
  seeds := {hex(pack(seeds,16))}
  size := {len(entries)}
  entries := proposals
  remaining := [{masks}]

end Levine.RankSeven.Sixteen
""")
    (OUT / f"Numeric{p}.lean").write_text(f"""import Levine.RankSevenSixteen.Page{p}

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem numeric{p} : page{p}.numeric {p} {depth} = true := by kernel_check_true

end Levine.RankSeven.Sixteen
""")
    residual_proof(p, depth)


def conjunction(names):
    acc = 'rfl'
    for name in reversed(names):
        acc = f"⟨{name}, {acc}⟩"
    return acc


def residual_proof(p, depth, out=OUT):
    count = 11 - depth
    extra = ""
    if depth == 3:
        extra = "\nimport Levine.RankSevenSixteen.Quick"
        outer = directions(constants()[0][p])
        predicates = f"(Exceptions.residual {p} (page{p}.exceptional {p}) (atLeaf {p} (page{p}.quick {count})) 4)"
        splits = []
        for i,a in enumerate(outer):
            for j,b in enumerate(outer):
                splits.append(f"""private theorem leaf{i}_{j} : Exceptions.blocks {p} {predicates} 1 [{b},{a}] = true := by
  kernel_check_true""")
            proof = conjunction([f"leaf{i}_{j}" for j in range(len(outer))])
            splits.append(f"""private theorem step{i} : Exceptions.blocks {p} {predicates} 2 [{a}] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact {proof}""")
        slices = "\n\n".join(splits)
        combine = conjunction([f"step{i}" for i in range(len(outer))])
        proof = f"""open LiftBatch ChartWalsh

private theorem directions : choices {p} = {outer} := by decide +kernel

{slices}

theorem residual{p} : page{p}.residual {p} {count} {depth} = true := by
  apply Page.from_blocks
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact {combine}"""
    else:
        proof = f"theorem residual{p} : page{p}.residual {p} {count} {depth} = true := by kernel_check_true"
    source = f"""import Levine.RankSevenSixteen.Page{p}{extra}

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

{proof}

end Levine.RankSeven.Sixteen
"""
    (out / f"Residual{p}.lean").write_text(source.replace("Sixteen",out.name.removeprefix("RankSeven")))


def full_proofs():
    labels = directions(constants()[0][66])
    assert len(labels) == 16
    for src in (ROOT / "RankSevenThirteen").glob("Full*.lean"):
        txt = src.read_text().replace("RankSevenThirteen","RankSevenSixteen")
        txt = txt.replace("RankSeven.Thirteen","RankSeven.Sixteen").replace("prices 66", "(prices true) 66")
        def split_slice(match):
            i = int(match[1])
            a = labels[i]
            assert a == int(match[2])
            parts = "\n\n".join(f"""private theorem part{i}_{j} :
    LiftBatch.part (prices true) 66 {a} {v} = true := by kernel_check_true""" for j,v in enumerate(labels))
            terms = conjunction([f"part{i}_{j}" for j in range(16)])
            return f"""{parts}

theorem full{i} : LiftBatch.slice (prices true) 66 {a} = true := by
  rw [LiftBatch.slice, show ChartWalsh.choices 66 = {labels} by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact {terms}"""
        txt = re.sub(r"theorem full(\d+) : LiftBatch.slice \(prices true\) 66 (\d+) = true := by kernel_check_true",split_slice,txt)
        (OUT / src.name).write_text(txt)


def assemble(pages, out=OUT):
    def write(name, source):
        if out.name == "RankSevenTwo":
            source = (source.replace("Sixteen", "Two").replace("7 16","7 2")
                      .replace("= 194 :=", "= 77 :=").replace("intro p _ m ok","intro p m ok"))
        (out / f"{name}.lean").write_text(source)

    imports = "\n".join(f"import Levine.RankSevenSixteen.Page{p}" for p in pages)
    routes = "\n".join(f"  | {p} => some (page{p}, {11-pages[p]})" for p in pages)
    residuals = ", ".join(f"page{p}.remaining" for p in pages)
    write("Route", f"""{imports}
import Levine.RankSevenSixteen.Reduction

namespace Levine.RankSeven.Sixteen
open Anchor CutSpace QuotientBridge FiniteGame PhysicalCutMasks SpaceCensus

def route (p : FourSubspaces.Index) : Option (Page × ℕ) :=
  match p.val with
{routes}
  | _ => none

def other (p : FourSubspaces.Index) (m : ℕ) : Bool :=
  match route p with
  | none => false
  | some (q,count) => q.check count m

def left : List ℕ := [{residuals}].flatten

theorem count : left.length = 194 := by decide +kernel

def Required : Prop :=
  ∀ m ∈ left, ∀ {{n : ℕ}} (i j : Point → Fin n), (∀ v, i v ≠ j v) → ArchivePhysical.IsOdd i j →
    LinearMap.range (projected i j) = decode (Archive.basis 7 16) →
    Represents 7 16 m i j →
    ∀ f : Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f → VisibleCensus.Listed i j

set_option maxHeartbeats 0
set_option maxRecDepth 65536

private theorem includes (p : FourSubspaces.Index) (q : Page) (n : ℕ)
    (h : route p = some (q,n)) : q.remaining ⊆ left := by
  apply List.subset_of_mem_flatten
  unfold route at h
  split at h <;> cases h <;> simp only [List.mem_cons, List.not_mem_nil] <;> tauto

theorem residual_of_required (h : Required) : Residual other := by
  intro p _ m ok n i j distinct odd image rep f high
  unfold other at ok
  cases eq : route p with
  | none => simp [eq] at ok
  | some pair =>
    obtain ⟨q,d⟩ := pair
    rw [eq] at ok
    have mem := q.mem_of_check rep image d ok
    exact h m (includes p q d eq mem) i j distinct odd image rep f high

end Levine.RankSeven.Sixteen
""".replace("  apply List.subset_of_mem_flatten", "  intro m hm\n  refine List.mem_flatten.mpr ⟨q.remaining, ?_, hm⟩"))
    ordinary = []
    cases = []
    imports = []
    for p in range(66):
        if p in pages:
            imports.extend([f"import Levine.RankSevenSixteen.Numeric{p}",
                            f"import Levine.RankSevenSixteen.Residual{p}"])
            depth = pages[p]
            cases.append(f"  · exact page{p}.verified {p} {11-depth} {depth} (by decide) numeric{p} residual{p}")
        else:
            if p < 51:
                test = "by kernel_check_true"
            else:
                test = f"covered_of_planes (prices false) {p} (by kernel_check_true)"
            ordinary.append(f"theorem plain{p} : covered (prices false) {p} = true := {test}")
            cases.append(f"  · exact hybrid_of_covered _ _ _ plain{p}")
    header = """namespace Levine.RankSeven.Sixteen
open LiftBatch ChartWalsh

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
"""
    write("Plain", """import Levine.RankSevenSixteen.Bank
import Levine.RankSevenLiftBatch.Fast

""" + header + "\n" + "\n\n".join(ordinary) + "\n\nend Levine.RankSeven.Sixteen\n")
    write("Proper", "\n".join(imports) + """
import Levine.RankSevenSixteen.Route
import Levine.RankSevenSixteen.Plain

""" + header + """
private theorem hybrid_of_covered (bank : PriceBank) (p : FourSubspaces.Index) (f : ℕ → Bool)
    (h : covered bank p = true) : hybrid bank p f = true := by
  suffices aux : ∀ n path, visit p (paid bank p) n path = true →
      visit p (Exceptions.accept bank p (atLeaf p f)) n path = true from aux 7 [] h
  intro n
  induction n with
  | zero =>
    intro path ok
    exact Bool.or_eq_true_iff.mpr (.inl ok)
  | succ n ih =>
    intro path ok
    rw [visit, Bool.or_eq_true] at ok ⊢
    exact ok.imp (fun a => Bool.or_eq_true_iff.mpr (.inl a))
      (fun b => List.all_eq_true.mpr fun a ha => ih _ (List.all_eq_true.mp b a ha))

private theorem atIndex (i : Fin 66) :
    hybrid (prices false) ⟨i.val, by omega⟩ (other ⟨i.val, by omega⟩) = true := by
  fin_cases i
""" + "\n".join(cases) + """

theorem proper (p : FourSubspaces.Index) (small : p.val < 66) :
    hybrid (prices false) p (other p) = true := atIndex ⟨p.val,small⟩

end Levine.RankSeven.Sixteen
""")
    if out == OUT:
        full_proofs()


if __name__ == "__main__":
    pages = {}
    for p,data in search():
        emit(p,data)
        pages[p] = data[0]
    assemble(pages)
