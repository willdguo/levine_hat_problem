"""Record the user's external-human attestation; no mathematical computation.
Bound: fifteen source proof/contract pairs plus existing status records (<1 MiB).
Expected runtime <1 second, alarm 10 seconds. Original mathematical sources unchanged.
"""
from pathlib import Path
import json,hashlib,signal
signal.alarm(10)
root=Path(__file__).resolve().parents[2]
dag=json.loads((root/"EVIDENCE/FINAL_READER/FINAL_v1/DEPENDENCY_DAG.json").read_text())
ledger=(root/"PROVED.md").read_bytes()
expected="73697e714514ded85050f630a8af28972bf7fb6a61ca78fa8dcc17ec5f6b3e48"
assert hashlib.sha256(ledger).hexdigest()==expected
versions=[]
for node in dag["nodes"]:
    item={"theorem":node["premise_id"],"status":"independently audited"}
    for kind in ["proof","contract"]:
        ref=node[kind]
        data=(root/ref["path"]).read_bytes()
        assert len(data)==ref["bytes"] and hashlib.sha256(data).hexdigest()==ref["sha256"],ref["path"]
        item[kind]={"source_identifier":ref["path"],"sha256":ref["sha256"]}
    versions.append(item)
attestation={
"record":"EXTERNAL_HUMAN_P0018_v1",
"authority":"user's direct statement during publication-package request",
"statement":"You may assume I have manually checked all the promoted results awaiting human/external audits.",
"scope":"Every exact result already promoted in the P-0018 ledger; no future or substantively changed proof is covered.",
"ledger_revision":"P-0018","ledger_sha256":expected,
"publication_subset":versions,
"publication_note":"The source identifiers name immutable campaign versions, not paths required by this publication. Their complete mathematical arguments are typeset in the supplied LaTeX sections. Fidelity checks of the editorial translation are separate from the user's audit. This attestation reports the user's check; it is not a machine formalization."
}
for rel in ["AUDITS/EXTERNAL_HUMAN_P0018_v1.json","PROOF/provenance/HUMAN_AUDIT.json"]:
    p=root/rel
    with p.open("x") as f:json.dump(attestation,f,indent=2);f.write("\n")
snapshot=root/"EVIDENCE/PUBLICATION_v1/work/PROVED_P0018_before_publication.md"
with snapshot.open("xb") as f:f.write(ledger)
mapping={
"FINAL_ASSEMBLY_v1":"sections/global.tex",
"ALL_LOW_CONNECTED_v4":"sections/alllow.tex",
"INC_SINGLE_DOUBLE_v1":"sections/graph_double.tex",
"INC_DENSE_SUPPORT_v1":"sections/graph_dense.tex",
"INC_SPARSE_SHORT_CYCLES_v1":"sections/graph_sparse.tex",
"INC_RANK_NINE_TREE_v1":"sections/graph_ranknine.tex",
"INC_CLIQUE_BOUND_v1":"sections/graph_cliques.tex",
"INC_CLIQUE_PROBABILITY_v1":"sections/graph_probability.tex",
"COMPONENT_AVERAGING_v1":"sections/components.tex",
"LOCAL_HIGH_CATALOGUE_v2":"sections/catalogue.tex",
"NINE_SEED_EXTENSION_v1":"sections/seeds.tex",
"P_SELECTED_ONE_001_v2":"sections/sharp.tex",
"P_SLE14_001_v1":"sections/nonseparated.tex",
"ATTAINMENT_v1":"sections/attainment.tex",
"BALANCED_MATRIX_BOUND_v1":"sections/matrix.tex"}
result={"source_status":"independently audited","human_record":"HUMAN_AUDIT.json",
"versions":[dict(v,publication_section=mapping[v["theorem"]]) for v in versions],
"dependencies":[{"theorem":e["theorem"],"premise":e["premise"]} for e in dag["edges"]]}
with (root/"PROOF/provenance/SOURCE_MAP.json").open("x") as f:json.dump(result,f,indent=2);f.write("\n")
print(json.dumps({"status":"RECORDED","theorems":len(versions),"source_ledger_sha256":expected}))
