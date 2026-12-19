"""Share kernel reductions of the same spectra over adjacent syndrome images."""
import re


def _expression(rows):
    if len(rows) == 1:
        return rows[0][1]
    m = len(rows)//2
    a = _expression(rows[:m])
    b = _expression(rows[m:])
    return f"({a} &&\n    {b})"


def _projections(rows, ref):
    if len(rows) == 1:
        yield rows[0][0], ref
        return
    m = len(rows)//2
    yield from _projections(rows[:m], f"(Bool.and_eq_true_iff.mp {ref}).1")
    yield from _projections(rows[m:], f"(Bool.and_eq_true_iff.mp {ref}).2")


def contractions(text, rank):
    """Move the tests after their inputs, then check each group as one conjunction."""
    pattern = re.compile(
        r"^private theorem ok(\d+) :\s+(LocalDoubleCut\.(?:Five|Six|Contraction|FiveFrame)\.test .*?)"
        r" = true :=\s+by\s+(?:apply LocalDoubleCut\.\w+\.test_of_(stacked|sparse)\s+)?"
        r"kernel_check_true\n\nprivate theorem resolved\1 : .*?\n\n", re.M | re.S)
    groups = {}
    proofs = {}
    for m in pattern.finditer(text):
        index = int(m[1])
        test = m[2]
        if m[3]:
            test = test.replace(".test ", "." + m[3] + "Test ", 1)
        if index < 51:
            group = (0 if index < 16 else 16 + (index-16)//12)
        else:
            group = 51 + (index - 51)//(4 if rank == 4 else 1)
        groups.setdefault(group, []).append((index, test))
        proofs[index] = m[0]

    def block(rows):
        if len(rows) == 1:
            return proofs[rows[0][0]]
        name = f"shared{rows[0][0]}"
        out = f"private theorem {name} :\n    {_expression(rows)} = true := by kernel_check_true\n\n"
        for i, ref in _projections(rows, name):
            out += proofs[i].replace("kernel_check_true", "exact " + ref)
        return out

    stripped = pattern.sub("", text)
    if not groups:
        return text
    at = stripped.index("private def bank : Star.Bank")
    blocks = "".join(block(rows) for rows in groups.values())
    return stripped[:at] + blocks + stripped[at:]
