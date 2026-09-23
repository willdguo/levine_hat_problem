"""Administrative exact-byte promotion records; no mathematical computation."""
from pathlib import Path
import hashlib

root = Path(__file__).resolve().parents[2]
def digest(rel):
    return hashlib.sha256((root / rel).read_bytes()).hexdigest()
expected = {
    'STATEMENT.md': 'e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020',
    'AUDIT_CHECKLIST.md': '00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200',
    'CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CANDIDATE_PROOF.md': '926560b4be9d36482de3ce6d68110d3d0595eb89d6a6eaaca07e7af40c8c3890',
    'CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CLAIM_CONTRACT.md': '41211e7a078b7f827a5ca69d0187c2642c38ed577dab2ea5b183c022d62908f9',
    'AUDITS/INC_PUNCTURED_TRIANGLE_UNION_v1/COMPARISON_v2.md': 'e1d5c7e20b75d66001a8acce405ab73b11b73a200cb17a274d8ce5b8cec1c5e5',
    'CANDIDATES/NINE_SEED_EXTENSION_v1/CANDIDATE_PROOF_v1.md': '0a9dcdf1415d17d8ec2c263279bb16c0d0ecdd98ed8c4539cc7885b6870cafff',
    'AUDITS/NINE_SEED_EXTENSION_v1/COMPARISON_v2.md': 'a42131d89628bc7452ce8458fd4d15f86ae745dbf3020ca1cfa91e585d261a9a',
}
for rel, sha in expected.items():
    assert digest(rel) == sha, rel

common = ['STATEMENT.md', 'AUDIT_CHECKLIST.md']
triangle = [f'CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/{name}' for name in
            ['CANDIDATE_PROOF.md', 'CLAIM_CONTRACT.md', 'RECONSTRUCTION_BRIEF.md', 'INPUT_MANIFEST.md']]
triangle += [f'AUDITS/INC_PUNCTURED_TRIANGLE_UNION_v1/{name}' for name in
             ['LEAKAGE_v1.md', 'LEAKAGE_INPUT_MANIFEST_v1.md', 'HOSTILE_v1.md',
              'HOSTILE_INPUT_MANIFEST_v1.md', 'RECONSTRUCTION_v1.md', 'RECON_INPUT_MANIFEST_v1.md',
              'COMPARISON_v2.md', 'COMPARISON_INPUT_MANIFEST_v2.md']]
nine = [f'CANDIDATES/NINE_SEED_EXTENSION_v1/{name}' for name in
        ['CANDIDATE_PROOF_v1.md', 'CLAIM_CONTRACT_v1.md', 'PREAUDIT_BRIEF_v1.md', 'INPUT_MANIFEST_v1.md']]
nine += [f'AUDITS/NINE_SEED_EXTENSION_v1/{name}' for name in
         ['LEAKAGE_v1.md', 'HOSTILE_v1.md', 'RECONSTRUCTION_v1.md', 'RECON_INPUT_MANIFEST_v1.md',
          'RECON_FREEZE_MANIFEST_v1.md', 'COMPARISON_ASSIGNMENT_v2.md',
          'COMPARISON_v2.md', 'COMPARISON_INPUT_MANIFEST_v2.md', 'COMPARISON_EVIDENCE_MANIFEST_v2.md',
          'PROMOTION_RECORD_v1.md']]
nine += ['EVIDENCE/PROCESS/CLOUD_P8_INTAKE_v1.md']

def freeze(path, heading, body, inputs):
    table = '\n'.join(f'| `{rel}` | `{digest(rel)}` |' for rel in common + inputs)
    content = f'# {heading}\n\nStatus: **promoted**. Recorded on 2026-09-14.\n\n{body}\n\n## Exact bindings\n\n| Input | SHA256 |\n|---|---|\n{table}\n'
    with (root / path).open('x') as stream:
        stream.write(content)
    print(path, digest(path))

freeze('AUDITS/INC_PUNCTURED_TRIANGLE_UNION_v1/PROMOTION_RECORD_v1.md',
       'Promotion record — INC-PUNCTURED-TRIANGLE-UNION-001 version 1',
       r'''The exact theorem is the pair of implications in `CLAIM_CONTRACT.md`: for every nonzero spanning map on the binary four-space with the origin and two distinct nonzero points removed, the union of all triangle all-one evaluation events has probability at least \(1/8\) when the image rank is at least five, and at least \(7/32\) when it is at least six. No injectivity or graph-realizability assumption is added. Promoted dependencies: none.

Root read the full candidate, accepted brief, leakage verdict, hostile audit, complete blind reconstruction and exact comparison, with their recorded inputs. Leakage, hostile audit and comparison passed. The reconstruction's normal-span and affine-union mechanism was explicitly mapped to the candidate, including the differing internal derivations. Comparison version 2 corrects formatting only; version 1 remains immutable and is not the selected record. The hostile audit covers all thirty-eight items of `AC-0009`; its checklist hash still matches the current checklist, so no supplement is needed. The exact candidate thereby becomes verifier-backed and is recorded in `PROVED.md` as promoted. No computation is a premise.

**Cross-family or external human audit has not run for this version.** Prior human attestation does not cover it. Outside-referee priorities: extension across the two punctures and zero quotient values; the normal-span rank contradiction; the quantitative affine-event union and its original uniform dual law. This removes the named punctured-domain probability dependency from the future all-low proof; it does not resolve the full target.''', triangle)
freeze('AUDITS/NINE_SEED_EXTENSION_v1/PROMOTION_RECORD_v2.md',
       'Reconciled promotion record — NINE-SEED-EXTENSION-001 version 1',
       r'''This immutable record replaces the comparison binding in promotion record version 1 without altering the candidate, contract, or mathematical statement. The earlier record names a digest that does not match the preserved comparison version 1. The mismatch was already present in its earliest reachable commit; the intended bytes were not recovered. Its cause is not asserted to be a typographical error. The old records remain preserved, and no mathematical failure or retraction is asserted.

A fresh isolated comparison version 2, with the exact thirty-eight-file mathematical input bundle and new administrative assignment, now passes. Root read that complete comparison, its input and evidence manifests, and its bounded exact certificate-check evidence. It explicitly checks identical original-bit loss invariants, all canonical extensions and class births, the justified reconstruction symmetry, arithmetic bounds, and all \(153\) paired final-class certificate entries. It relies on no previous comparison verdict. The previously passed leakage, hostile audit and complete proof-blind reconstruction retain unchanged exact bindings below. The hostile audit used `AC-0009`, whose exact hash remains current; no supplement is needed. Promoted dependencies: none.

The exact candidate is therefore verifier-backed against this complete recorded cadence, retains status promoted, and the temporary new-contract reliance hold is resolved. For each of the literal nine contracted seeds, every all-separated extension in every contracted final class range satisfies \(A_4(\pi)\leq171/16\). The result makes no claim that every partition has one of those seed restrictions.

**Cross-family or external human audit has not run.** Outside-referee priorities remain loss monotonicity with shared original bits, complete canonical coverage with new classes and root symmetry, and exact finite certificates. This is a provenance reconciliation of an auxiliary result, not resolution of the campaign target.''', nine)
