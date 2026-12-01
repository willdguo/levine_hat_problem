"""Build the strict 201/320 manuscript, a conditional preview, or its portable replay ZIP."""
import argparse
import base64
from fractions import Fraction as F
from hashlib import sha256
from io import BytesIO
import json
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

HERE = Path(__file__).resolve().parent
ROUTE = HERE.parent
PIN = "51b697fce5d26401c8dc0ab347434a75cc94a484"
TARGET = F(201,320)
UPPER = F(1801,5120)
KNOWN_COMPONENTS = ("central_bands","low_bands","high_bands","far_bands")
MAIN_SHA = "e1d5562fe4b2568860aecdb336c1df9eb0d00caa9ed1fbec23234e88a1fcf75d"
C5_SHA = "bde015bd33af24fd36265e4112c8f0f355982b73cd24c146f2a0cee420f1db6c"
C5_TEX_SHA = "91efd215e4b73a2cd1b70480340e456d5aec9ca7b4ce3b3cafa3a76bcf1ec9ea"
CENTRAL_TEX_SHA = "0c6f41a4061c152f6f0a77d0dd57da43d71a4e0c276b22d5f1ce32a70bece47b"


def digest(data):
    return sha256(data).hexdigest()


def pinned(path,expected):
    raw=path.read_bytes()
    if digest(raw)!=expected:raise ValueError(f"Source hash mismatch: {path}")
    return raw


def compact(obj):
    return (json.dumps(obj,sort_keys=True,indent=2)+"\n").encode()


def between(text,start,end):
    a=text.index(start)
    return text[a:text.index(end,a+len(start))]


def once(text,old,new):
    if text.count(old)!=1:raise ValueError(f"Expected one text anchor: {old}")
    return text.replace(old,new)


def west_count(meta):
    for key in ("leaf_count","leaves","expected_leaf_count","selected_leaves"):
        v=meta.get(key)
        if type(v) is int and v>0:return v
        if isinstance(v,list) and v:return len(v)
    for key in ("method_counts","methods","counts"):
        vals=meta.get(key)
        if isinstance(vals,dict) and vals and all(type(v) is int and v>=0 for v in vals.values()):return sum(vals.values())
    raise ValueError("Western freeze must identify its selected or expected leaf count.")


def component_info(name):
    path=HERE/name/"MANIFEST.json"
    if not path.exists():return None
    meta=json.loads(path.read_bytes())
    assert F(meta["target"])==TARGET
    if name=="central_bands":counts={"central":sum(meta["counts"].values())}
    elif name=="high_bands":counts={"east":meta["leaves"]}
    elif name=="far_bands":counts={"middle_far":sum(meta["counts"]["middle"].values()),"far":sum(meta["counts"]["far"].values())}
    else:
        assert name=="low_bands"
        dom=meta.get("closed_domain") or meta.get("domain") or meta.get("coefficient_range")
        if dom is not None:assert tuple(map(F,dom[:2]))==(F(173,200),F(351,400))
        counts={"west":west_count(meta)}
    return meta,digest(path.read_bytes()),counts


def snapshot(preview=False,west_freeze=None):
    counts={};hashes={};metas={}
    for name in KNOWN_COMPONENTS:
        entry=component_info(name)
        if entry is None:
            if not preview or name!="low_bands":raise ValueError(f"Missing verified component input: {name}/MANIFEST.json")
            continue
        meta,h,local=entry;counts.update(local);hashes[name]=h;metas[name]=meta
    if "west" not in counts and west_freeze is not None:
        raw=west_freeze.read_bytes();meta=json.loads(raw)
        if F(meta["target"])!=TARGET:raise ValueError("Different western freeze target")
        counts["west"]=west_count(meta)
        return dict(pin=PIN,target=str(TARGET),component_manifests=hashes,leaf_counts=counts,
                    provisional_west_freeze=digest(raw)),metas
    return dict(pin=PIN,target=str(TARGET),component_manifests=hashes,leaf_counts=counts),metas


