"""Copy durable research into a separate checkout of the GitHub checkpoint branch."""
import argparse
from collections import Counter
from pathlib import Path
import shutil
import subprocess


SOURCE = Path(__file__).resolve().parents[3]
CAMPAIGN = Path("CAMPAIGN_035_20261026")
ROUTES = CAMPAIGN / "ROUTES"
TREES = (ROUTES / "AFFINE_CONTINUATION_20261126", ROUTES / "SHARP_20261201")
LEDGERS = ("RUN_STATE.md", "PROVED.md", "FAILED.md", "REGISTRY.md", "STATEMENT.md")
FORMATS = {".md", ".py", ".cpp", ".cc", ".c", ".h", ".sh", ".txt", ".in", ".json", ".jsonl",
           ".tex", ".pdf", ".gz", ".npz", ".zip"}


def files():
    for name in LEDGERS:
        yield SOURCE / CAMPAIGN / name
    for tree in TREES:
        for file in sorted((SOURCE / tree).rglob("*")):
            parts = file.relative_to(SOURCE / tree).parts
            if any(p.startswith(".") or p=="__pycache__" for p in parts):
                continue
            if not file.is_symlink() and file.is_file() and (
                file.suffix in FORMATS or file.name.startswith("SHA256SUMS")
            ):
                yield file


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("checkout",type=Path)
    dest=ap.parse_args().checkout.resolve(strict=True)
    top=subprocess.check_output(["git","-C",str(dest),"rev-parse","--show-toplevel"],text=True).strip()
    branch=subprocess.check_output(["git","-C",str(dest),"branch","--show-current"],text=True).strip()
    if Path(top).resolve()!=dest or dest==SOURCE or branch!="codex/levine-checkpoints":
        raise SystemExit("Select the separate worktree on codex/levine-checkpoints.")
    counts=Counter()
    for file in files():
        rel=file.relative_to(SOURCE)
        target=dest/rel
        if target.resolve().is_relative_to(dest) is False or target.is_symlink():
            raise ValueError(f"Unexpected destination for {rel}")
        data=file.read_bytes()
        if target.exists() and target.read_bytes()==data:
            continue
        target.parent.mkdir(parents=True,exist_ok=True)
        target.write_bytes(data)
        shutil.copymode(file,target)
        counts[file.suffix or "(no suffix)"]+=1
    print(f"Copied {sum(counts.values())} new or changed research files.")


if __name__=="__main__":
    main()
