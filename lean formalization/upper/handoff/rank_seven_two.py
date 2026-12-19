"""Certificates for quotient 2 of rank seven.

Run from upper with NumPy. The first stage uses the same Walsh model
as row 16. Both the proper and full projections may now have exceptions.
"""
import random
import numpy as np
from rank_seven_thirteen import ROOT, pack, walsh, tree
import rank_seven_sixteen as template
import rank_seven_exceptions as minor

OUT = ROOT / "RankSevenTwo"
WEIGHTS = [[5,4,5,0,1,4,1,1,4,5,0,5,4,1,0], template.WEIGHTS[1]]


def words():
    return template.words(2,426)


def copy_body(name):
    s = (template.OUT / f"{name}.lean").read_text()
    return (s.replace("RankSevenSixteen","RankSevenTwo").replace("RankSeven.Sixteen","RankSeven.Two")
            .replace("7 16","7 2").replace("(k:=16)","(k:=2)").replace("dims7 16","dims7 2"))


def prepare():
    template.generate(2,"Two",OUT,WEIGHTS,426)
    for name in ("Digits","Model"):
        (OUT / f"{name}.lean").write_text(copy_body(name))
    red = copy_body("Reduction")
    red = red.replace("in a proper syndrome image","in any syndrome image")
    red = red.replace("∀ p : FourSubspaces.Index, p.val < 66 → ∀ m","∀ p : FourSubspaces.Index, ∀ m")
    red = red.replace("full : covered (prices true) 66", "full : hybrid (prices true) 66 (other 66)")
    red = red.replace("residual p small m", "residual p m")
    red = red[:red.index("    obtain ⟨a,paid⟩ := gain_on")] + """    rcases gain_or_mask (k:=2) i j (prices true) (fun a => gain (lane true a)) _ (reads true) (cache true)
        66 (other 66) cover hp full with ⟨a,paid⟩ | ⟨m,rep,tested⟩
    · exact (rejects i j distinct odd image true minimum a paid f high).elim
    · exact residual 66 m tested i j distinct odd image rep f high

end Levine.RankSeven.Two
"""
    (OUT / "Reduction.lean").write_text(red)
    page = copy_body("Page").replace("field 16","field 2")
    page = page.replace("(prices false)", "(prices (p.val == 66))")
    (OUT / "Page.lean").write_text(page)
    quick = copy_body("Quick").replace("quotientWord 16","quotientWord 2").replace("field (r:=7) 16", "field (r:=7) 2")
    left, right = quick.split("(0x",1)
    quick = left + "(" + hex(pack(words()[::16],15)) + " >>>" + right.split(" >>>",1)[1]
    (OUT / "Quick.lean").write_text(quick)


def bounds(gains):
    vals = []
    for g in gains:
        spectrum = np.array(walsh(g),dtype=np.int32)
        vals.append(np.concatenate([np.zeros(16,np.int32)] +
            [spectrum.reshape((-1,1<<d)).min(0) for d in range(4,12)]))
    return np.array(vals,dtype=np.int32).T.copy()


def exceptions(mask, data):
    directions = minor.directions(mask)
    indices = np.array([[s for s in range(1,16) if mask >> s & 1]], np.int32)
    steps = (np.array(directions,np.int32)[:,None] >> indices) & 1
    def visit(w, xs, addr):
        # Bound the largest temporary lookup to 32768 simultaneous paths.
        if len(xs) > 32768:
            for i in range(0,len(xs),32768):
                yield from visit(w, xs[i:i+32768], addr[i:i+32768])
            return
        retain = ((data[w+xs].sum(1,dtype=np.int32) + data[2048]) < 0).all(1)
        xs,addr = xs[retain],addr[retain]
        if not len(xs):
            return
        if w == 2048:
            yield from zip(addr.tolist(),xs.tolist())
            return
        nxt = xs[:,None,:] + w*steps[None,:,:]
        new = addr[:,None]*len(directions)+np.arange(len(directions))
        yield from visit(2*w,nxt.reshape(-1,xs.shape[1]),new.ravel())
    yield from visit(16,indices,np.array([0]))


def search():
    masks,roster = minor.constants()
    allowed = [False]*65536
    for mask in roster:
        s = mask
        while s:
            allowed[s] = True
            s = (s-1) & mask
    rng = random.Random(4401)
    orders = [list(range(15))] + [rng.sample(range(15),15) for _ in range(20)]
    cuts = words()
    gains = template.table(cuts,WEIGHTS)[1]
    proper = bounds(gains[:3])
    full = bounds([gains[i] for i in (0,1,3)])
    for p in range(16,67):
        cs = minor.directions(masks[p])
        depth = len(cs).bit_length()-1
        width = len(cs)**(7-depth)
        positions = [[] for _ in range(len(cs)**depth)]
        items, residual = {}, []
        normals = {}
        for ix,zs in exceptions(masks[p],full if p==66 else proper):
            a,b = divmod(ix,width)
            positions[a].append(b)
            m = (1<<2048)-1
            for z in zs:
                if z not in normals:
                    normals[z] = minor.normal(z)
                m &= normals[z]
            cert = minor.witness(cuts,zs,allowed,orders)
            if cert is None:
                cert = 2*len(residual)+1
                residual.append(m)
            assert m not in items
            items[m] = cert
        if items:
            print("image",p,"slots",sum(map(bool,positions)),"exceptions",len(items),
                  "remaining",len(residual),flush=True)
            seeds,entries = minor.proposal_table(items)
            yield p,(depth,positions,seeds,entries,residual)


