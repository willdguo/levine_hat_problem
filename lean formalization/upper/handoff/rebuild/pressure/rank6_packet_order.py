"""Split full pages of the low-memory rank-six planner into certified groups.

The generator proposes bit masks. The Lean kernel checks every mask against
the selected prices, every indicated visit against its original guard, and
the exact equality between their union and the original unpaid set.
"""
import gzip
from collections import defaultdict
import argparse
import ast
import json
import re
from functools import reduce
from hashlib import sha256
from pathlib import Path

import numpy as np
from narrow_split import combine
import rank6_grid as grid
from rank6_full import cases, high_blocks, pack, paid, permitted, positions, price_data
from rank6_pairs import literal
from rank6_panels import routing

PRICE_CHUNK = 8
VISIT_CHUNK = 64
PANEL_CHUNK = 8
SIGNED_PACKETS = 24
SIGNED_VISITS = 192
CHUNKS = 'LocalDoubleCut.Six.Page.Chunks'
BLOCKS = 'LocalDoubleCut.Five.Page.Parts'


def pointers(source):
    # Used for locality only. The original Lean address function is checked
    # for every visit, including implicit pointers with value zero.
    data = defaultdict(dict)
    found = False
    with (gzip.open(source,'rb') if source.suffix=='.gz' else source.open('rb')) as stream:
        for line in stream:
            if line.startswith(b'private noncomputable def address '):
                found = True
            elif found:
                if not line.startswith(b' '):
                    break
                m = re.search(rb'\| (\d+), (\d+) => (\d+)',line)
                if m:
                    data[int(m[1])][int(m[2])] = int(m[3])
    if not found:
        raise ValueError('Missing address bank')
    return data


class Pages:
    def __init__(self, addresses, panels):
        self.addresses = addresses
        self.panels = panels
        self.defs = {}
        self.plan = None
        self.stars = []
        self.scores = None
        self.labels = np.arange(65536, dtype=np.int64)
        self.summary = {}

    def remember(self, name, text):
        if name in ('symmetries','guard','route','prices','exchangePointer'):
            self.defs[name] = self.defs.get(name,'') + text + '\n'
        elif name=='plan' and 'plan : Plan' in text:
            self.plan = text
        elif re.fullmatch(r'group\d+|pool',name):
            self.stars.extend(re.findall(r'(?m)^  ⟨4, ⟨⟨.*?⟩, ⟨80, 0x[0-9a-f]+⟩⟩⟩',text))
        elif name=='columns':
            self.columns = np.array(ast.literal_eval(re.search(r'⟨!(\[.*?\]),',text)[1]),dtype=np.uint16)
        elif name=='pagePrices':
            self.prices = cases(text)
        elif name=='pivots':
            self.pivots = cases(text)

    def masks(self, y):
        if self.scores is None:
            if not self.plan or not self.prices or self.prices.keys() != self.pivots.keys():
                raise ValueError('Incomplete page bank')
            self.scores = price_data(self.plan,'\n'.join(self.stars))
        hi = high_blocks(y)
        indices = self.prices[y]
        chunks = []
        total = 0
        for start in range(0,len(indices) or 1,PRICE_CHUNK):
            js = indices[start:start+PRICE_CHUNK]
            bits = reduce(int.__or__,paid(self.scores,js,self.labels,hi),0)
            total |= bits
            chunks.append((js,bits))
        alive = np.zeros(65536,dtype=bool)
        alive[permitted(self.columns,hi,self.pivots[y])] = True
        visits = sorted(positions(self.labels, pack(alive) & ~total))
        self.summary[y] = (len(indices),len(self.pivots[y]),len(visits))
        return chunks,visits

    def blocks(self,y,visits):
        if not visits:
            yield []
            return
        route = routing(self.defs,self.panels)
        buckets = defaultdict(list)
        for x in visits:
            kind,panel = route(self.addresses[y].get(x,0))
            buckets[kind,panel if kind in (0,1) else 0].append(x)
        # A single parity lookup can force its entire packed panel. Limit
        # both the distinct panels and the number of remaining addresses.
        pending = []
        current = None
        count = 0
        for (kind,_),xs in sorted(buckets.items()):
            # Reuse the smaller signed packet masks across related addresses.
            # Each packet contains up to 256 lanes, against 1024 for parity.
            visit_cap = SIGNED_VISITS if kind==1 else VISIT_CHUNK
            panel_cap = SIGNED_PACKETS if kind==1 else PANEL_CHUNK
            if pending and (kind!=current or count>=panel_cap or len(pending)+len(xs)>visit_cap):
                yield pending
                pending,count = [],0
            current = kind
            while len(xs)>visit_cap:
                yield xs[:visit_cap]
                xs = xs[visit_cap:]
            pending.extend(xs)
            count += 1
        if pending:
            yield pending

    def proof(self, y, original):
        target = f'theorem page{y} : Segment checkPage {y} {y+1} := by\n  rw [reduced_eq]\n'
        if original != target + f'  exact @segment _ {y} 1 (by kernel_check_true)\n':
            raise ValueError(f'Unexpected page {y}')
        if y not in self.prices:
            # Pages handled by symmetry dispatch keep their original proof.
            return original
        masks,visits = self.masks(y)
        lines,prices,guards = [],[],[]
        for i,(indices,amount) in enumerate(masks):
            n = f'pagePay{y}_{i}'
            lines.append(f'noncomputable def {n} : ℕ := {literal(amount)}\n')
            lines.append(f'''theorem {n}_ok :
    ({CHUNKS}.prices grid4.rotate lastPlan {y} {indices} == {n}) = true :=
  by kernel_check_true
''')
            prices.append((n,n+'_ok'))
        paid_bits,price_proof = combine(prices,CHUNKS+'.append')
        lines.append(f'''theorem pagePaid{y} :
    ({CHUNKS}.prices grid4.rotate lastPlan {y} (pagePrices {y}) == {paid_bits}) = true :=
  {CHUNKS}.reindex {price_proof} (pagePrices {y}) rfl
''')
        for group in self.blocks(y,visits):
            n = f'pageVisit{y}_{len(guards)}'
            bits = sum(x<<(16*j) for j,x in enumerate(group))
            lines.append(f'noncomputable def {n} : ℕ := Payments.sparse 16 {len(group)} {literal(bits)}\n')
            lines.append(f'''theorem {n}_ok :
    {BLOCKS}.block ({CHUNKS}.visit layout scheme guard address {y}) 16 0 {n} = true :=
  by kernel_check_true
''')
            guards.append((n,n+'_ok'))
        scan_bits,scan_proof = combine(guards,BLOCKS+'.merge')
        lines.append(f'''theorem pageBalance{y} :
    ({CHUNKS}.remaining columns layout (pivots {y}) {y} {paid_bits} == {scan_bits}) = true :=
  by kernel_check_true
''')
        lines.append(target+f'''  exact {CHUNKS}.checked patterns6 pageSteps grid4.rotate columns layout scheme
    lastPlan pagePrices pivots guard address {y} {paid_bits} {scan_bits} (by decide)
    pagePaid{y} pageBalance{y} {scan_proof}
''')
        proof = ''.join(lines)
        if grid.UNSAFE.search(proof):
            raise ValueError(f'Unexpected proof command on page {y}')
        return proof