def certificates(selection):
    if set(selection["component_manifests"])!=set(KNOWN_COMPONENTS):raise ValueError("The numerical bundle needs all four frozen components.")
    files={"verify_bound.py":(HERE/"verify_bound.py").read_bytes(),"selection.json":compact(selection)}
    for name in KNOWN_COMPONENTS:
        folder=HERE/name
        assert (folder/"verify.py").is_file() and digest((folder/"MANIFEST.json").read_bytes())==selection["component_manifests"][name]
        for p in sorted(folder.rglob("*")):
            rel=p.relative_to(folder)
            if p.is_file() and "__pycache__" not in rel.parts and not any(v.startswith(".") for v in rel.parts) and p.suffix not in (".pyc",".pyo"):
                files[(Path(name)/rel).as_posix()]=p.read_bytes()
    manifest={k:digest(v) for k,v in files.items()}
    files["MANIFEST.json"]=compact(manifest)
    buf=BytesIO()
    with ZipFile(buf,"w") as out:
        for name,data in sorted(files.items()):
            item=ZipInfo(name)
            item.create_system=3;item.external_attr=0o100644<<16
            out.writestr(item,data,compress_type=ZIP_DEFLATED,compresslevel=9)
    return buf.getvalue(),digest(files["MANIFEST.json"])


def component_result_count(name, result):
    if name=="central_bands":return {"central":result["bands"]["central"]["leaf_count"]}
    if name=="far_bands":return {"middle_far":result["bands"]["middle"]["rows"],"far":result["bands"]["far"]["rows"]}
    return {"west" if name=="low_bands" else "east":result["leaf_count"]}


def standalone_result(name,path,selection):
    record=json.loads(path.read_bytes())
    result=record.get("result",record)
    assert result["pin"]==PIN and F(result["target"])==TARGET
    if "exit_code" in record:assert record["exit_code"]==0
    assert record.get("complete",True) and result.get("complete",True)
    count=component_result_count(name,result)
    assert count=={key:selection["leaf_counts"][key] for key in count}
    # Different historical check drivers store the same manifest identity in
    # different fields. The relocated check_copy driver keeps all file hashes.
    hashes={record.get(k) for k in ("component_manifest_sha","component_manifest",
                                     "manifest_sha256","component_manifest_sha256","manifest_sha")}
    files=record.get("files",{})
    hashes.add(files.get(name+"/MANIFEST.json"))
    assert selection["component_manifests"][name] in hashes, (name,"component manifest digest")
    if files:
        for key,expected in files.items():
            if key.startswith(name+"/"):assert digest((HERE/key).read_bytes())==expected,key


def authenticated_release(receipt,selection,archive_manifest,west_replay=None,receipt_dir=None):
    if receipt is not None:
        data=json.loads(receipt.read_bytes())
        if not (data.get("complete") and data.get("pin")==PIN and F(data["target"])==TARGET and
                F(data["probability_upper"])==UPPER and data["component_manifests"]==selection["component_manifests"] and
                data["leaf_counts"]==selection["leaf_counts"] and data["archive_manifest_sha256"]==archive_manifest):
            raise ValueError("The integrated receipt does not authenticate this assembled numerical package.")
        return
    if receipt_dir is not None:
        for name in KNOWN_COMPONENTS:standalone_result(name,receipt_dir/(name+".result.json"),selection)
        return
    if west_replay is not None:
        receipts={"central_bands":HERE/"central_audit/relocated_receipt.json",
                  "high_bands":HERE/"high_replay.json", "far_bands":HERE/"far-clean-replay.json",
                  "low_bands":west_replay}
        for name,path in receipts.items():standalone_result(name,path,selection)
        return
    raise ValueError("Use a completed west replay (--west-replay), four matching relocated receipts (--receipt-dir), or a matching integrated result (--release-receipt). To stage the archive before checks, use --package-only.")


INTRO = r"""
Let \(V_2\) be the supremum of the probability that both players select
a positive hat on their own stack. Each player sees only the other
stack, and all hats on both infinite stacks are independent fair signs.
@@THEOREM@@
The numerical argument uses the \href{\checkpoint}{November 19 checkpoint}'s
self-audited physical chart and support lemmas. Its threshold
\(t=201/320\) corresponds to a win probability of
\(1801/5120=0.3517578125\), which lies \(9/5120\) above the explicit
attaining strategy for the lower endpoint.
@@IMPROVEMENT@@
We also show that if the antipodal output graph of just one player
maps to the five-cycle, every measurable opposing strategy has win
probability at most \(89/256\). This last comparison is independent
of the affine checkpoint.
"""


