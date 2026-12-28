"""Propose separate price and guard certificates for 12-bit images.

All data extracted here are hints. The Lean proofs check the price masks,
the indicated guard at each residual address, and the exact covering union.
The panel assignment affects only which proofs are compiled together.
"""
import ast
from collections import defaultdict
from functools import reduce
from operator import or_
import re

from rank6_full import price_data, pack
from rank6_pairs import literal
from rank6_panels import decode, routing
import numpy as np


def combine(nodes, join):
    if not nodes:
        raise ValueError("Cannot combine an empty proof list")
    if len(nodes) == 1:
        return nodes[0]
    mid = len(nodes) // 2
    a, pa = combine(nodes[:mid], join)
    b, pb = combine(nodes[mid:], join)
    return f"({a} ||| {b})", f"({join} {pa} {pb})"


class Split:
    def __init__(self, key, panels):
        self.key = key
        self.panels = panels
        self.defs = {}
        self.plan = None
        self.stars = []
        self.indices = {}
        self.schemes = {}
        self.addr = {}
        self.data = None

    def remember(self, name, body):
        if name in ('symmetries', 'guard', 'route', 'prices', 'exchangePointer'):
            self.defs[name] = self.defs.get(name, '') + body + '\n'
        elif name == 'plan' and 'plan : Plan' in body:
            self.plan = body
        elif re.fullmatch(r'group\d+|pool', name):
            self.stars.extend(re.findall(r'(?m)^  ⟨2, ⟨⟨.*?⟩, ⟨80, 0x[0-9a-f]+⟩⟩⟩', body))
        elif name == 'bank':
            for p, rows in re.findall(r'(?m)^  \| (\d+) => ⟨12, some ⟨scheme\1, (\[.*?\]), addr\1⟩⟩',body):
                self.indices[int(p)] = ast.literal_eval(rows)
        elif m := re.fullmatch(r'scheme(\d+)',name):
            if s := re.search(r'Scheme 12 := ⟨(\[.*?\]),', body):
                self.schemes[int(m[1])] = ast.literal_eval(s[1])
        elif m := re.fullmatch(r'addr(\d+)',name):
            if int(m[1]) in self.schemes:
                self.addr[int(m[1])] = body.split(' := ',1)[1].strip()

    def has(self, p):
        return bool(self.indices.get(p))

    def masks(self, p):
        if self.data is None:
            if not self.plan:
                raise ValueError("Missing chart plan")
            # Reuse the coefficient decoder for 80-unit prices. Its input
            # grammar expects dimension four. No Lean declaration is changed.
            rows = '\n'.join(s.replace('⟨2, ', '⟨4, ', 1) for s in self.stars)
            self.data = price_data(self.plan, rows)
        x, y = self.schemes[p]
        scores = self.data[self.indices[p]].T
        a = np.arange(4096, dtype=np.int64)
        u, v = x + (a % 64) * 16, y + (a // 64) * 16
        total = scores[0] + scores[u] + scores[v] + scores[u ^ v]
        return [pack(bits) for bits in (total >= 0).T]

    def proof(self, p):
        js = self.indices[p]
        masks = self.masks(p)
        arg = f'rotation6 scheme{p} (pool.extend plan {p})'
        paid = []
        for i in range(0,len(js),6):
            n = f'narrowPay{p}_{i}'
            value = reduce(or_,masks[i:i+6])
            yield ('price',p), n, f'noncomputable def {n} : ℕ := {literal(value)}\n'
            yield ('price',p), n+'_ok', f'''theorem {n}_ok : Payments.Paid {arg} {n} :=
  Payments.paid {js[i:i+6]} (by kernel_check_true)
'''
            paid.append((n,n+'_ok'))
        amount, payment = combine(paid, 'Payments.join')
        n = f'narrowPaid{p}'
        yield ('price',p), n, f'theorem {n} : Payments.Paid {arg} {amount} :=\n  {payment}\n'
        route = routing(self.defs, self.panels)
        fn = decode(self.addr[p])
        missing = ((1 << 4096)-1) ^ reduce(or_,masks)
        groups = defaultdict(list)
        for j in range(4096):
            if (missing >> j) & 1:
                ptr = fn(j)
                if not 0 <= ptr < (1 << 32):
                    raise ValueError("Address pointer outside 32 bits")
                kind, panel = route(ptr)
                groups[kind, panel//8 if kind == 0 else 0].append((j,ptr))
        guards = []
        for (kind,bucket), group in sorted(groups.items()):
            tag = ('guard',kind,bucket)
            for i in range(0,len(group),160):
                rows = group[i:i+160]
                bits = sum(1<<j for j,_ in rows)
                code = sum((j | (ptr << 12)) << (44*k) for k,(j,ptr) in enumerate(rows))
                n = f'narrowGuard{p}_{len(guards)}'
                yield tag, n, f'noncomputable def {n} : ℕ := {literal(bits)}\n'
                yield tag, n+'_ok', f'''theorem {n}_ok : Payments.Pairs.Covered 6 scheme{p} guard {n} :=
  Payments.Pairs.of_test patterns6 {len(rows)} {literal(code)} (by kernel_check_true)
'''
                guards.append((n,n+'_ok'))
        if guards:
            bits, proof = combine(guards,'Payments.Pairs.merge')
        else:
            bits, proof = '0', 'by intro x hit; simp at hit'
        n = f'narrowCovered{p}'
        yield ('resolve',p), n, f'theorem {n} : Payments.Pairs.Covered 6 scheme{p} guard {bits} :=\n  {proof}\n'
        n = f'narrowResolved{p}'
        yield ('resolve',p), n, f'''theorem {n} : Star.Resolved 6 {self.key} (pool.extend plan {p}) guard {p} :=
  Payments.Pairs.resolved (rot:=rotation6) rotation6_ok patterns6 scheme{p} (pool.extend plan {p})
    guard {p} narrowPaid{p} (by kernel_check_true) (by kernel_check_true) narrowCovered{p}
'''
