"""Editorial conversion only. Bound input <16KiB; runtime expected <1s, alarm10s."""
from pathlib import Path
import re,hashlib,signal,json
signal.alarm(10)
root=Path(__file__).resolve().parents[2]
src=root/"CANDIDATES/ALL_LOW_CONNECTED_v4/CANDIDATE_PROOF_v4.md"
raw=src.read_bytes()
assert hashlib.sha256(raw).hexdigest()=="25502d50a68e872745844647bec830ba08ebe950ead0f06830108865d9627a33"
text=raw.decode().split("## 1. The theorem and original objects\n",1)[1]
text=text.split("The assembled theorem remains",1)[0]
labels={"D1":"double:bound","D2":"cliques:bound","D3":"ranknine:cut-bound","D4":"sparse:bound","D5":"dense:bound","D6":"probability:bound"}
titles={"2. A uniform support bound from the six exact statements":"A uniform support bound","3. Complementation and expected score ranges":"Complementation and expected score ranges","4. The pointwise incidence loss":"The pointwise incidence loss","5. Conclusion":"Conclusion"}
for old,new in titles.items():
    text=text.replace("## "+old,r"\subsection{"+new+"}")
text=re.sub(r"promoted \x60(D[1-6])\x60, \x60[^\x60]+\x60(?: version 1)?",lambda m:"Theorem~"+r"\ref{"+labels[m[1]]+"}",text)
for key,lab in labels.items():
    text=text.replace("\x60"+key+"\x60",r"Theorem~\ref{"+lab+"}")
for n in range(1,12):
    text=text.replace(r"\tag{"+str(n)+"}",r"\tag{\thesection."+str(n)+"}"+r"\label{alllow:eq"+str(n)+"}")
    text=text.replace("("+str(n)+")",r"\eqref{alllow:eq"+str(n)+"}")
text=text.replace("No score rounding or punctured-domain statement is used.","")
header=r"""\section{The connected case with all local scores at most five}
\label{sec:alllow}
\begin{theorem}\label{core:alllow}
Every all-separated partition of \(\Omega_4\) with connected class multigraph
and all fifteen actual local scores at most \(5\) satisfies
\(A_4(\pi)\leq171/16\).
\end{theorem}
\subsection{Original objects and hypotheses}
"""
out=root/"PROOF/sections/alllow.tex"
out.write_text(header+text,encoding="utf-8")
record={"operation":"editorial translation only","source":str(src.relative_to(root)),"source_sha256":hashlib.sha256(raw).hexdigest(),"output":str(out.relative_to(root)),"output_sha256":hashlib.sha256(out.read_bytes()).hexdigest(),"changes":["drop historical status metadata","typeset headings and exact mathematical theorem","replace six source premise IDs with internal theorem references","namespace original equation tags and references","omit sentence about unused approaches"],"mathematical_changes":[]}
(root/"EVIDENCE/PUBLICATION_v1/work/alllow_conversion.json").write_text(json.dumps(record,indent=2)+"\n")
print(json.dumps(record,indent=2))