LOWER = r"""
\section{A strategy attaining seven twentieths}
Split each stack into consecutive triples. Each player uses the
first mixed triple in the observed stack and selects from the
corresponding triple of their own stack. Index positions in a
triple by \(\mathbb Z/3\). If the lone positive is at \(i\), choose
\(-i\). If the lone negative is at \(i\), choose \(1-i\).
On the null input containing no mixed triple choose a fixed label.

On the 36 equally likely pairs of mixed first triples let \(i,j\)
be their respective minority positions. When both minorities
are positive, both choices succeed exactly when \(i+j=0\), giving
three wins. With two negative minorities they win exactly when
\(i+j\ne1\), giving six. With opposite minorities, success
requires \(i+j=1\), giving three wins in either order.
Thus there are 15 wins on these 36 pairs.
Of the 24 pairs with exactly one monochromatic triple, 12 have
that triple entirely positive. One choice then succeeds for certain
and the other is a fresh fair hat, contributing six expected wins.
The four pairs of monochromatic triples restart the game on
independent tails. Hence its win probability \(v\) satisfies
\[
                   64v=15+6+4v,\qquad v=7/20 .
\]
"""


NUM = r"""
\section{The signed-score certificate}
Put \(t=201/320\) and consider a finite, antipodally noncolliding pair
with \(S>t\). The checkpoint's \source{r35-lower-wing}{lower-coefficient
proposition} gives \(M>17/20\), since \(t>251/400\). The maximizing
anchor is nonzero, since the physical edge tests at the zero position
have mean zero. The \source{r28-crossed-planes}{crossed-plane lemma}
applies because \(J\ge S>5/8\). The
\source{r28-maximum-line}{strengthened sparse estimate} gives
\(S\le313/500<t\) if the high set has global density at most \(1/4\)
or belongs to no exterior hyperplane. Thus a containing exterior
exists with relative high density \(1/2<p\le1\).
For \(M\ge118/125\) the \source{r28-signed-farwing}{signed far-wing
estimate} gives \(S\le5/8+(1-M)/16\). In particular \(M\ge19/20\)
is impossible, including equality: \(5/8+(1-19/20)/16=t\).

On the remaining closed rectangle
\([17/20,19/20]\times[1/2,1]\), the
\source{r26-unrestricted}{conditional exterior moment system} has its
required high-only ceiling, as \(M>17/20>1/\sqrt2\) and \(J>5/8\).
The native variables record the high count and the kernel, low and
high signed deficits. The known support rows are used only in their
verified physical coefficient domains. The supplementary comparisons
are proved below. Each numerical system is constructed at its recorded
closed endpoints with the same lower score premise \(S>201/320\).

In particular the \source{r27-pair-graph-moments}{physical
pair-graph lemma} gives its matched-pair and tagged-deficit comparisons
on every closed rectangle in \(893/1250\le M\le19/20\),
\(1/2\le p\le1\), for \(M>7/10\), \(2M^2\ge1\) and \(S>t\ge5/8\).
For the further declared superhigh count we use the pinned
\href{\packet/experiments/r27_superhigh_sampler.py}{native superhigh
sampler} and its \href{\packet/experiments/r27_superhigh_supports.py}{declared-score
supports}. Write \([m,n]\) for the coefficient box and \([p,q]\) for
the exterior-density box. The direct mode-40 boxes have
\(3/4\le m\le n\le8786/10000\) and \(1/2\le p\le q\le1\);
in particular they lie inside the pair-graph range above. With
\(\eta=t-5/8>0\), the sampler's cutoff and relative mass cap in mode 40
are
\[
 c_{40}=\max\{1/3+n/2,\ 3/4-4\eta\},\qquad 3/8.
\]
Mode 41 additionally requires \(p\ge5/8\); it uses
\[
 c_{41}=\max\{c_{40},\ 1/2+n/3-8\eta/3,\ -1/6+7n/6-16\eta/3\},
 \qquad 5/16 .
\]
The cutoff is evaluated at the actual upper coefficient endpoint,
even if it exceeds the available scores. A direct box uses its own
rebuilt physical inequalities; its witness need not come from an
archived parent rectangle.

The physical paid inequality gives
\(2S\le 1-M/2+5/8+(1-p)/2\). Sparse thinning gives
\(S\le313/500+(p-1/2)/4\). Either bound can settle a full cell or
a closed density strip. On the two coefficient intervals established
by the quarter-refund comparison, the numerical far-band cover can
also use \(S\le27/32-(M+p)/8\). Outside those intervals this last
test is omitted.

For a fixed raw chart, orient the physical edges as required by the
selected system. Maximization at fixed unordered maps preserves the
physical maximum, the actual raw edge assignments and the relative
high density. On a leaf requiring a narrow score interval, first
normalize the conditional signed product in the indicated direction.
The independent even coin described below then reduces a hypothetical
score into the required open window above \(t\), still preserving the
raw chart and that directional conditional sign inequality. All signed
variables in such a comparison belong to the resulting strategy.
@@WEST_WINDOW@@
A verified upper at most \(t\) on the entire window contradicts this
normalized strategy. Ordinary leaves need no dilution.

\begin{center}
\begin{tabular}{@{}lrr@{}}
\toprule
Coefficient interval & Exterior density & Closed leaves\\
\midrule
\([0.85,0.865]\)&\([1/2,1]\)&@@CENTRAL@@\\
\([0.865,0.8775]\)&\([1/2,1]\)&@@WEST@@\\
\([0.8775,0.89]\)&\([1/2,1]\)&@@EAST@@\\
\([0.89,0.912]\)&\([1/2,1]\)&@@MIDDLE_FAR@@\\
\([0.912,0.95]\)&\([1/2,1]\)&@@FAR@@\\
\bottomrule
\end{tabular}
\end{center}
@@COVER@@
Each certified leaf combines valid inequalities with nonnegative
multipliers and linking equalities with unrestricted multipliers.
The verifier charges every residual to the proved moment-variable
bounds and tests a rational upper on the entire closed rectangle.
The coverage check sweeps the coefficient endpoints and checks the
density interval union on every intervening slab, including the
outer endpoints. For the two far ranges the leaves include the
analytic strips adjoining the numerical comparisons.

For measurable choices retain finitely many output labels of
arbitrarily high total mass. Approximate their finitely many decision
sets in product measure by cylinder sets, use the least matching
label, and select a fixed fallback outside the union. The approximation
error in either choice is bounded by its discarded mass and the sum
of its symmetric-difference errors. Both sides now inspect and
select only finitely many hats. Thus a uniform finite-game bound
passes to all measurable strategies. @@CONCLUSION@@
"""


