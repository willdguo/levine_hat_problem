# Hostile audit v1 — execution-procedure deviation record

This immutable record preserves a computation already completed before the root's message supplied the campaign's pre-computation registration requirements. It does not retrospectively register that computation or confer admissible evidence status. No further executable mathematical check was run after that message.

- Named source: `AUDITS/COMPONENT_AVERAGING_v1/HOSTILE_CHECKS_v1.py`.
- Source SHA-256: `e7aacd9772cf11ab71c5a1f3379f7cdfee8d403f24178f52dfc794042be99395`.
- Exact command: `python3 AUDITS/COMPONENT_AVERAGING_v1/HOSTILE_CHECKS_v1.py > AUDITS/COMPONENT_AVERAGING_v1/HOSTILE_CHECKS_v1.json`.
- Working directory: `/Users/williamguo/Documents/codex/Levine Hat Problem`.
- Output: `AUDITS/COMPONENT_AVERAGING_v1/HOSTILE_CHECKS_v1.json`.
- Output SHA-256: `7138663d21bc72eaf3461d4e2c8189f52706441716cc608a9d7bc265d4afd8ba`.
- Execution: `functions.exec` calling `exec_command`; initial `yield_time_ms=1000`, session ID `55116`; subsequent `write_stdin` poll reported completion with exit code 0.
- Explicit execution timeout: none. The 1000 ms yield was not a timeout.
- Runtime analysis before execution: none saved.
- Root registration before execution: none.
- Source under `EVIDENCE` before execution: no; the named source was saved under the audit directory.
- Separate stderr log: none. No stderr was returned in the tool transcript. The tool transcript is the only execution-session log.
- Inline stdin program: none; execution used the named source file.

The source and JSON output remain preserved at the paths above. Reported finite-test successes are excluded from the mathematical verdict in `HOSTILE_v1.md`, which rests solely on the complete analytic checks recorded there. Root was notified of these exact deficiencies and metadata immediately after the pause instruction.
