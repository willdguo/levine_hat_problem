"""Prove large ticket windows by dyadic subdivision in the same Lean module."""
from pathlib import Path
import hashlib
import re
from functools import lru_cache

JOIN = """
private theorem join_windows {n : Nat} {a : Fin 3} {b : Int} {L : PriceSearch.PriceLedger}
    {step j : Nat}
    (x : Machine.window n a b L step (2*j) = true)
    (y : Machine.window n a b L step (2*j+1) = true) :
    Machine.window n a b L (2*step) j = true := by
  simp only [Machine.window, List.all_eq_true, List.mem_range] at x y ⊢
  intro i hi
  by_cases h : i < step
  · rw [show 2*step*j = step*(2*j) by rw [Nat.mul_comm 2 step, Nat.mul_assoc]]
    exact x i h
  · rw [show 2*step*j+i = step*(2*j+1)+(i-step) by
          rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm step 2]
          omega]
    exact y (i-step) (by omega)

"""
INTEGER = re.compile(
    r'(?m)^private theorem (w\d+_\d+) : (Machine.window (\d+) \d+ Numbers\.base\d+ PriceData\.ledger\d+) '
    r'96 (\d+)=true := by decide \+kernel$')


def window(name, prefix, dimension, offset, tactic, statement):
    # Split 96 tickets into equal windows. Absolute ticket offsets stay unchanged.
    width = 96 >> min(max(dimension - 9, 1), 5)
    lines = []

    def prove(step, j):
        if step == width:
            leaf = f'{name}_piece{j}'
            lines.append(f'private theorem {leaf} : {prefix} {step} {j}=true := by {tactic}')
            return leaf
        half = step // 2
        x = prove(half, 2*j)
        y = prove(half, 2*j+1)
        return f'(join_windows (step := {half}) (j := {j}) {x} {y})'

    proof = prove(96, offset)
    lines.append(f'{statement} :=\n  {proof}')
    return '\n'.join(lines)


def integer(text):
    def replace(m):
        name, prefix, n, offset = m.groups()
        return window(name, prefix, int(n), int(offset), 'decide +kernel', m[0].split(' :=')[0])
    rewritten, count = INTEGER.subn(replace, text)
    if not count or count != text.count('Machine.window '):
        raise ValueError('Unexpected integer window')
    start = rewritten.index('private theorem ')
    return rewritten[:start] + JOIN + rewritten[start:]


LEDGER = re.compile(
    r'(?m)^check_ledger_range (\w+) \((Machine|Projected), (\d+), (\d+), '
    r'([\w.]+), ([\w.]+)\) 96 (\d+) (\d+)$')


def ranges(text):
    # Mirror check_ledger_range from Levine.ResidualTransfers.WindowRanges.
    # Only private subwindows change. Each public batch retains its absolute offset.
    h = LEDGER.search(text)
    if h is None:
        if 'check_ledger_range ' in text:
            raise ValueError('Unexpected ledger range')
        return text
    if int(h[3]) < 10:
        return text
    result, engine, n, axis, base, ledger, offset, count = h.groups()
    args = f'{n} {axis} {base} {ledger}'
    batch = f'{engine}.batch {args} 96 {offset}'
    prefix = f'{engine}.window {args}'
    prior = result + '_initial'
    out = [JOIN.replace('Machine.window', engine + '.window'),
           f'private theorem {prior} : {batch} 0 = true := rfl']
    for j in range(int(count)):
        k = int(offset) + j
        ok = f'{result}_window{j}'
        acc = f'{result}_through{j}'
        claim = f'private theorem {ok} : {prefix} 96 {k} = true'
        out.append(window(ok, prefix, int(n)+1, k, 'kernel_check_true', claim))
        out.append(f'private theorem {acc} : {batch} {j+1} = true := {engine}.grow {prior} {ok}')
        prior = acc
    out.append(f'theorem {result} : {batch} {count} = true := {prior}')
    return text[:h.start()] + '\n'.join(out) + text[h.end():]


@lru_cache(maxsize=1)
def derived_inputs():
    raw = Path(__file__).with_name('ci_book_windows.tsv').read_bytes()
    if hashlib.sha256(raw).hexdigest() != '633ee29343b4287e34e770cdd6b5cae0fb1ce0b9664779e72d5b043d3e6a96e0':
        raise ValueError('Changed book specialization inventory')
    digests = {m: h for h, m in (line.split('\t') for line in raw.decode().splitlines())}
    if len(digests) != 227:
        raise ValueError('Incorrect number of specialized modules')
    return digests


def render(module, source, output):
    expected = derived_inputs().get(module)
    if expected is None:
        return Path('.')
    if module.startswith('Levine.BookPairInteger.'):
        result = integer(source.read_text())
    elif module.startswith('Levine.BookPriceWindows.'):
        result = ranges(source.read_text())
    else:
        raise ValueError('Unknown book specialization ' + module)
    if hashlib.sha256(result.encode()).hexdigest() != expected:
        raise ValueError('Changed generated proof ' + module)
    root = output / 'sources'
    dest = root / source
    dest.parent.mkdir(exist_ok=True, parents=True)
    dest.write_text(result)
    print('Generated', module, hashlib.sha256(result.encode()).hexdigest(), flush=True)
    return root
