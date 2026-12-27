"""Generate translated-cut certificates for charts 6/65 and 6/1.

Run with PYTHONPATH=handoff and a destination file. Each listed space
is checked independently in Lean, including membership, the test lifts, all
candidate tag cuts, and the signed tables used for the price of each fiber.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from pathlib import Path
import argparse
import numpy as np
import fixed_space as fs
from fixed_core import planes
from fixed_bridge import envelope, signed

CASES = {
    (114,84,38): 4452, (674,644,38): 4452, (84,122,46): 4452,
    (36,): 4452, (84,): 4468, (260,): 4436, (644,): 4468,
    (38,): 4452, (154,): 4468, (586,): 4468, (172,): 4468, (): 4468,
}
# In chart 6/1 the first row needs three tracked edges. Two leave an
# excess of four over the allowed sum of 1,536 on the sixteen fibers.
CASES1 = {(17, 66, 83): 1360, (66, 28, 94): 1360}


def edges(mask):
    return [e for e in range(15) if mask >> e & 1]

def span(tests):
    out = [0]
    for w in tests:
        out += [u^w for u in out]
    return out

class Geometry:
    def __init__(self, words, blocked, tracked=2):
        self.tracked = tracked
        self.words = sorted(words)
        self.keep = 32767 ^ blocked
        self.drop = edges(blocked)
        self.tests = []
        for w in self.words:
            if w not in span(self.tests):
                self.tests.append(w)
        assert len(self.tests) == 4 and sorted(span(self.tests)) == self.words
        columns = [sum(1<<t for t,v in enumerate(self.tests) if v>>e&1) for e in range(15)]
        self.classes = [sum(1<<e for e,v in enumerate(columns) if v==d) for d in range(16)]
        assert self.classes[0] == blocked
        def neighbors(w, e):
            return [u for u in self.words if u>>e&1 and not w & u & ~self.classes[columns[e]]]
        def excludes(w,e,f):
            if columns[e] == columns[f]:
                return False
            both = self.classes[columns[e]^columns[f]]
            return all(u&v&~both for u in neighbors(w,e) for v in neighbors(w,f))
        self.witness = {}
        self.stars = []
        for w in self.words:
            for e,f in product(edges(w), repeat=2):
                if excludes(w,e,f):
                    self.witness[w]=(e,f)
                    break
            else:
                self.stars.append(w)
        self.labels = self.stars[1:]
        assert self.stars[0] == 0 and len(self.labels) == 5
        self.left = [0]*15
        self.right = [0]*15
        for e in edges(self.keep):
            l,r = [idx for idx,w in enumerate(self.labels) if w>>e&1]
            assert all(u!=w and {u,w}=={self.labels[l],self.labels[r]}
                       for w in self.stars if w>>e&1 for u in neighbors(w,e) if u in self.stars)
            self.left[e] = l
            self.right[e] = r
        self.deltas = span(self.labels[:4])
        assert sorted(self.deltas) == self.words
        self.shifts = np.array([sum(1<<e for e in edges(self.keep) if y>>self.left[e]&1)
                                for y in range(16)], dtype=np.int32)
        self.rows = []
        self.choices = {}

    def add(self, k, dual):
        addr = fs.space(6,k,dual)
        assert all(w in addr for w in self.deltas)
        groups = defaultdict(list)
        for w in addr:
            groups[w & ~self.keep].append(w)
        origins = []
        for key,group in sorted(groups.items()):
            o = min(group)
            assert set(group) == {o ^ d for d in self.deltas}
            if o not in self.choices:
                self.choices[o] = self.price(o)
            origins.append(o)
        self.rows.append((dual,addr,origins))

    def profiles(self, o, selected):
        free = [1<<e for e in self.drop if e not in selected]
        return np.stack([envelope(o^d,free) for d in self.deltas])

    def price(self, o):
        active = edges(o & ~self.keep)
        base = np.arange(1024)
        variants = []
        for size in range(min(self.tracked,len(active))+1):
            best = 2**16
            for selected in combinations(active,size):
                p = self.profiles(o,selected)
                codes = self.shifts[:,None].copy()
                for e in selected:
                    shifts = np.array([[(y>>k&1)<<e for k in range(5)] for y in range(16)])
                    codes=(codes[:,:,None] ^ shifts[:,None,:]).reshape(16,-1)
                sums = np.zeros((codes.shape[1],1024),dtype=np.int32)
                for c,b in zip(p,codes):
                    sums += c[signed.Z[b,None]^base]
                if sums.max() < best:
                    best = int(sums.max())
                    chosen = selected
            if not variants or best < variants[-1][0]:
                variants.append((best, chosen))
        return variants

    def select(self):
        ix = {o:0 for o in self.choices}
        def margin(row):
            return sum(self.choices[o][ix[o]][0]-96 for o in row)
        while True:
            bad = [origins for _,_,origins in self.rows if margin(origins)>0]
            if not bad:
                break
            weights = Counter(o for row in bad for o in row)
            options = []
            for o,weight in weights.items():
                old, prev = self.choices[o][ix[o]]
                for i,(new,sel) in enumerate(self.choices[o][ix[o]+1:], ix[o]+1):
                    options.append(((old-new)*weight/(5**len(sel)-5**len(prev)),o,i))
            if not options:
                raise ValueError('No valid combination of packet prices')
            _,o,i=max(options)
            ix[o] = i
        self.tickets = {o:self.choices[o][ix[o]] for o in sorted(ix)}
        for dual,addr,row in self.rows:
            assert margin(row)<=0
            print(dual, 'margins:',margin(row),sum(self.choices[o][-1][0]-96 for o in row),
                  'counts:',dict(Counter(len(self.tickets[o][1]) for o in row)),flush=True)

def find_shapes(k=65,cases=CASES):
    shapes={}
    for d,b in cases.items():
        key=tuple(sorted(w for w in fs.space(6,k,d) if not w & b))
        if key not in shapes:
            shapes[key]=Geometry(key,b,tracked=3 if k==1 else 2)
        shapes[key].add(k,d)
    for geo in shapes.values():
        geo.select()
    return list(shapes.values())

def conditional(entries, default):
    return '(fun w => ' + ''.join(f'if w = {w} then {v} else ' for w,v in entries) + default + ')'

def geo_source(index, geo):
    witness=conditional(geo.witness.items(), '(0, 0)')
    label=conditional(((w,i) for i,w in enumerate(geo.labels)), '0')
    return f"""
