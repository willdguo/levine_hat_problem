"""Regenerate a group of Walsh proofs, sharing the Lean imports.

For example, from the upper project run
    python3 -B handoff/star_batch.py 4/3357 2362 3544 3095
to compare the proposals to the checked-in module. Use --write for a new
group. This is discovery only. Check the resulting Lean module and the
axioms of its index before counting any of the cases.

Use --audit-index to compare both proof indices with their imports. Add
--replay to also regenerate every grouped proposal in a temporary folder.
The comparison is a packaging test and is independent of Lean's proofs.
"""
from argparse import ArgumentParser
from pathlib import Path
import re
from tempfile import TemporaryDirectory

from adaptive_walsh import OUT, data
from star_walsh import emit
from image_walsh import SEPARATE_IMAGES
from pack_chart import expand, replay_index


def fixed_inputs(rank, key):
    """Pack an extra graph search when a residual space can actually occur."""
    import fixed_signed as signed
    from fixed_space import FIXED

    root = f"Chart{rank}_{key}Relabel"
    files = signed.grouped(signed.all_sources(rank, key, FIXED[rank, key]), rank, key)
    imports, bodies, seen = [], [], set()

    def visit(name):
        if name in seen:
            return
        header, body = files[name].split("\n\n", 1)
        for line in header.splitlines():
            target = line.removeprefix("import Levine.FixedSpaces.")
            if target in files:
                visit(target)
            elif line.startswith("import "):
                if line not in imports:
                    imports.append(line)
            else:
                raise ValueError(f"unexpected input in {name}: {line}")
        bodies.append(body.strip())
        seen.add(name)

    visit(root)
    return imports, bodies


def propose(rank, keys, *, compact=False, use_pages=True):
    rows, weights = data()
    imports = ["import Levine.MiddleRankIndex"]
    bodies = []
    with TemporaryDirectory() as tmp:
        for key in keys:
            count = len(rows[rank, key][2])
            if rank not in (4, 5, 6) or count not in (51, 66, 67):
                raise ValueError(f"unsupported image count {count} in {rank}/{key}")
            options = dict(
                frames=rank == 4 and count >= 66,
                five_frames=rank == 5 and count >= 66,
                stacked_occupancy=rank in (4, 5) and count >= 66,
                lift_orbits=rank == 4 and count == 67,
                page_descent=rank == 6 and count == 67,
                # Keep large three-dimensional image price checks separate.
                partial_prices=rank == 6 and (count == 67 or key in SEPARATE_IMAGES),
                priced_packets=True, share=True, orbit=True, image_orbits=True)
            # A chart with a known fixed-space search may also have a
            # shorter, purely numerical proof. Try the latter first.
            # Case 4/2195 was checked with its graph search before the
            # numerical search acquired a second solution. Retain the
            # original choice so that replay matches the Lean source.
            fixed = (rank, key) == (4, 2195)
            if not fixed:
                try:
                    emit(rows, weights, rank, key, Path(tmp), **options)
                except ValueError as error:
                    from fixed_space import FIXED
                    if ((rank, key) not in FIXED or rank not in (4, 5) or count < 66 or
                            not str(error).startswith("no loss certificate for ")):
                        raise
                    fixed = True
            if fixed:
                emit(rows, weights, rank, key, Path(tmp), fixed=True, **options)
            path = Path(tmp) / f"SignedPivot{rank}_{key}.lean"
            namespace = "namespace Levine.ChartWalshPrice."
            header, body = path.read_text().split(namespace, 1)
            if fixed and not (OUT.parent / "FixedSpaces" / f"Chart{rank}_{key}Relabel.lean").exists():
                more, certificates = fixed_inputs(rank, key)
                bodies.extend(certificates)
                header = header.replace(f"import Levine.FixedSpaces.Chart{rank}_{key}Relabel\n", "")
                header += "\n" + "\n".join(more)
            for line in header.splitlines():
                if line.strip() and line not in imports:
                    if not line.startswith("import "):
                        raise ValueError(f"unexpected header in {path}")
                    imports.append(line)
            bodies.append(namespace + body.strip())

    if compact:
        # The checker reduces these in the kernel. They need no runtime code.
        bodies = [re.sub(r"^private def ", "private noncomputable def ", body, flags=re.M)
                  if body.startswith("namespace Levine.ChartWalshPrice.") else body
                  for body in bodies]
    name = f"StarBatch{rank}_{keys[0]}"
    title = f"Levine.ChartWalshPrice.{name}"
    entries = ",\n  ".join(
        f"Verified.single (r := {rank}) (k := {k}) SignedPivot{rank}_{k}.checked"
        for k in keys
    )
    index = f"""namespace {title}
open MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def index : Verified {rank} := Verified.ofList [
  {entries}]

end {title}
"""
    text = "\n\n".join(["\n".join(imports), *bodies, index])
    # For very large single charts the parity systems have their own
    # compiled files. Check their exact source before using the import.
    if use_pages and compact and len(keys) == 1:
        directory = OUT.parent / "FixedSpaces"
        if (directory / f"Batch{rank}_{keys[0]}.lean").is_file():
            from polar_pages import split
            text, files = split(text)
            for stem, body in files.items():
                if (directory / (stem + ".lean")).read_text() != body:
                    raise ValueError(f"different parity proof in {stem}")
    if compact and use_pages and len(keys) == 1 and (OUT / (name + "Parts")).is_dir():
        if rank == 6:
            from rank6_full import replay
        elif rank == 5:
            from split_five import replay
        else:
            raise ValueError(f"Unexpected split chart {name}")
        text = replay(OUT, keys[0], text)
    return OUT / f"{name}.lean", text


