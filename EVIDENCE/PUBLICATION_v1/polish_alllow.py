"""Editorial-only cleanup, expected <1s; timeout10s."""
from pathlib import Path
import hashlib,json,signal
signal.alarm(10)
root=Path(__file__).resolve().parents[2]
p=root/"PROOF/sections/alllow.tex"
old=p.read_bytes()
assert hashlib.sha256(old).hexdigest()=="44ef2df9a5241ee624820a7bc23ccc332f87ed417c33f45cc7e2b241c7b309a3"
with (root/"EVIDENCE/PUBLICATION_v1/work/alllow_before_polish_v1.tex").open("xb") as f:f.write(old)
pairs=[
("Promoted Theorem~"+r"\ref{double:bound}"+", "+chr(96)+"INC-SINGLE-DOUBLE-001"+chr(96)+" version 1, applies",
"Theorem~"+r"\ref{double:bound}"+" applies"),
(r"\ref{ranknine:cut-bound}, applies",r"\ref{ranknine:cut-bound} applies"),
(r"\ref{sparse:bound}, applies",r"\ref{sparse:bound} applies")]
text=old.decode()
for a,b in pairs:
    assert text.count(a)==1
    text=text.replace(a,b)
p.write_text(text)
record={"source_sha256":hashlib.sha256(old).hexdigest(),"final_sha256":hashlib.sha256(p.read_bytes()).hexdigest(),
"operation":"three exact publication prose cleanups recommended by fidelity_a_v1","replacements":pairs,"mathematical_changes":[]}
with (root/"EVIDENCE/PUBLICATION_v1/work/alllow_polish_v1.json").open("x") as f:json.dump(record,f,indent=2);f.write("\n")
print(json.dumps(record,indent=2))
