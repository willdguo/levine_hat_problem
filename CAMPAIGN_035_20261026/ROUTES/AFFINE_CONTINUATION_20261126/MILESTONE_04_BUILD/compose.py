"""Build the mixed-premise release from its four standalone proof components."""
import argparse
import base64
from hashlib import sha256
from io import BytesIO
import importlib.util
import json
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo


HERE = Path(__file__).resolve().parent
ROUTE = HERE.parent
OLD = ROUTE / "MILESTONE_03_BUILD"
COMPONENTS = {
    "central_bands": ROUTE / "bridge_intermediate_628391/central_bands",
    "low_bands": ROUTE / "bridge_upper_628391/low_bands",
    "high_bands": ROUTE / "bridge_upper_628391/high_bands",
    "far_bands": ROUTE / "bridge_far_628391/far_bands",
}


def edit(source, old, new):
    if source.count(old) != 1:
        raise ValueError("Unrecognized source text: " + old)
    return source.replace(old, new)


def runner():
    source = (OLD / "verify_bound.py").read_text()
    source = edit(source, "Fraction(62839999, 100000000)", "Fraction(628391, 1000000)")
    source = edit(source, "Fraction(562839999, 1600000000)", "Fraction(5628391, 16000000)")
    source = edit(source, '("central_bands", "upper_bands", "far_bands")', repr(tuple(COMPONENTS)))
    source = edit(source, "choices=(1, 2, 3)", "choices=(1, 2, 3, 4)")
    return source.encode()


def certificates():
    files = {"verify_bound.py": runner()}
    for name, component in COMPONENTS.items():
        if not (component / "verify.py").is_file():
            raise ValueError("Missing packed verifier " + name)
        for f in sorted(component.rglob("*")):
            if f.is_file() and f.suffix in (".json", ".gz", ".py", ".zip"):
                files[str(Path(name) / f.relative_to(component))] = f.read_bytes()
    checks = {name: sha256(data).hexdigest() for name, data in files.items()}
    files["MANIFEST.json"] = (json.dumps(checks, sort_keys=True, indent=2) + "\n").encode()
    buffer = BytesIO()
    with ZipFile(buffer, "w") as z:
        for name, data in sorted(files.items()):
            item = ZipInfo(name)
            item.create_system = 3
            item.external_attr = 0o100644 << 16
            z.writestr(item, data, compress_type=ZIP_DEFLATED, compresslevel=9)
    return buffer.getvalue()