namespace G{index}
def geo : Shape :=
  ⟨{geo.keep}, !{geo.tests}, {geo.words}, {geo.stars},
   {witness}, {label}, !{geo.left}, !{geo.right}⟩
theorem sound : geo.check = true := by kernel_check_true
"""

def ticket_source(geo, o, number):
    bill,selected=geo.tickets[o]
    free=[e for e in geo.drop if e not in selected]
    selectors = (selected + (free[0],) * geo.tracked)[:geo.tracked]
    labels = ", ".join(map(str, selectors))
    prefix = "Triple" if geo.tracked == 3 else ""
    lines=[f'private def free{number} : List Edge := {free}']
    names=[]
    for y,delta in enumerate(geo.deltas):
        c=o^delta
        name=f's{number}_{y}'
        names.append(name)
        table=envelope(c,[1<<e for e in free])
        if np.array_equal(table,signed.width(c)[2]):
            entry=f'⟨b{c}.original.profile, by kernel_check_true⟩'
        else:
            entry=f'Bridge.widen free{number} b{c}.original.profile {planes(table)} (by kernel_check_true)'
        lines.append(f'private def {name} : Bridge.Sheet free{number} :=\n  {entry}')
    lines.append(f"""private def tray{number} : Array (Bridge.Sheet free{number}) := #[{', '.join(names)}]
private def packet{number} : {prefix}Packet :=
  ⟨{o}, free{number}, {labels}, fun y => tray{number}[y.val]?.getD {names[0]}, {bill}⟩
def t{number} : {prefix}Ticket geo := ⟨packet{number}, by kernel_check_true⟩""")
    return '\n'.join(lines) + '\n'

def single_row(k, geo, index, dual, addr, origins, skip):
    name=fs.module(6,k,dual)
    mask=sum(1<<v for v in addr.values())
    slot=0
    suffix = "Triple" if geo.tracked == 3 else ""
    packet_numbers={o:i for i,o in enumerate(geo.tickets)}
    assert len(packet_numbers)<=64
    for o in origins:
        for y,d in enumerate(geo.deltas):
            slot |= (16*packet_numbers[o]+y) << (10*addr[o^d])
    prefix=f"""
