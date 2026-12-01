"""Compose the two-result manuscript, optionally embedding a finalized replay bundle."""
from pathlib import Path
from hashlib import sha256
import argparse,base64,textwrap

here=Path(__file__).resolve().parent
route=here.parent
def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("output",type=Path)
    ap.add_argument("--bundle",type=Path)
    opt=ap.parse_args()
    triangle=(route/"TRIANGLE_THEOREM/triangle-bound.tex").read_text()
    split=triangle.index(r"\begin{document}")
    preamble=triangle[:split].replace("[margin=.94in]","[margin=.90in]")
    start=preamble.index(r"\title{")
    end=preamble.index(r"\author{}",start)
    preamble=preamble[:start]+r"""\title{An unrestricted \(0.351775\) upper bound and a sharp\\
triangle case for Levine's two-player hat problem}
\def\checkpoint{https://github.com/willdguo/levine_hat_problem/tree/51b697fce5d26401c8dc0ab347434a75cc94a484/research_checkpoints/levine_v2/affine_20261119}
\def\packet{https://github.com/willdguo/levine_hat_problem/blob/51b697fce5d26401c8dc0ab347434a75cc94a484/research_checkpoints/levine_v2/affine_20261119/sources_by_packet/Levine_affine_upper_bound_v1}
\newcommand{\source}[2]{\href{\packet/latex/#1.tex}{#2}}
\newcommand{\F}{\mathbb F_2}
\hypersetup{pdftitle={An unrestricted 0.351775 upper bound and a sharp triangle case for Levine's two-player hat problem}}
"""+preamble[end:]
    intro=r"""
\begin{document}
\maketitle
\vspace{-2em}
Let \(V_2\) be the supremum of the probability that both players choose
a positive hat from their own stack, when they observe only the other
player's stack. All hats are independent fair signs.
\begin{theorem}\label{th:global}
For arbitrary measurable choices,
\[
             \frac7{20}\le V_2\le\frac{14071}{40000}=0.351775 .
\]
\end{theorem}
The upper bound improves the \href{\checkpoint}{November 19 checkpoint}
by \(1/160000\), leaving \(71/40000=0.001775\) above the attaining
strategy. We use that checkpoint's self-audited physical chart and support
lemmas as inputs. We tighten its conditional moment system using the
density of matched pairs and bounds on additive counts. The numerical
proof checks rational duals on a closed parameter cover.
We also prove the exact value \(7/20\) when each player's antipodal
output graph has components of size at most three, allowing arbitrary
measurable decisions on the full stacks. The unrestricted equality
remains open.
"""
    if opt.bundle is None:
        intro=intro.replace(r"\vspace{-2em}",r"\vspace{-2em}\par\noindent\textbf{Working draft.} Full portable replay is pending.\par")
    setup=(here/"setup.tex").read_text()
    source=(here/"lemmas.tex").read_text()
    source=source.replace(r"\end{cases}\qquad",r"\end{cases}\quad")
    extra=(here/"density.tex").read_text()
    source=source.replace(r"\paragraph{Thinning to the sparse threshold.}",extra+"\n"+r"\paragraph{Thinning to the sparse threshold.}")
    assembly=(here/"assembly.tex").read_text()
    triangle_part=triangle[triangle.index("Let \\(X,Y\\) be independent stacks"):triangle.index(r"\section*{Reproducing the comparisons}")]
    triangle_part=triangle_part.replace(r"\(r(Y)",r"\(r^\to(Y)").replace(r", \(s(X)",r", \(s^\to(X)").replace(r"\langle r(Y)",r"\langle r^\to(Y)").replace(r"\langle s(X)",r"\langle s^\to(X)").replace(r"\E[r(Y)",r"\E[r^\to(Y)").replace(r"\E[s(X)",r"\E[s^\to(X)").replace(r"Since \(r\) is a single",r"Since \(r^\to\) is a single")
    triangle_part=triangle_part.replace(r"\section{From directed choices to a scalar sum}",r"\subsection{From directed choices to a scalar sum}")
    triangle_part=triangle_part.replace(r"\section{The strengthened scalar induction}",r"\subsection{The strengthened scalar induction}").replace(r"\subsection{A large coefficient}",r"\subsubsection*{A large coefficient}").replace(r"\section{Diffuse and middle coefficients}",r"\subsection{Diffuse and middle coefficients}")
    triangle_part=triangle_part.replace('Their complete source is\nincluded after the end of this \\LaTeX{} file.', 'Their source is embedded in the replay bundle.')
    triangle_part=triangle_part.replace(r'proving Theorem~\ref{th:main}.',r'proving Theorem~\ref{th:main} and the lower bound of Theorem~\ref{th:global}.')
    if opt.bundle is not None:
        data=opt.bundle.read_bytes()
        digest=sha256(data).hexdigest()
    else:
        data=b""
        digest="PENDING"
    replay=r"""
\section*{Reproducing the proof}
The source file contains a compressed replay package after
\verb|\end{document}|. The affine comparison requires a checkout
containing Git commit \texttt{51b697fce5d26401c8dc0ab347434a75cc94a484}
and the Python environment for the checkpoint (including NumPy).
The scalar check uses only the Python standard library. Run these
comparisons with assertions enabled. For example, save and run the
following extractor beside \texttt{levine-bound.tex}.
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
Then run the entry point from the extracted directory.
\begin{verbatim}
cd levine-replay
python3 verify_bound.py --repo /path/to/checkout
\end{verbatim}
The runner extracts the pinned checkpoint, checks its 357 SHA-256 entries,
and rebuilds the native profiles. Each band reconstructs and prices
its selected duals and verifies interval coverage. The optional
\verb|--jobs 3| runs the three numerical band verifiers concurrently.
The entry point also runs the two scalar checks in a temporary directory.
The middle scalar verifier encloses cosines by Taylor sums through
terms 10 and 11 on \([0,\pi/2]\), reflects the remaining quadrants,
and uses \(3.14159<\pi<3.1416\), obtainable from the alternating series
in Machin's formula. Its exponential upper bounds use
\(e^{-x}\le(1+x/n)^{-n}\). All square-root, knot, interval and
final comparisons in the scalar proof use integers or rational numbers.
\end{document}
"""
    opt.output.parent.mkdir(parents=True,exist_ok=True)
    with opt.output.open('w') as f:
        f.write(preamble+intro+setup+"\n"+source+"\n"+assembly+"\n"+r"\section{Exact value for triangle output graphs}"+"\n"+triangle_part+replay)
        f.write("% SHA256 "+digest+"\n%<certificates>\n")
        for line in textwrap.wrap(base64.b64encode(data).decode(),120) if len(data)<100000 else (base64.b64encode(data[pos:pos+90]).decode() for pos in range(0,len(data),90)):
            f.write("% "+line+"\n")
        f.write("%</certificates>\n")
if __name__=="__main__":main()