def sparse(xs):
    if not any(xs):
        return "(.leaf [])"
    if len(xs)==1:
        return f"(.leaf {xs[0]})"
    mid = len(xs)//2
    return f"(.fork {mid.bit_length()-1}\n{sparse(xs[:mid])}\n{sparse(xs[mid:])})"


def split_tree(name, typ, value):
    """Name subtrees so Lean elaborates only a few hundred nodes at a time."""
    source = iter(value.splitlines())
    definitions = []

    def node():
        line = next(source).strip()
        if line.startswith("(.leaf "):
            return line.rstrip(")") + ")"
        assert line.startswith("(.fork ")
        bit = int(line[7:])
        sub = f"{line}\n{node()}\n{node()})"
        if bit != 7:
            return sub
        ref = f"{name}Group{len(definitions)}"
        definitions.append(f"private def {ref} : CensusTable.Tree {typ} :=\n{sub}")
        return ref

    top = node()
    assert next(source, None) is None
    definitions.append(f"private def {name} : CensusTable.Tree {typ} :=\n{top}")
    return "\n\n".join(definitions)


def page_trees(p, positions, proposals):
    if p == 66:
        return (split_tree("positions", "(List ℕ)", positions) + "\n\n" +
                split_tree("proposals", "ℕ", proposals))
    return (f"private def positions : CensusTable.Tree (List ℕ) :=\n{positions}\n\n"
            f"private def proposals : CensusTable.Tree ℕ :=\n{proposals}")


def page_data(p,data):
    depth,positions,seeds,entries,residual=data
    masks = ",\n    ".join(map(hex,residual))
    (OUT / f"Page{p}.lean").write_text(f"""import Levine.RankSevenTwo.Page

namespace Levine.RankSeven.Two
open SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

{page_trees(p, sparse(positions), tree(entries,96))}

def page{p} : Page where
  positions := positions
  bins := {len(seeds)}
  seeds := {hex(pack(seeds,16))}
  size := {len(entries)}
  entries := proposals
  remaining := [{masks}]

end Levine.RankSeven.Two
""")


