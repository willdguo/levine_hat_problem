# W2 template-score computation plan — v1

Status: planned, NOT EXECUTED; awaiting explicit root registration.

Source: `EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_v1.py`.
Purpose: enumerate exact local score and complete cut-range data for each of five supplied template graphs and all 128 endpoint orientations. Every class assignment and every one of eight rows is included, with direct-max and complementary-range agreement checked. Group by the actual endpoint parities of the balanced basis cuts from W1R2 v2.

Complexity: sum over templates of 128 * 2^C * 8 * 14 elementary token evaluations, with C=(4,4,5,5,6); below 2.3 million token evaluations plus small cut bookkeeping. Predicted runtime under 10 seconds; memory under 30 MB. Explicit execution timeout: 30 seconds, imposed by a separately recorded timeout runner if the platform lacks a timeout command; no inline stdin will be used.

Exact command planned: `python3 EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_v1.py --output EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_certificate_v1.json --summary EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_summary_v1.json`, with standard output/error captured in `EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_run_v1.log` and explicit timeout 30 seconds. Named runner may be added before execution with root informed.

Outputs: the named certificate JSON (every actual cut range and score), named summary JSON (syndrome to exact score multiplicities), named run log. No output proves a universal global assertion. A paper derivation or independently checkable exhaustive exact certificate will distinguish scope and candidate status.
