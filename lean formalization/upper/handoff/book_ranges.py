"""Regenerate explicit joins of the large residual book ledgers.

Every leaf theorem comes from a range check. Explicit
middle indices let Lean compare the local endpoints without reducing a
preceding batch. The regenerated proofs are independent of Python.
"""

from pathlib import Path
import re


ROOT = Path(__file__).resolve().parents[1] / "Levine"
RANGES = ROOT / "BookPriceWindows"
CHECKS = ROOT / "ResidualTransfers"


def join_batch(file):
    text = file.read_text()
    match = re.search(
        r"theorem arithmetic : (\w+)\.batch (\d+ \d+ base ledger \d+) 0 (\d+) = true :=", text
    )
    if not match:
        return False
    engine, args, total = match.groups()
    parts = []
    for part in re.findall(r"^import Levine\.BookPriceWindows\.(\w+)$", text, re.M):
        source = (RANGES / (part + ".lean")).read_text()
        source = re.sub(r"check_(?:cached|tagged)_range (\w+) \(", r"check_ledger_range \1 (Projected, ", source)
        command = re.search(
            r"check_ledger_range (\w+) \((\w+), (\d+), (\d+), base, ledger\) (\d+) (\d+) (\d+)",
            source
        )
        if not command:
            raise ValueError(f"unexpected window command in {part}")
        name, kind, n, axis, step, start, size = command.groups()
        if kind != engine or args != f"{n} {axis} base ledger {step}":
            raise ValueError(f"wrong batch parameters in {part}")
        parts.append((int(start), int(size), name))
    terms = []

    def combine(xs):
        if len(xs) == 1:
            return xs[0]
        half = len(xs) // 2
        start, a, lhs = combine(xs[:half])
        mid, b, rhs = combine(xs[half:])
        if start + a != mid:
            raise ValueError(f"nonadjacent windows in {file}")
        root = len(xs) == len(parts)
        name = "arithmetic" if root else f"from{start}To{mid + b}"
        prefix = "" if root else "private "
        terms.append(
            f"{prefix}theorem {name} : {engine}.batch {args} {start} {a+b} = true :=\n"
            f"  {engine}.append_exact (start := {start}) (middle := {mid}) "
            f"(a := {a}) (b := {b}) (total := {a+b})\n"
            f"    {lhs} {rhs} rfl rfl"
        )
        return start, a+b, name

    if len(parts) < 2 or combine(parts) != (0, int(total), "arithmetic"):
        raise ValueError(f"wrong coverage in {file}")
    before = text[:match.start()].split("private theorem from", 1)[0]
    after = text[match.end():].split("\n\n", 1)[1]
    extra = "import Levine.ResidualTransfers.ExactAppend\n"
    if extra not in before:
        before = extra + before
    result = before + "\n\n".join(terms) + "\n\n" + after
    if result != text:
        file.write_text(result)
    return True


if __name__ == "__main__":
    count = sum(join_batch(file) for file in sorted(CHECKS.glob("Check*.lean")))
    print(f"Verified indices of {count} segmented ledgers")