REPRO = r"""
\begingroup\small
\section*{Reproducing the checks}
@@NUMERICAL_REPRO@@
\paragraph{Five-cycle classification.}
The LaTeX source writes a copy of the original integer C++17 checker.
The compiled PDF carries it as its single attachment.
\begin{verbatim}
pdfdetach -save 1 -o c5-verify.cpp levine-bound.pdf
c++ -std=c++17 -O2 c5-verify.cpp -o c5-verify
./c5-verify
\end{verbatim}
Keep assertions enabled. The checker SHA-256 is
{\scriptsize\ttfamily @@C5_SHA@@}.
\endgroup
"""


NUMERICAL_REPRO = r"""
The compressed archive following the final document marker in the
source contains the four proof components and their exact rational
witnesses. Extract it beside \texttt{levine-bound.tex} with
\begin{verbatim}
from pathlib import Path
from zipfile import ZipFile
from io import BytesIO
import base64, hashlib
lines = Path("levine-bound.tex").read_text().splitlines()
i, j = lines.index("%<certificates>"), lines.index("%</certificates>")
data = base64.b64decode("".join(x[2:] for x in lines[i+1:j]),
                        validate=True)
assert hashlib.sha256(data).hexdigest() == lines[i-1].split()[-1]
ZipFile(BytesIO(data)).extractall("levine-replay")
\end{verbatim}
Run \texttt{python3 levine-replay/verify\_bound.py --repo /path/to/checkout}
with assertions enabled, NumPy, and a checkout containing the pinned
November 19 Git object. The launcher verifies the 357 source hashes,
rebuilds the five native profile objects, reconstructs all selected
rational comparisons and checks their complete closed geometry.
The optional \texttt{--receipt FILE} writes the verified component
and leaf-count record.
"""


def west_uses_fano(meta):
    if not meta:return False
    for field in ("counts","active_families","methods","method_counts","additional_families"):
        table=meta.get(field,{})
        if isinstance(table,dict) and any("fano" in str(k).lower() and bool(v) for k,v in table.items()):
            return True
    return False


