# FIRST_LEVEL W2 input manifest — v1

Assignment FIRST_LEVEL-W2-0001. This worker first read SEARCH_BRIEF_W2_v1.md, and then read only the seven other exact allowed input files below. It has not read sibling or current root records, CANDIDATES, AUDITS, source archives, or external mathematics. No subagents or mathematical executable computation have been used. Text reading/writing/hashing only.

Supplied inputs:

- STATEMENT.md (S-0001)
- ROUTES/FIRST_LEVEL/SEARCH_BRIEF_W2_v1.md
- ROUTES/FIRST_LEVEL/BASELINE_AUDIT_AC0001.md
- ROUTES/FIRST_LEVEL/BASELINE_FAILED_F0001.md
- ROUTES/FIRST_LEVEL/BASELINE_PROVED_P0001.md
- ROUTES/FIRST_LEVEL/KILL_BRIEF_v1.md
- ROUTES/FIRST_LEVEL/KILL_DELIVERABLE_v1.md
- ROUTES/FIRST_LEVEL/SEARCH_DELIVERABLE_W1_v1.md

The first combined read was truncated in the middle of KILL_DELIVERABLE_v1.md; this is recorded and will be repaired by an exact-file read. All mathematical derivation will be saved in personally authored W2 files.

Text-only SHA-256 hashes:

```text
e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020  STATEMENT.md
ebb135f8158faff0629a9dab53bb918d6ef775b760162b257a004c3cea66c78b  ROUTES/FIRST_LEVEL/SEARCH_BRIEF_W2_v1.md
74d5cd5f4fa40855e0825a07399af7a7bb8b2122a7f6b52b377296645500ee79  ROUTES/FIRST_LEVEL/BASELINE_AUDIT_AC0001.md
f247c09a7c6d0a988d746e752a7762092a947590cf5dd1e1f5e10f3635105911  ROUTES/FIRST_LEVEL/BASELINE_FAILED_F0001.md
f9b4e05f3e791535c36de88c77a647787a2ca2338c87f497b262ac7fb2dccc6a  ROUTES/FIRST_LEVEL/BASELINE_PROVED_P0001.md
043f4e950ed0953fbbb683975ec56d7c09c0fb317f81ca7fdb6a6ce2072bd913  ROUTES/FIRST_LEVEL/KILL_BRIEF_v1.md
a4ec4b959f817090e03f79c1709755a7faabd704a5345584657ce4e5a1eb0101  ROUTES/FIRST_LEVEL/KILL_DELIVERABLE_v1.md
bfa7801a4b7dafb04b26bc19126f73673aa8f98b08a11ebe016f2b6e0d9d8d54  ROUTES/FIRST_LEVEL/SEARCH_DELIVERABLE_W1_v1.md
```

The exact-file reread of KILL_DELIVERABLE_v1.md repaired the first output's truncation. Personally authored files initially created: INPUT_MANIFEST_W2_v1.md and SEARCH_WORKING_W2_v1.md.

## Final personally authored artifact list and frozen hashes

The mathematical derivation is in SEARCH_WORKING_W2_v1.md; the immutable result is SEARCH_DELIVERABLE_W2_v1.md. One root-registered candidate-generation source and its named runner were executed, but import of scipy failed before any optimization, as preserved in the log. No result JSON was generated, no rerun occurred, and no external mathematical input was obtained. Root's registration/runtime messages were procedural only.

```text
ba1cd62ef4d8b0e464189555ac0a21cf14b07b683e96a9cca1505f7e6da1e0ca  ROUTES/FIRST_LEVEL/SEARCH_DELIVERABLE_W2_v1.md
d2ba17c2be8fc76042597c863a1950df754d338da090579c71f2ea227b101df0  ROUTES/FIRST_LEVEL/SEARCH_WORKING_W2_v1.md
5c36b870a29c45d7b26a7adcff9ada1be71c11eb5a6a5cd5e85bd3efdf68462c  EVIDENCE/FIRST_LEVEL_W2/search_three_cells_v1.py
fa899e277fb9b71ee0e8bc309513282981d03f3372a21ee9237cc34ccfeebd74  EVIDENCE/FIRST_LEVEL_W2/search_three_cells_runner_v1.py
765005d74b519f18d61d641f113550e3d0ebb568f535863d08c0245714e41cdf  EVIDENCE/FIRST_LEVEL_W2/search_three_cells_v1.log
```

No reads beyond the exact supplied allowlist and personally authored files occurred. No web or subagents were used.
