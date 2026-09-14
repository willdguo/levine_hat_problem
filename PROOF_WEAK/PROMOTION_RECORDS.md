# Promotion record for \(A_4(\Pi)\le2415/224\) and \(V_2\le805/2240\)

Publication theorem identifier: `P-WEAK-001`  
Status: **promoted**  
Exact candidate: `R-ZEROSHARP-AVG-WEAK-001`, version 2

The authoritative campaign ledger at promotion was `PROVED.md` revision `P-0022`, 72,861 bytes,
SHA-256 `8ccde429bcfa87c5123d582fe2f4353304a39aa3334a164fe4e1f9c23c0aa186`.
The complete promotion entry is reproduced by role in this package rather than copying the entire
historical campaign ledger.

## Exact result

For every admissible partition \(\Pi\) of the thirty labelled rank-four affine columns,
\[
 A_4(\Pi)\le\frac{2415}{224}=\frac{345}{32}.
\]
The thirty-column balanced-matrix reduction consequently gives
\[
 V_2\le\frac{161}{448}=\frac{805}{2240}=\frac{23}{64}.
\]

## Verification cadence

| stage | packaged record | original SHA-256 | verdict |
|---|---|---|---|
| leakage | `verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/LEAKAGE_v1.md` | `855c802bff1d5d0cc40aa9b28ff03984f9cd755d9f4728e25d2f22d8b139c17b` | PASS |
| hostile audit | `verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/HOSTILE_v1.md` | `d05a39ef7ff7cd56439604bc1a01e73fb3941f25d4a8d4f6bacb37882053c477` | PASS |
| proof-blind reconstruction | `verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/RECONSTRUCTION_v1.md` | `7c8e99b911e3b6dfed3073fc6312f9a4b98dff5a7452d9bfab5aee7d868c528e` | PASS |
| exact comparison | `verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/COMPARISON_v1.md` | `04013521add008fffa3dc88be7361164329d73f8dcc46584a006c6ae0e22e425` | PASS |

The hostile audit checked all items AC-001 through AC-435 at checklist revision AC-0063,
SHA-256 `25b4ad5b1870ace1f247e3fcfcd7ef4657852299ad53c869c8cc4b30dc81bfe7`,
and returned 37 PASS, 398 reasoned N/A, and zero FAIL. The checklist did not change before
promotion, so no supplemental hostile audit was required.

Candidate version 1 is not promoted. Its reconstruction and hostile audit failed because the
authorized dependency view did not expose the selected catalog, and because endpoint labels were
missing on required title/manifest surfaces. Version 2 repaired those two protocol defects without
changing the theorem or mathematical mechanism and repeated the entire cadence.

## Premises and independence label

The promoted mathematical premises are `P-SLE14-001`, `P-SELECTED-ONE-001`, and `P-ZSC-FP-001`.
The historical promoted candidate imported Proposition 3 and the balanced-matrix reduction from
`source/levine_hat_improved_upper.pdf`. The publication manuscript independently reproves the
balanced-matrix reduction, so its only external mathematical dependency is Proposition 3.
`P-ZSC-UNION-001` is not used.

The requester attested to manual checks of the three named promoted inputs and the weak
all-separated zero-sharp averaging claim and waived another different-model-family review for those
claims. That attestation did not bind the exact assembled version-2 bytes. Accordingly the exact
publication theorem is labelled **promoted**, not `independently audited`.