def manuscript(selection,metas,*,preview,west_fragment=None):
    assert TARGET>F(251,400)>F(313,500)>F(5,8)
    assert (5+TARGET)/16==UPPER and UPPER-F(7,20)==F(9,5120)
    assert F(11257,32000)-UPPER==F(3,128000) and F(5628391,16*10**6)-UPPER==F(133,8*10**6)
    previous=pinned(ROUTE/"MILESTONE_04/levine-bound.tex",MAIN_SHA).decode()
    preamble=previous[:previous.index(r"\begin{document}")]
    title=("A numerical upper-bound target and a five-cycle restriction" if preview else
           "An unrestricted upper bound and a five-cycle restriction")
    start=preamble.index(r"\title{")
    end=preamble.index(r"\def\checkpoint",start)
    preamble=preamble[:start]+r"\title{"+title+r"\\for Levine's two-player hat problem}"+'\n'+preamble[end:]
    start=preamble.index(r"\hypersetup{pdftitle=")
    end=preamble.index(r"\author{}",start)
    preamble=preamble[:start]+r"\hypersetup{pdftitle={"+title+" for Levine's two-player hat problem}}\n"+preamble[end:]
    basics=between(previous,r"\section{Antipodal pairs and the signed score}",r"\section{The numerical certificate}")
    carried=between(previous,r"\paragraph{Marked tails of the cubic response.}",r"\section{Five physical hats on one side}")
    i=carried.index(r"Write \(t_0=628391/10^6\)")
    j=carried.index("in the finite noncolliding game.",i)
    carried=carried[:i]+r"Fix \(t=201/320\) and assume \(S>t>5/8\) "+carried[j:]
    central=pinned(ROUTE/"matched/third/proof_packet_201_320/rows.tex",CENTRAL_TEX_SHA).decode()
    central=once(central,"physical output edge","maximizing auxiliary physical edge test")
    central=once(central,"On a fixed seven-position sample",
                 r"Write \(R,L,A\) for the realized total kernel, low and high signed deficits on one sample. On a fixed seven-position sample")
    high=(HERE/"high_additional.tex").read_text()
    high=once(high,r"351/400\le m\le M\le n\le89/100",r"173/200\le m\le M\le n\le89/100")
    high=once(high,"Among the 752 leaves of this band",r"Among the 752 leaves in \([351/400,89/100]\)")
    far=(HERE/"far_additional.tex").read_text()
    far=once(far,"checkpoint's local quarter-refund estimate on these intervals is",
             r"checkpoint's \source{r27-highwing-price}{first} and \source{r28-signed-farwing}{second} local quarter-refund comparisons give")
    west=""
    fano=west_uses_fano(metas.get("low_bands"))
    if west_fragment is not None:
        west=west_fragment.read_text()
    elif fano:
        for name in ("west_additional.tex","low_additional.tex"):
            file=HERE/name
            if file.is_file():west=file.read_text();break
    if fano and not preview and not west:
        raise ValueError("The western selection uses Fano rows; the corresponding mathematical fragment is missing.")
    if west:
        window=r"The western-specific comparisons below retain their stated branch conditions and cover all such cases."
    else:window=""
    upper=r"\frac{1801}{5120}=0.3517578125"
    theorem=r"""\begin{theorem}[Conditional target]\label{th:global}
Assume that the superhigh mass bounds used in the numerical certificate
hold for all direct mode-40 and mode-41 boxes on their stated domains.
Then every measurable strategy satisfies
\[
                 \frac7{20}\le V_2\le """+upper+r""" .
\]
\end{theorem}
\noindent\textbf{Conditional manuscript.} The pinned sampler assigns
the relative mass bounds \(3/8\) and \(5/16\). A proof that these
bounds hold at the declared cutoffs on the required rectangles is
pending. The physical pair-graph lemma establishes the separate graph rows."""
    improvement=r"Under this assumption the numerical upper bound would improve the preceding \(0.3517744375\) value by \(133/8000000\)."
    intro=INTRO.replace("@@THEOREM@@",theorem).replace("@@IMPROVEMENT@@",improvement)
    counts=selection["leaf_counts"]
    table=NUM.replace("@@WEST_WINDOW@@",window)
    for key in ("central","east","middle_far","far"):
        table=table.replace("@@"+key.upper()+"@@",f"{counts[key]:,}")
    expected=str(counts["west"]) if "west" in counts else "pending"
    table=table.replace("@@WEST@@",(expected+r" (expected)" if preview and expected!="pending" else expected))
    total=f"{sum(counts.values()):,}"
    cover=f"The frozen selection contains {total} leaves. Its unrestricted conclusion requires the superhigh mass bounds stated above."
    conclusion=r"Under these mass bounds the finite cover implies \(V_2\le(5+t)/16=1801/5120\)."
    table=table.replace("@@COVER@@",cover).replace("@@CONCLUSION@@",conclusion)
    c5_dir=ROUTE/"orientation/cycle_five/finite"
    c5=pinned(c5_dir/"cycle-five.tex",C5_TEX_SHA).decode()
    checker=pinned(c5_dir/"verify.cpp",C5_SHA).decode()
    validations=json.loads((c5_dir/"VERIFIED.json").read_bytes())
    assert validations["exit_code"]==0 and validations["source"]==C5_SHA and validations["fragment"]==C5_TEX_SHA
    c5=once(c5,r"\begin{theorem}\label{th:c5-one-side}",r"""A player's antipodal output graph has the physical hat indices as
vertices. Two distinct indices are adjacent if the player selects that
unordered pair on opposite inputs with positive probability. Tied
choices create no edge.

\begin{theorem}\label{th:c5-one-side}""")
    file="c5-"+C5_SHA[:12]+".cpp"
    att=r"\begin{filecontents*}[overwrite]{"+file+"}\n"+checker.rstrip("\n")+"\n"+r"\end{filecontents*}"+"\n"
    att+=r"\embedfile[filespec=c5-verify.cpp,ucfilespec=c5-verify.cpp,mimetype=text/plain,desc={Exact C++17 five-cycle eight-arrow verifier}]{"+file+"}\n"
    reproduction=REPRO.replace("@@C5_SHA@@",C5_SHA)
    reproduction=reproduction.replace("@@NUMERICAL_REPRO@@",
           ("The numerical archive is omitted from this conditional preview." if preview else NUMERICAL_REPRO))
    body=(preamble+r"\begin{document}"+"\n"+att+r"\maketitle"+"\n"+r"\vspace{-2em}"+"\n"+
          intro+basics+"\n"+LOWER+"\n"+table+"\n"+central+"\n"+carried+"\n"+high+"\n"+west+
          "\n"+far+"\n"+c5+"\n"+reproduction+"\n"+r"\end{document}"+"\n")
    if "@@" in body:raise ValueError("Unexpanded manuscript marker")
    return body


