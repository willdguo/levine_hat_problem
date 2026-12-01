"""Package the three completed bridge components with the two mathematical proofs."""
import argparse
import base64
from hashlib import sha256
from io import BytesIO
import json
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo


HERE = Path(__file__).resolve().parent
ROUTE = HERE.parent
BANDS = (("bridge_central", "central_bands"), ("bridge_upper", "upper_bands"),
         ("bridge_far", "far_bands"))


def archive():
    files = {"verify_bound.py": (HERE / "verify_bound.py").read_bytes()}
    for folder, name in BANDS:
        root = ROUTE / folder / name
        if not (root / "verify.py").is_file():
            raise ValueError(f"Missing bridge replay component {name}")
        for path in sorted(root.rglob("*")):
            if path.is_file() and path.suffix in (".py", ".gz", ".json", ".zip"):
                files[str(Path(name) / path.relative_to(root))] = path.read_bytes()
    items = {name: sha256(data).hexdigest() for name, data in files.items()}
    files["MANIFEST.json"] = (json.dumps(items, sort_keys=True, indent=2) + "\n").encode()
    buffer = BytesIO()
    with ZipFile(buffer, "w") as bundle:
        for name, data in sorted(files.items()):
            info = ZipInfo(name)
            info.create_system = 3
            info.external_attr = 0o100644 << 16
            bundle.writestr(info, data, compress_type=ZIP_DEFLATED, compresslevel=9)
    return buffer.getvalue()


def manuscript():
    previous = (ROUTE / "MILESTONE_02/levine-bound.tex").read_text().split(r"\section{Exact value for triangle output graphs}")[0]
    five = (ROUTE / "finite_five/five-hat-bound.tex").read_text()
    previous = previous.replace(r"\newtheorem{lemma}[theorem]{Lemma}", r"""\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{corollary}[theorem]{Corollary}
\newcommand{\Prb}{\mathbb P}
\usepackage{embedfile}
\raggedbottom""")
    old_title_start = previous.index(r"\title{")
    title_end = previous.index(r"\def\checkpoint", old_title_start)
    previous = previous[:old_title_start] + r"""\title{An unrestricted upper bound and the sharp five-hat value\\
for Levine's two-player hat problem}
""" + previous[title_end:]
    previous = previous.replace("A sharp seven-twentieths bound for triangle output graphs in Levine's hat game",
                                "An upper bound for Levine's two-player hat problem")
    previous = previous.replace("An unrestricted 0.351775 upper bound and a sharp triangle case for Levine's two-player hat problem",
                                "An unrestricted upper bound and the sharp five-hat value for Levine's two-player hat problem")
    previous = previous.replace(r"\frac{14071}{40000}=0.351775",
                                r"\frac{562839999}{1600000000}=0.351774999375")
    start = previous.index("The upper bound improves")
    end = previous.index(r"\section{Antipodal pairs", start)
    previous = previous[:start] + r"""This improves the \href{\checkpoint}{November 19 unrestricted upper bound}
by \(10001/1600000000\) and the preceding \(0.351775\) certificate by
\(1/1600000000\). The gap above the attaining strategy is
\(2839999/1600000000\). The numerical proof uses the checkpoint's
self-audited physical chart and support lemmas, and rebuilds the
conditional moment system at the lower score premise.
We also prove the exact value \(179/512\) when the nonzero antipodal
choices of just one player use at most five physical hats. Its proof
allows an unrestricted measurable opponent and is independent of the
affine checkpoint. The unrestricted value remains open.
""" + previous[end:]
    previous = previous.replace(r"Set \(t=1571/2500\)", r"Set \(t=62839999/100000000\)")
    previous = previous.replace(r"excludes \(M\ge591/625\), including equality.",
                                r"""excludes \(M\ge5910001/6250000\), including equality.
For the numerical cover we round this endpoint up to \(9457/10000\).""")
    previous = previous.replace("17/20,591/625", "17/20,9457/10000")
    previous = previous.replace("0.912,0.9456", "0.912,0.9457")
    previous = previous.replace("(5+t)/16=14071/40000", "(5+t)/16=562839999/1600000000")
    head, check = five.split(r"\section*{Reproducing the integer check}", 1)
    five_main = head[head.index(r"\begin{theorem}\label{th:five}"):]
    five_main = five_main.replace(r"\section{", r"\subsection{")
    result = previous + r"""
\section{Five physical hats on one side}
Throughout this section put \(u=4P-1\). The next theorem and the
attainment construction below also prove the lower bound in
Theorem~\ref{th:global}.
""" + five_main + r"""
\section*{Reproducing the numerical bound}
The compressed archive after \verb|\end{document}| in the source contains
the three proof components and their rational certificates. To extract it
beside \texttt{levine-bound.tex}, run the following Python code.
\begin{verbatim}
from pathlib import Path
from zipfile import ZipFile
from io import BytesIO
import base64, hashlib
s = Path("levine-bound.tex").read_text().splitlines()
i, j = s.index("%<certificates>"), s.index("%</certificates>")
data = base64.b64decode("".join(x[2:] for x in s[i+1:j]), validate=True)
assert hashlib.sha256(data).hexdigest() == s[i-1].split()[-1]
ZipFile(BytesIO(data)).extractall("levine-replay")
\end{verbatim}
Run \texttt{python3 levine-replay/verify\_bound.py --repo /path/to/checkout}
with assertions enabled, NumPy, and a checkout containing the pinned
November 19 Git object. The entry point verifies the 357 files in
that source manifest, rebuilds its five physical profiles, and
rechecks each local dual and every boundary in the closed cover.
\section*{Reproducing the five-hat classification}
""" + check.replace("five-hat-bound.pdf", "levine-bound.pdf")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--body-only", action="store_true",
                        help="Typeset a layout draft without creating a certificate archive.")
    args = parser.parse_args()
    tex = manuscript()
    args.output.mkdir(parents=True, exist_ok=True)
    if not args.body_only:
        data = archive()
        encoded = base64.b64encode(data).decode()
        lines = ["% " + encoded[i:i+128] for i in range(0, len(encoded), 128)]
        tex += "\n% SHA256 " + sha256(data).hexdigest() + "\n%<certificates>\n"
        tex += "\n".join(lines) + "\n%</certificates>\n"
    (args.output / "levine-bound.tex").write_text(tex)


if __name__ == "__main__":
    main()
