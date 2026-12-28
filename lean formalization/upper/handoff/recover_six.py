"""Propose independent price, pivot and surviving-address checks for Six.test."""
from ast import literal_eval
from functools import lru_cache,reduce
from operator import xor
import re

import recover_values as masks

N = 1 << 15
ALL = (1 << N) - 1
PRICE_GROUP = 3
PIVOT_GROUP = 4
VISIT_GROUP = 128
VISITS_PER_MODULE = 4


def certificates(text):
    # The three-dimensional syndrome image uses only dimension-three stars.
    return masks.certificates(text.split('theorem valid :', 1)[0], 3)


@lru_cache(maxsize=8)
def lanes(s):
    blocks = [5 * i for i in range(3) if (s >> i) & 1]
    low = bytes(reduce(xor, (x >> b for b in blocks), 0) & 31 for x in range(N))
    result = bytearray(4 * N)
    for b in range(4):
        result[b::4] = low.translate(bytes(4 * j + b for j in range(32)) + bytes(224))
    return bytes(result)


def paid(basis, certificate):
    f = masks.spectrum(*certificate)
    # Eight summands each contain an offset of 2^27.
    words = int.from_bytes((1 << 30).to_bytes(4, 'little') * N, 'little')
    labels = [0]
    for x in basis:
        labels += [v ^ x for v in labels]
    assert len(labels) == 8
    for s, label in enumerate(labels):
        lookup = b''.join((f[16 * j + label] + (1 << 27)).to_bytes(4, 'little')
                          for j in range(32))
        words += int.from_bytes(lanes(s).translate(lookup + bytes(128)), 'little')
    top = words.to_bytes(4 * N, 'little')[3::4]
    return masks.union(int.from_bytes(top[i::8].translate(bytes(128) + bytes([1 << i]) * 128), 'little')
                       for i in range(8))


def columns(table):
    _, base, upper, blocks = table
    if not len(base) == len(upper) == len(blocks) == 15:
        raise ValueError('Expected fifteen edge columns')
    v = []
    for a, high, selected in zip(base, upper, blocks):
        row = []
        for j in range(5):
            entry = ALL if (a >> j) & 1 else 0
            for b in selected:
                entry ^= masks.coordinate(5 * b + j) & ALL
            row.append(entry)
        row.append(ALL if high else 0)
        v.append(row)
    return v


def det(x, y):
    return (x[4] & y[5]) ^ (x[5] & y[4])


def reject(v, p):
    a, b = (v[i] for i in p)
    occupied = [0] * 16
    for row in v:
        left, right = det(row, b), det(a, row)
        values = [ALL]
        for j in range(4):
            plane = row[j] ^ (left & a[j]) ^ (right & b[j])
            values = [x & (ALL ^ plane) for x in values] + [x & plane for x in values]
        for i, x in enumerate(values):
            occupied[i] |= x
    ok = masks.union(ALL ^ masks.union(occupied[k] for k in xs) for xs in masks.holes())
    return det(a, b) & (ALL ^ ok)


def extract(text, p):
    def read(name):
        return text.split(f'def {name}{p} : ', 1)[1].split(' := ', 1)[1].splitlines()[0]
    basis = literal_eval(read('scheme')[1:].split('], ', 1)[0] + ']')
    table = literal_eval('(' + read('six')[1:-1].replace('!', '').replace('false', 'False')
                         .replace('true', 'True') + ')')
    pivots = literal_eval(read('ps'))
    indices = literal_eval(read('entry').split(', ', 1)[1].rsplit(', ', 1)[0])
    return basis, columns(table), pivots, indices


def join(items, combine):
    while len(items) > 1:
        pairs = []
        for i in range(1, len(items), 2):
            a, x = items[i - 1]
            b, y = items[i]
            pairs.append((f'({a} ||| {b})', f'({combine} {x} {y})'))
        if len(items) % 2:
            pairs.append(items[-1])
        items = pairs
    return items[0]


def checked(name, expr, value):
    return f'''noncomputable def {name} : ℕ := {hex(value)}
theorem {name}_ok : ({expr} == {name}) = true := by kernel_check_true
'''