def separate_chart(module):
    """Follow the split rank-six proof and locate its one public theorem."""
    match = re.fullmatch(r"SignedPivot6_(\d+)", module)
    if not match:
        raise ValueError(f"no chart proofs in {module}")
    key = match[1]
    root = "Levine.ChartWalshData." + module
    namespace = "Levine.ChartWalshPrice." + module
    expected = f"theorem checked : PhysicalChartRanks.Checked (Archive.basis 6 {key}) :="
    visiting, seen = set(), set()
    proofs = []

    def visit(name):
        if name in seen:
            return
        if name in visiting:
            raise ValueError(f"cycle in {name}")
        visiting.add(name)
        path = OUT.joinpath(*name.split(".")[2:]).with_suffix(".lean")
        scope = []
        for line in path.read_text().splitlines():
            if line.startswith("import Levine.ChartWalshData."):
                target = line.removeprefix("import ")
                if not re.fullmatch(re.escape(root) + r"[A-Z]\w*(?:\.\w+)+", target):
                    raise ValueError(f"unexpected chart dependency {target}")
                visit(target)
            elif line.startswith("namespace "):
                scope.append(line.split()[1])
            elif line.startswith("end "):
                scope.pop()
            elif line.startswith("theorem checked "):
                if ".".join(scope) != namespace or line != expected:
                    raise ValueError(f"inconsistent chart theorem in {name}")
                proofs.append(name)
        if scope:
            raise ValueError(f"unclosed namespace in {name}")
        visiting.remove(name)
        seen.add(name)

    visit(root)
    if len(proofs) != 1:
        raise ValueError(f"expected one checked theorem for {module}")
    return module, "6", key


def audit_index(replay):
    """Ensure the modules contain precisely the cases in the index, once each."""
    source = (OUT.parent / "GraphBatch.lean").read_text()
    entries = re.findall(r"⟨(\d+), ((?:Mixed|SignedPivot)(\d+)_(\d+))\.checked⟩", source)
    expected = {}
    for key, name, rank, suffix in entries:
        item = (int(rank), int(key))
        if item in expected or key != suffix:
            raise ValueError(f"duplicate or inconsistent entry {name}")
        expected[item] = name
    if not expected or len(expected) != source.count(".checked⟩"):
        raise ValueError("unrecognized index entry")

    found = {}
    modules = re.findall(r"^import Levine\.ChartWalshData\.(\w+)$", source, re.M)
    for module in modules:
        path = OUT / f"{module}.lean"
        text = path.read_text()
        proofs = re.findall(
            r"^namespace Levine\.ChartWalshPrice\.((?:Mixed|SignedPivot)(\d+)_(\d+))$",
            text, re.M)
        if not proofs:
            proofs = [separate_chart(module)]
        for name, rank, key in proofs:
            item = (int(rank), int(key))
            if item in found:
                raise ValueError(f"{name} occurs in more than one module")
            found[item] = name
        if replay and module.startswith("StarBatch"):
            keys = [int(key) for _, _, key in proofs]
            compact = "private noncomputable def " in text or (OUT / (module + "Parts")).is_dir()
            if propose(int(proofs[0][1]), keys, compact=compact) != (path, text):
                raise ValueError(f"could not reproduce {path.name}")
    if expected != found:
        raise ValueError(f"index mismatch: {set(expected.items()) ^ set(found.items())}")
    archived = replay_index()
    shared = found.keys() & archived.keys()
    if shared:
        raise ValueError(f"replayed and new cases overlap: {sorted(shared)}")
    parts = 0
    for (rank, key), name in archived.items():
        text, count = expand(name)
        parts += count
        if f"theorem checked : PhysicalChartRanks.Checked (Archive.basis {rank} {key})" not in text:
            raise ValueError(f"missing archived theorem in {name}")
    print(f"Matched {len(found)} distinct chart proofs across {len(modules)} modules.")
    print(f"Matched {len(archived)} separate archived charts across {parts} source files.")


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--audit-index", action="store_true")
    parser.add_argument("--replay", action="store_true")
    parser.add_argument("--compact", action="store_true",
                        help="omit runtime code for kernel-only certificate data")
    parser.add_argument("first", metavar="RANK/ID", nargs="?")
    parser.add_argument("others", metavar="ID", type=int, nargs="*")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    if args.audit_index:
        if args.first or args.write or args.compact:
            parser.error("--audit-index does not take case IDs, --compact or --write")
        audit_index(args.replay)
        return
    if not args.first or args.replay:
        parser.error("provide RANK/ID or use --audit-index [--replay]")
    rank, first = map(int, args.first.split("/"))
    keys = [first, *args.others]
    if len(keys) != len(set(keys)):
        parser.error("duplicate ID")
    if args.write:
        for key in keys:
            if (OUT / f"SignedPivot{rank}_{key}.lean").is_file():
                parser.error(f"the existing chart for {rank}/{key} already owns that theorem name")
    path, text = propose(rank, keys, compact=args.compact)
    if args.write:
        with path.open("x") as out:
            out.write(text)
    elif path.read_text() != text:
        raise SystemExit(f"proposal differs from {path.name}")
    print(path.name)


if __name__ == "__main__":
    main()