def full_pages(positions):
    """Produce bounded-size checks, splitting dense residual nodes further."""
    dirs = minor.directions(65535)
    assert len(positions) == 16**4
    header = """namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
"""
    premises = "\n".join(f"    (h{i} : blocks 66 test n ({v} :: path) = true)"
                         for i,v in enumerate(dirs))
    (OUT / "FullTree.lean").write_text(f"""import Levine.RankSevenLiftBatch.Pruned
import Levine.RankSevenTwo.Quick
import Levine.RankSevenTwo.Page66

{header}
def pricePath := Exceptions.pruned (prices true) 66 (page66.exceptional 66) 3

def graphPath := Exceptions.residual 66 (page66.exceptional 66)
  (atLeaf 66 (page66.quick 7)) 3

theorem merge (test : List ℕ → Bool) (n : ℕ) (path : List ℕ)
{premises} :
    blocks 66 test (n+1) path = true := by
  rw [blocks, show choices 66 = {dirs} by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact {minor.conjunction([f"h{i}" for i in range(16)])}

theorem combine
    (lower : blocks 66 pricePath 4 [] = true)
    (extra : blocks 66 graphPath 4 [] = true) :
    hybrid (prices true) 66 (page66.check 7) = true :=
  split_pruned (prices true) 66 (page66.exceptional 66) (atLeaf 66 (page66.check 7))
    3 4 [] lower (Page.from_blocks page66 66 7 4 extra)

end Levine.RankSeven.Two.Full
""")
    imports = []
    roots = []
    for label, f in [("Score","pricePath"), ("Graph","graphPath")]:
        def emit_node(digits, xs, lines):
            levels = 4-len(digits)
            name = "branch" + label + "".join(f"_{t}" for t in digits)
            path = [dirs[i] for i in reversed(digits)]
            if label=="Score":
                split = levels > 2
            else:
                split = levels > 0 and (sum(map(len,xs))>38 or levels>2)
            if split:
                size = len(xs)//16
                children = [emit_node(digits+[i],xs[i*size:(i+1)*size],lines)
                            for i in range(16)]
                body = f"merge {f} {levels-1} {path}\n    " + "\n    ".join(
                    " ".join(children[j:j+4]) for j in range(0,16,4))
            else:
                body = "by kernel_check_true"
            vis = "private " if len(digits)>1 else ""
            lines.append(f"""{vis}theorem {name} :
    blocks 66 {f} {levels} {path} = true :=
  {body}""")
            return name
        for i in range(16):
            lines = []
            emit_node([i],positions[i*4096:(i+1)*4096],lines)
            name = f"Full{label}{i}"
            imports.append(f"import Levine.RankSevenTwo.{name}")
            def write_module(stem, deps, body):
                pre = "".join(f"import Levine.RankSevenTwo.{dep}\n" for dep in deps)
                (OUT / (stem+".lean")).write_text(pre+"\n"+header+"\n"+"\n\n".join(body)+
                    "\n\nend Levine.RankSeven.Two.Full\n")

            # Large exception sets are split into two imports so checks can
            # run concurrently. The final proof still inspects all 16 children.
            if label == "Graph" and sum(map(len, positions[i*4096:(i+1)*4096])) > 1000:
                halves = [[], []]
                side = 0
                for claim in lines[:-1]:
                    if claim.startswith(f"private theorem branchGraph_{i}_8_") or claim.startswith(
                            f"private theorem branchGraph_{i}_8 :"):
                        side = 1
                    if claim.splitlines()[0].count("_") == 2:
                        claim = claim.removeprefix("private ")
                    halves[side].append(claim.replace("graphPath", "quickPath"))
                names = [name+"Left",name+"Right"]
                for stem, body in zip(names, halves):
                    write_module(stem, ["QuickColumns"], body)
                final = lines[-1].replace("merge graphPath", "graph_of_quick <| merge quickPath")
                write_module(name, names, [final])
            else:
                write_module(name, ["FullTree"], lines)
        children = [f"branch{label}_{i}" for i in range(16)]
        roots.append(f"""theorem all{label} : blocks 66 {f} 4 [] = true :=
  merge {f} 3 []
    """ + "\n    ".join(" ".join(children[j:j+4]) for j in range(0,16,4)))
    (OUT / "Full.lean").write_text("\n".join(imports) + "\n\n" + header + "\n" +
        "\n\n".join(roots) + """

theorem all : hybrid (prices true) 66 (page66.check 7) = true :=
  combine allScore allGraph

end Levine.RankSeven.Two.Full
""")


def produce_cases(pages):
    from rank_seven_orbits import classify, emit
    import gradient_signs
    import gradient_prices
    minor.assemble(pages,OUT)
    for p,d in pages.items():
        if p == 66:
            continue
        minor.residual_proof(p,d,OUT)
        (OUT / f"Numeric{p}.lean").write_text(f"""import Levine.RankSevenTwo.Page{p}

namespace Levine.RankSeven.Two

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem numeric{p} : page{p}.numeric {p} {d} = true := by kernel_check_true

end Levine.RankSeven.Two
""")
    group,bases,labels = classify(OUT,words,(77,8,12))
    emit(group,bases,labels,OUT,"Two")
    for i,(_,rows) in enumerate(bases):
        (OUT / f"Sign{i}.lean").write_text(gradient_signs.signing(i,rows,"Two"))
        gradient_prices.emit(i,rows,out=OUT,family="Two")
    moves = copy_body("Moves").replace("ten displayed","twelve displayed")
    moves = moves.replace("finRange 48","finRange 8").replace("finRange 10","finRange 12")
    (OUT / "Moves.lean").write_text(moves)
    cases = copy_body("TenCases").replace("ten displayed","twelve displayed")
    cases = cases.replace("Fin 10","Fin 12").replace("Fin 48","Fin 8").replace("readsForm 16","readsForm 2")
    cases = cases[:cases.index("private theorem group6")] + cases[cases.index("private theorem tested"):]
    cases = cases[:cases.index("  apply next_group 90")] + cases[cases.index("  kernel_check_true\n\ntheorem required_of_ten"):]
    (OUT / "TwelveCases.lean").write_text(cases.replace("required_of_ten","required_of_twelve"))
    imports = "\n".join(f"import Levine.RankSevenTwo.Price{i}" for i in range(len(bases)))
    applications = "\n".join(f"  · exact GradientLanes.safe _ _ _ Sign{i}.signed Price{i}.paid" for i in range(len(bases)))
    (OUT / "Safe.lean").write_text(f"""{imports}
import Levine.RankSevenTwo.TwelveCases

namespace Levine.RankSeven.Two

theorem twelve : ∀ t, (forms t).form.Safe := by
  intro t
  fin_cases t
{applications}

theorem masks_safe : Required := required_of_twelve twelve

end Levine.RankSeven.Two
""")


if __name__ == "__main__":
    prepare()
    pages = {}
    for p, data in search():
        page_data(p,data)
        if p == 66:
            full_pages(data[1])
        pages[p] = data[0]
    produce_cases(pages)