def refine(output,key,source):
    manifest = output/'manifest.json'
    cfg = json.loads(manifest.read_text())
    if cfg['key']!=key or not cfg.get('narrow_panels') or not cfg.get('low_memory'):
        raise ValueError('Expected a freshly generated low-memory chart')
    pages = Pages(pointers(source),cfg['narrow_panels'])
    seen = []
    for mod,job in cfg['jobs'].items():
        if job['role'] not in ('base','pool','pooljoin','page'):
            continue
        path = output/'src'/grid.rel(mod)
        text = path.read_text()
        if sha256(text.encode()).hexdigest()!=job['sha256']:
            raise ValueError('Unexpected generated source '+mod)
        rows = list(grid.parse(text,0,[],key))
        if job['role']!='page':
            for row in rows:
                pages.remember(row.name,row.body)
            continue
        if not rows or not all(grid.PAGE.fullmatch(row.name) for row in rows):
            raise ValueError('Expected full-page proofs in '+mod)
        for r in rows:
            y = int(grid.PAGE.fullmatch(r.name)[1])
            seen.append(y)
            if text.count(r.body)!=1:
                raise ValueError('Page proof missing or repeated in '+mod)
            text = text.replace(r.body,pages.proof(y,r.body))
        if CHUNKS in text:
            text = 'import Levine.ChartWalshSixChunks\n'+text
            data = text.encode()
            path.write_bytes(data)
            job.update(sha256=sha256(data).hexdigest(),size=len(data),
                       imports=re.findall(r'(?m)^import (\S+)$',text),
                       declarations=sum(1 for line in text.splitlines() if grid.DECL.match(line)))
    if seen!=list(range(256)) or not pages.summary or pages.summary.keys()!=pages.prices.keys():
        raise ValueError('Incomplete page split')
    cfg['page_chunks'] = [PRICE_CHUNK,VISIT_CHUNK,PANEL_CHUNK,SIGNED_PACKETS,SIGNED_VISITS]
    manifest.write_text(json.dumps(cfg,indent=2)+'\n')
    print(f'Certified groups proposed for {len(pages.summary)} full pages, '
          f'{sum(m[2] for m in pages.summary.values())} total guard visits')
    print('Split manifest digest',grid.digest(manifest))


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('key', type=int)
    parser.add_argument('--source', type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--pages',type=int,default=4)
    parser.add_argument('--packet-bytes',type=int,default=1_200_000)
    parser.add_argument('--low-memory',action='store_true',required=True)
    parser.add_argument('--narrow',action='store_true',required=True)
    args=parser.parse_args()
    grid.build(args.source,args.output,args.key,pages=args.pages,packet_bytes=args.packet_bytes,
               low_memory=True,narrow=True)
    # Retain the previously tested planner on 65/96 and smaller lane jobs.
    # These cases are below both 100 input prices and 90 explicit visits
    # per full page, apart from 65 and 96 which already passed locally.
    if args.key not in {11,65,80,96,114,259,331,348}:
        refine(args.output,args.key,args.source)
