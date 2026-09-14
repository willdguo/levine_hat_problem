# Comparator v1 additional tool-input incident

This is an append-only supplement to COMPARISON_INPUT_MANIFEST_v1.md. The original manifest records the assignment and all 47 permitted file hashes as checked before comparison. This supplement records an additional, prohibited, non-file input received later. The original manifest is not overwritten.

The comparator invoked `collaboration.list_agents` with `{}` while awaiting root's operational registration of its prepared new replay/comparison run. The tool returned the statuses of the current root-tree agents. For completed agents, its result included their final answer text, rather than a bare lifecycle status.

The response exposed a completed `/root/hostile_local_catalogue_v2` summary stating `PASS` for exact LHC-1 v2, identifying HOSTILE_v1.md and its input manifest, and reporting replay/full-catalogue checks. It also exposed a completed `/root/hostile_all_low_v2` PASS summary, completed reconstruction summaries for LHC-1 and NINE_SEED_EXTENSION, and the names/statuses of other live root-tree agents. These were not in the assignment's allowlist. No referenced files were opened. The comparator did not solicit mathematical advice from those agents and has not used their verdicts as a premise, but the exposure itself violates the required clean input boundary.

Immediately after observing the response, the comparator sent root an incident disclosure, withdrew its pending operational registration request, and stopped substantive mathematical comparison. No compiler, mathematical source, runner, replay, postprocess, or inline mathematical program had been executed. There was no source/output overwrite and no promotion.

The incident is specific to this comparator attempt. It does not establish that either submitted mathematical proof is false. A fresh comparator with a new immutable output version is required; simply suppressing mention of the exposure or reissuing this attempt's verdict would not restore isolation. The submitted candidate and reconstruction need not be modified merely to remedy this comparator's operational error.

All personally prepared execution files under EVIDENCE/LOCAL_HIGH_COMPARE_v2 remain unexecuted. Their identities are recorded in RUN_PLAN_v1.md and the comparison report. The tool response was not saved as an exact wire-byte object, so this supplement does not invent a raw-response digest. It records the invocation and the material exposure actually observed.