def body():
    spec = importlib.util.spec_from_file_location("earlier", OLD / "compose.py")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    source = module.manuscript()
    source = edit(source, r"\frac{562839999}{1600000000}=0.351774999375",
                  r"\frac{5628391}{16000000}=0.3517744375")
    source = edit(source, r"""by \(10001/1600000000\) and the preceding \(0.351775\) certificate by
\(1/1600000000\). The gap above the attaining strategy is
\(2839999/1600000000\).""", r"""by \(109/16000000\) and the preceding \(0.351774999375\) certificate by
\(899/1600000000\). The gap above the attaining strategy is
\(28391/16000000\).""")
    source = edit(source, r"Set \(t=62839999/100000000\)", r"Set \(t=628391/1000000\)")
    source = edit(source, "5910001/6250000", "59109/62500")
    source = edit(source, r"excludes \(M\ge59109/62500\), including equality.",
                  r"applies for \(M\ge118/125\) and excludes \(M\ge59109/62500>118/125\), including equality.")
    source = source.replace("9457/10000", "9458/10000")
    source = edit(source, r"""The preceding lemmas supply the additional rows. All rows that use a
score premise are rebuilt under \(S>t\).""", r"""The preceding and following lemmas supply the additional rows.
Each numerical leaf is rebuilt at its stored lower score premise, either
\(S>201/320\) or \(S>t\). A putative counterexample satisfies both.
Where a leaf uses optimized orientations, first maximize the score at
the fixed pair of unordered maps. This preserves the physical chart and
does not decrease the score. No selected leaf assumes an upper score window.""")
    source = edit(source, r"""\([0.85,0.865]\)& \([1/2,1]\)&921\\
\([0.865,0.89]\)& \([1/2,1]\)&847\\
\([0.89,0.912]\)& \([1/2,1]\)&244\\
\([0.912,0.9457]\)& \([1/2,1]\)&325\\""", r"""\([0.85,0.865]\)& \([1/2,1]\)&620\\
\([0.865,0.8775]\)& \([1/2,1]\)&402\\
\([0.8775,0.89]\)& \([1/2,1]\)&331\\
\([0.89,0.912]\)& \([1/2,1]\)&247\\
\([0.912,0.9458]\)& \([1/2,1]\)&325\\""")
    source = edit(source, "In all four ranges", "In all five ranges")
    source = edit(source, "The last row includes the analytic strips adjacent to the numerical",
                  r"""The first and third bands use numerical systems priced at \(201/320\).
The second contains both lower premises, as recorded for each numerical
leaf. The last two use \(t\) throughout. Analytic strips are checked
directly against \(t\).
The last row includes the analytic strips adjacent to the numerical""")
    source = edit(source, "(5+t)/16=562839999/1600000000", "(5+t)/16=5628391/16000000")
    source = edit(source, "the three proof components", "the four proof components")
    source = edit(source, "at the lower score premise", "at each leaf's recorded score premise")
    additional = (ROUTE / "matched/third/intermediate_628391_lemmata.tex").read_text()
    additional = edit(additional, "physical output edge", "maximizing auxiliary physical edge test")
    additional = edit(additional, "On a fixed seven-position sample",
                      r"Write \(R,L,A\) for the realized sums of kernel, low and high deficits on the seven positions. On a fixed seven-position sample")
    additional += "\n" + (ROUTE / "bridge_upper_628391/marked_tail.tex").read_text()
    additional += "\n" + (ROUTE / "bridge_upper_628391/high_additional.tex").read_text()
    source = edit(source, r"\section{Five physical hats on one side}",
                  additional + "\n" + r"\section{Five physical hats on one side}")
    forests = r"""
\section{The value for forests}
For each stack fix a forest on its physical labels, allowing isolated
vertices. Let \(e_f,e_g\) be the probabilities that the respective
players' nonzero antipodal output edges are outside these forests.
\begin{theorem}
Every measurable pair satisfies
\[
          4P-1\le V_2+(e_f+e_g)/4.
\]
The success supremum for two forest output graphs is exactly
\((1+V_2)/4\), already for two countably infinite stars.
\end{theorem}
\begin{proof}
Mark an edge when its signs differ. The marks on a forest are
independent fair bits. Choose one root in each component. The root signs
are independent of one another and of the marks. Indeed they reconstruct
each sign along its unique root path, giving the sign bijection on a
finite subtree. Every finite specification in the countable forest uses
only finitely many such paths.

Let \(I,J\) be the two actual indicators of a marked choice,
equal to zero on a tie. Then \(4P-1=\E AB\le\E IJ\).
Reserve an independent extra fair mark on each side. On an outside edge
or tie replace \(I\) by the extra mark, giving \(I'\).
Given Alice's observation on an outside edge, the original \(I\) is
fair and the extra mark is independent of Bob's choice. Hence the lost
expected activity is at most
\(\E[(I-1/2)_+]=1/4\) there. On a tie the change cannot lose activity.
Apply the same argument to replace \(J\) with \(J'\), holding \(I'\) fixed
and conditioning also on the first side's extra mark. Fix both stacks'
root signs. The two names now selected are measurable choices from
independent sequences of fair marks, so \(\E I'J'\le V_2\) by the
original game. Integration proves the inequality.

Conversely, label the edges of two infinite stars by the original hat
indices. Apply any unrestricted strategy pair to the two observed mark
sequences. Each player thereby names one edge of their own star.
Choose its center when the observed center is positive, and its leaf
otherwise. Negating an observed stack preserves its marks and reverses
its center sign. On simultaneous marked edges, both half-differences
are the product of the two center signs. Elsewhere at least one vanishes.
Thus \(\E AB\) equals the original pair's success probability.
Taking suprema proves the formula.
\end{proof}
"""
    source = edit(source, r"\section*{Reproducing the numerical bound}",
                  forests + r"\begingroup\small\section*{Reproducing the numerical bound}")
    start = source.index(r"\section*{Reproducing the five-hat classification}")
    end = source.index(r"\begin{filecontents*}", start)
    source = source[:start] + r"""\paragraph{Five-hat classification.}
Extract the C++17 checker embedded in the PDF and run it with assertions enabled.
\begin{verbatim}
pdfdetach -save 1 -o check.cpp levine-bound.pdf
c++ -std=c++17 -O2 check.cpp -o check
./check
\end{verbatim}
\noindent The checker's SHA-256 digest is
{\scriptsize\ttfamily 1a657d72d4b78748736657bf978ab3f4c33f8299ff0a43d0667e3cd3f8f51df7}.
\endgroup
""" + source[end:]
    return source


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--body-only", action="store_true")
    args = parser.parse_args()
    source = body()
    if not args.body_only:
        payload = certificates()
        data = base64.b64encode(payload).decode()
        encoded = ["% " + data[i:i+128] for i in range(0, len(data), 128)]
        source += "\n% SHA256 " + sha256(payload).hexdigest() + "\n%<certificates>\n"
        source += "\n".join(encoded) + "\n%</certificates>\n"
    args.output.mkdir(parents=True, exist_ok=True)
    (args.output / "levine-bound.tex").write_text(source)


if __name__ == "__main__":
    main()