namespace {name}
open Fiber{k}.G{index}

def target : Nat := {hex(mask)}
private def ix : Fin 4 → PhysicalCutMasks.Cells 6 := !{[addr[w] for w in geo.tests]}
private theorem fit : fits geo 6 {k} target ix = true := by kernel_check_true
"""
    if skip:
        return prefix+f'end {name}\n'
    return prefix + f"""
private def slot (x : PhysicalCutMasks.Cells 6) := ({hex(slot)} >>> (10*x.val))
private def which (x : PhysicalCutMasks.Cells 6) := stock[(slot x / 16) % 64]?.getD t0
private def offset (x : PhysicalCutMasks.Cells 6) : Phase := ⟨slot x % 16, Nat.mod_lt _ (by decide)⟩
private theorem price : checked{suffix} {k} target which offset = true := by kernel_check_true

theorem safe : Spaces.Safe 6 {k} (GraphCutSpan.Fixed.gate target) :=
  FiberCut.safe{suffix} (a:=geo) (which:=which) (offset:=offset) fit sound price

end {name}
"""

def generate(shapes, k=65, skip=False, module='Levine.FiberCut'):
    if k == 1 and module == "Levine.FiberCut":
        module = "Levine.FiberCutThree"
    extra = "" if skip else "\nimport Levine.RankThreeFastBracket\nimport Levine.LowSignedBrackets"
    text=[f"""import {module}{extra}

namespace Levine.FixedSpaces
open ChartWalshPrice.Adaptive.Pivot FiberCut
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 32768
set_option Elab.async false

namespace Fiber{k}
"""]
    if not skip:
        cuts=sorted({w for g in shapes for _,addr,_ in g.rows for w in addr})
        for c in cuts:
            lo,high,wid=signed.width(c)
            text.append(f'private def b{c} : LowSigned.FastSheets.Bracket :=\n  '
                        f'⟨{c}, {planes(lo)}, {planes(high)}, {planes(wid)}, by kernel_check_true⟩\n')
    for i,g in enumerate(shapes):
        text.append(geo_source(i,g))
        if not skip:
            for j,o in enumerate(g.tickets):
                text.append(ticket_source(g,o,j))
            refs=', '.join(f't{j}' for j in range(len(g.tickets)))
            prefix = "Triple" if g.tracked == 3 else ""
            text.append(f'def stock : Array ({prefix}Ticket geo) := #[{refs}]\n')
        text.append(f'end G{i}\n')
    text.append(f'end Fiber{k}\n')
    for i,g in enumerate(shapes):
        for d,addr,origins in g.rows:
            text.append(single_row(k,g,i,d,addr,origins,skip))
    text.append('end Levine.FixedSpaces\n')
    return '\n'.join(text)

def guard(r, k, words, exceptions, **options):
    """Keep the unpinned orbit schedule. Intercept only the residual representatives."""
    import section_batch
    cases = CASES1 if k == 1 else CASES
    if r != 6 or k not in (1,65) or not cases.keys() <= exceptions.keys():
        raise ValueError(f'Expected all residual spaces for chart {r}/{k}')
    other = {d:value for d,value in exceptions.items() if d not in cases}
    original = section_batch.signed_cases(r,k,words,other,**options)
    body = 'namespace Remainder\n\n'+original+'end Remainder\n\n'
    return fs.branch_guard(r,k,body,list(cases),other,exceptions)


if __name__=='__main__':
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument('output',type=Path)
    cli.add_argument('--chart',type=int,choices=(1,65),default=65)
    cli.add_argument('--module',default='Levine.FiberCut')
    cli.add_argument('--geometry-only',action='store_true')
    cli.add_argument('--rows',nargs='+',type=int,choices=range(len(CASES)))
    args=cli.parse_args()
    source = CASES1 if args.chart == 1 else CASES
    cases={k:b for i,(k,b) in enumerate(source.items()) if args.rows is None or i in args.rows}
    shapes=find_shapes(k=args.chart,cases=cases)
    args.output.write_text(generate(shapes,k=args.chart,skip=args.geometry_only,module=args.module))
    print(args.output,args.output.stat().st_size)