def checks(label, call, data, width, evaluate, combine):
    items, body, total = [], '', 0
    for start in range(0, max(len(data), 1), width):
        group = data[start:start + width]
        value = masks.union(evaluate(x) for x in group)
        total |= value
        name = f'{label}_{start // width}'
        body += checked(name, f'{call} {group}', value)
        items.append((name, name + '_ok'))
    amount, proof = join(items, combine)
    body += f'noncomputable def {label} : ℕ := {amount}\n'
    return body, proof, total


def group_data(p, basis, v, pivots, indices, certs):
    prefix = f'sixPaid{p}'
    call = f'Steps.prices grid5.rotate entry{p} (pool.extend plan {p})'
    price_body, proof, paid_bits = checks(prefix, call, indices, PRICE_GROUP,
                                          lambda j: paid(basis, certs[j]), 'Steps.append')
    price_body += f'''theorem {prefix}_ok : ({call} entry{p}.indices == {prefix}) = true :=
  Steps.reindex {proof} rfl
'''
    label = f'sixRejected{p}'
    call = f'Steps.rejected six{p}'
    pivot_body, proof, bad_bits = checks(label, call, pivots, PIVOT_GROUP,
                                         lambda z: reject(v, z), 'Steps.rejected_append')
    pivot_body += f'''theorem {label}_ok : ({call} ps{p} == {label}) = true :=
  Steps.rejected_reindex {proof} ps{p} rfl
'''
    zero = masks.union(ALL ^ masks.union(row) for row in v)
    pivot_body += checked(f'sixLoops{p}', f'Steps.loopMask six{p}', zero)
    return price_body, pivot_body, ALL ^ (zero | paid_bits | bad_bits)


def modules(source, proof, certs, k, p):
    """Yield independent proofs followed by the original proper-image conclusion."""
    basis, matrix, pivots, ids = extract(source, p)
    prices, bad, live = group_data(p, basis, matrix, pivots, ids, certs)
    yield f'Six{p}Masks', prices + bad
    blocks, verified = [], []
    addresses = [i for i in range(N) if (live >> i) & 1]
    for i in range(0, max(len(addresses), 1), VISIT_GROUP):
        bits = sum(1 << j for j in addresses[i:i + VISIT_GROUP])
        label = f'sixLive{p}_{i // VISIT_GROUP}'
        blocks.append(f'''noncomputable def {label} : ℕ := {hex(bits)}
theorem {label}_ok : Parts.block (Steps.visit entry{p} guard) 15 0 {label} = true :=
  by kernel_check_true
''')
        verified.append((label, label + '_ok'))
    for i in range(0, len(blocks), VISITS_PER_MODULE):
        yield f'Six{p}Visits{i // VISITS_PER_MODULE:03}', ''.join(blocks[i:i + VISITS_PER_MODULE])
    live_value, live_proof = join(verified, 'Parts.merge')
    start = proof.index(f'theorem ok{p} :')
    goal = proof[start:proof.index(' = true :=', start)]
    result = proof[proof.index(f'theorem resolved{p} :', start):]
    if 'LocalDoubleCut.Six.test grid5.rotate' not in goal:
        raise ValueError('Expected the full original Six.test')
    yield f'Six{p}Final', f'''noncomputable def sixBits{p} : ℕ := {live_value}
theorem sixValid{p} : Steps.valid {k} six{p} entry{p} {p} = true := by kernel_check_true
theorem sixSame{p} :
    (Steps.balance six{p} ps{p} sixPaid{p} == sixBits{p}) = true :=
  Steps.balanced six{p} ps{p} sixPaid{p} sixRejected{p} sixLoops{p} sixBits{p}
    sixRejected{p}_ok sixLoops{p}_ok (by kernel_check_true)
{goal} = true :=
  Steps.checked patterns5 grid5.rotate {k} six{p} ps{p} entry{p} (pool.extend plan {p})
    guard {p} sixPaid{p} sixBits{p} sixValid{p} sixPaid{p}_ok sixSame{p}
    {live_proof}
''' + result


def batches(source, proof, certs, k, p):
    """Keep small images in one module and expose large visits for parallel checking."""
    parts = list(modules(source, proof, certs, k, p))
    if len(parts) <= 4:
        yield f'Six{p}Final', ''.join(text for _, text in parts)
        return
    yield from parts
