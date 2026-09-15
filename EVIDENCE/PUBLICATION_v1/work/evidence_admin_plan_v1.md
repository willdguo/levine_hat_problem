# Evidence supplement administrative plan

The bounded administrative operations are source inspection, archive directory inspection, selective byte-preserving copying, hashing, and writing the portable replay wrapper and inventory. Each operation is expected to take under `30` seconds; source text is modest and no mathematical executable, classifier, filter, or replay will be run. The selected archive is read as data only. Extraction will accept only explicitly named regular members with safe relative paths. Original files remain unchanged and outputs use exclusive creation.

Named build script: `evidence_build_v1.py`. Named log: `evidence_build_v1.log`. Named result: `evidence_build_result_v1.json`. Output ownership: `PROOF/reproducibility/` only. Mathematical execution remains deferred for root review of stage budgets.
