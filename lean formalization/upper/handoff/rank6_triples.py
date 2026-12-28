"""Use the three-block price merger for the dense rank-six payment declarations."""
import re

DENSE = re.compile(
    r'(?m)^theorem pay(\d+)_(\d+)_ok : Payments.check rotation6 scheme\1 '
    r'\(pool.extend plan \1\) \[([0-9, ]+)\] pay\1_\2 = true :=\n  by kernel_check_true$')
LARGE = re.compile(r'(?m)^(noncomputable def pay\d+_\d+ : ℕ := )(0x[0-9a-f]{4096,})$')


def optimize(text, seen):
    """Call after scan plan parsing. The predecessor import must stay first."""
    from rank6_pairs import literal
    initial = not seen

    def rewrite(m):
        p = int(m[1])
        valid = f'triple{p}_ok'
        prefix = ''
        if p not in seen:
            seen.add(p)
            prefix = f'theorem {valid} : Payments.Triple.valid scheme{p} = true :=\n  by kernel_check_true\n'
        return prefix + m[0].split('\n',1)[0] + f'\n  Payments.Triple.checked rotation6_ok {valid} (by kernel_check_true)'

    result = DENSE.sub(rewrite, text)
    if initial and seen:
        previous, rest = result.split('\n',1)
        if not previous.startswith('import '):
            raise ValueError('Missing predecessor import for triple merge')
        result = previous + '\nimport Levine.ChartWalshTripleMerge\n' + rest
    return LARGE.sub(lambda m: m[1] + literal(int(m[2],16)), result)
