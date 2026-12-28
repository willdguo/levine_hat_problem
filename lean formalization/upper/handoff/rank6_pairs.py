"""Emit independent packed index / pointer proofs for residual rank-six images.

The Python allocation is a hint only. Lean recomputes the guard on the cut
mask for each proposed pair and the exact union of the accepted index bits.
"""


def packed_pairs(bits, pointer):
    """Store a low 18-bit index and a high 32-bit pointer in each 50-bit row."""
    if bits <= 0 or bits.bit_length() > 1 << 18:
        raise ValueError('Invalid 18-bit residual set')
    value, count = 0, 0
    while bits:
        hit = bits & -bits
        j = hit.bit_length() - 1
        ptr = pointer(j)
        if not 0 <= ptr < 1 << 32:
            raise ValueError('Pointer is outside the 32-bit format')
        value |= ((ptr << 18) | j) << (50 * count)
        count += 1
        bits ^= hit
    return count, value


def literal(value, step=8192):
    """Bound the length of individual Lean hex literals."""
    if value.bit_length() <= step:
        return hex(value)
    shift = ((value.bit_length() - 1) // step) * step
    term = hex(value >> shift)
    rest = 0
    while shift:
        shift -= step
        rest += step
        chunk = (value >> shift) & ((1 << step) - 1)
        if chunk or not shift:
            term = f'({term} <<< {rest})'
            if chunk:
                term = f'({term} ||| {chunk:#x})'
            rest = 0
    return term


def emit(p, masks, pointer):
    """Return the declarations replacing a rank-six Payments.test reduction."""
    name = f'rest{p}'
    defs = [f'noncomputable def {name}_visit := Payments.Pairs.Covered 6 scheme{p} guard']
    checks, layer = [], []
    for i, bits in enumerate(masks):
        key = f'{name}_bits{i}'
        count, code = packed_pairs(bits, pointer)
        defs.append(f'noncomputable def {key} : ℕ := {literal(bits)}')
        defs.append(f'noncomputable def {key}_pairs : ℕ := {literal(code)}')
        checks.append(f'''theorem {key}_ok : {name}_visit {key} :=
  Payments.Pairs.of_test patterns6 {count} {key}_pairs (by kernel_check_true)''')
        layer.append((key, key + '_ok'))
    if not layer:
        raise ValueError('Empty residual set')
    while len(layer) != 1:
        combined = []
        for j in range(0, len(layer)-1, 2):
            a, left = layer[j]
            b, right = layer[j+1]
            combined.append((f'({a} ||| {b})', f'(Payments.Pairs.merge {left} {right})'))
        if len(layer) % 2:
            combined.append(layer[-1])
        layer = combined
    bits, proof = layer[0]
    defs.append(f'''noncomputable def {name}_mask : ℕ := {bits}
theorem {name}_mask_ok : (((2^(2^18)-1) ^^^ covered{p}) == {name}_mask) = true :=
  by kernel_check_true''')
    checks.append(f'''theorem {name}_scan : {name}_visit {name}_mask :=
  {proof}
theorem {name} : scheme{p}.valid 6 {p} = true :=
  by kernel_check_true''')
    return '\n'.join(defs + checks)


def wrap(p, text):
    """Consume the checked pair cover instead of the scalar address scan."""
    old = f'''  Payments.resolved (rot:=rotation6) rotation6_ok patterns6 scheme{p} (pool.extend plan {p})
    guard addr{p} {p} covered{p}_paid rest{p}'''
    new = f'''  Payments.Pairs.resolved (rot:=rotation6) rotation6_ok patterns6 scheme{p} (pool.extend plan {p})
    guard {p} covered{p}_paid rest{p} rest{p}_mask_ok rest{p}_scan'''
    needle = f'guard addr{p} {p} covered{p}_paid rest{p}'
    if needle in text and text.count(old) != 1:
        raise ValueError(f'Unexpected scan consumer at image {p}')
    return text.replace(old, new)