def main():
    if not __debug__:raise RuntimeError("Enable assertions for packaging.")
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("output",type=Path,help="Output directory, distinct from the component sources")
    group=ap.add_mutually_exclusive_group()
    group.add_argument("--preview",action="store_true",help="Generate a conditional typesetting preview without a numerical archive")
    group.add_argument("--package-only",action="store_true",help="Stage the four frozen components for full independent verification")
    ap.add_argument("--west-freeze",type=Path,help="Optional provisional count manifest for the pending preview")
    ap.add_argument("--west-fragment",type=Path,help="Western-specific mathematical rows required by the chosen final witnesses")
    ap.add_argument("--release-receipt",type=Path,help="Successful integrated result of this exact staged package")
    ap.add_argument("--west-replay",type=Path,help="Fresh west component receipt to combine with the three existing checked components")
    ap.add_argument("--receipt-dir",type=Path,help="Directory containing the four relocated <component>.result.json receipts")
    args=ap.parse_args()
    selection,metas=snapshot(preview=args.preview,west_freeze=args.west_freeze)
    args.output.mkdir(exist_ok=True,parents=True)
    if args.preview:
        body=manuscript(selection,metas,preview=True,west_fragment=args.west_fragment)
        (args.output/"levine-bound.tex").write_text(body)
        (args.output/"preview_counts.json").write_bytes(compact(dict(status="conditional preview",selection=selection)))
        return
    payload,archive_manifest=certificates(selection)
    if args.package_only:
        (args.output/"levine-replay.zip").write_bytes(payload)
        (args.output/"packet.json").write_bytes(compact(dict(**selection,zip_sha256=digest(payload),
                            manifest_sha256=archive_manifest,zip_bytes=len(payload))))
        return
    authenticated_release(args.release_receipt,selection,archive_manifest,args.west_replay,args.receipt_dir)
    body=manuscript(selection,metas,preview=False,west_fragment=args.west_fragment)
    data=base64.b64encode(payload).decode()
    blocks="\n".join("% "+data[i:i+128] for i in range(0,len(data),128))
    body+="\n% SHA256 "+digest(payload)+"\n%<certificates>\n"+blocks+"\n%</certificates>\n"
    (args.output/"levine-bound.tex").write_text(body)


if __name__=="__main__":main()
