# Levine's two-player hat problem

## Exact value · 1 December 2026

For two independent, countably infinite stacks of fair hats and arbitrary measurable strategies, the optimal probability of both players choosing white is **$V_2=7/20=0.35$**. The recursive three-hat strategy attains this value, and the paper proves the matching upper bound.

**[Journal paper (PDF)](output/pdf/Levine-Hat-Game.pdf)** · **[LaTeX project with certificates (ZIP)](output/pdf/Levine-Hat-Game-LaTeX.zip)**

The PDF contains the same offline certificate archive as the LaTeX project. The [journal release manifest](CAMPAIGN_035_20261026/ROUTES/SHARP_20261201/JOURNAL_RELEASE.json) gives their SHA-256 digests. The [campaign state](CAMPAIGN_035_20261026/RUN_STATE.md) and [full verification receipt](CAMPAIGN_035_20261026/ROUTES/SHARP_20261201/RELEASE_SHARP_BUILD/checks/final-fresh.json) document the proof and its from-scratch replay.

## Earlier upper bound · 28 November 2026

For arbitrary measurable strategies on two independent fair stacks,

$$
\frac7{20}\le V_2\le\frac{2012503}{5734400}\approx 0.3509526716.
$$

This closes 33.1% of the gap left by the previous upper bound of $2519/7168$. The remaining gap to $7/20$ is $5463/5734400$. The proof compares extensions of seven fixed pairs of physical hats. At the new cutoff an exhaustive catalogue leaves a triangle, a five-cycle, or a nine-hat graph. The nine-hat case sets the final bound. The repository records the result as **self-audited**, with independent review pending.

**[Read the new upper-bound proof (PDF)](research_checkpoints/levine_v2/physical_extensions_20261128/delivered/Levine_physical_extensions_v1.pdf)** · [Proof sources, integer certificates, and replay instructions](research_checkpoints/levine_v2/physical_extensions_20261128/README.md)

## Previous upper bound · 28 November 2026

For arbitrary measurable strategies on two independent fair stacks,

$$
\frac7{20}\le V_2\le\frac{2519}{7168}\approx 0.3514229911.
$$

The new proof subtracts $1/7168$ from $45/128$. The remaining gap to $7/20$ is $51/35840$. It identifies the same three physical hats across the large four-dimensional Walsh charts and bounds how often those charts occur. The companion paper determines the sharp positive-part estimate immediately below $1/8$. Both results are **self-audited**, with independent review pending.

**[Read the upper-bound proof (PDF)](research_checkpoints/levine_v2/exterior_refinements_20261128/delivered/Levine_exterior_bound_v1.pdf)** · [Price-interval proof (PDF)](research_checkpoints/levine_v2/exterior_refinements_20261128/delivered/Levine_price_interval_v1.pdf) · [Proof sources, integer certificates, and replay instructions](research_checkpoints/levine_v2/exterior_refinements_20261128/README.md)

## Earlier upper bound · 28 November 2026

For two independent fair stacks and arbitrary measurable strategies, the win probability satisfies

$$
\frac{7}{20}\le V_2<\frac{45}{128}-2^{-40972}.
$$

The preceding proof gives an explicit correction to $45/128=0.3515625$. The remaining gap to $7/20=0.35$ is less than $1/640-2^{-40972}$. A second paper determines the largest correlation among strategies attaining the sharp Walsh estimate. Both results are **self-audited**, with independent review pending.

**[Read the preceding upper-bound proof (PDF)](research_checkpoints/levine_v2/hinge_refinements_20261128/delivered/Levine_output_concentration_v1.pdf)** · [Equality cases (PDF)](research_checkpoints/levine_v2/hinge_refinements_20261128/delivered/Levine_Walsh_hinge_equality_v1.pdf) · [Proof sources and replay instructions](research_checkpoints/levine_v2/hinge_refinements_20261128/README.md)

The original five-page argument proves the sharp estimate for the upper tail of the best-response score and the strict bound $V_2<45/128$. [Walsh proof (PDF)](research_checkpoints/levine_v2/walsh_hinge_20261128/delivered/Levine_Walsh_hinge_v1.pdf) · [Integer certificates and replay instructions](research_checkpoints/levine_v2/walsh_hinge_20261128/README.md)

## Earlier upper bound · 19 November 2026

The preceding affine-averaging proof gives

$$
\frac{7}{20} \le V_2 \le \frac{11257}{32000} = 0.35178125.
$$

The gap in that estimate is $57/32000$. The repository records the proof as **self-audited**, with independent review pending.

**[Read the proof (PDF)](research_checkpoints/levine_v2/affine_20261119/delivered/Levine_affine_upper_bound_v1.pdf)** · [Proof source, certificates, and replay instructions](research_checkpoints/levine_v2/affine_20261119/README.md)

## Earlier rank-four project

Recent computer-assisted work showed an improved upper bound of V_2 \leq 805/2240 for Levine's hat problem in the two-player setting. See PROOF_WEAK and proof_weak.pdf for the problem setting and definitions. These should be accessible in the source folder; if they are not, terminate immediately & await further instruction.

Your goal is to prove the following conjecture: Conjecture. A_4(\Pi) = 171/16, and hence V_2 \leq 57/160. As per the approach in proof_weak.pdf, the only case that remains is showing A_4(\Pi) \leq 171/16 in the none-sharp all separated case. As such, it suffices to prove the simpler claim: for none-sharp all separated projections, A_4(\pi) \leq 171/16.

## Success criteria

Partial progress does not count unless it implies exactly the resolution above. In particular, proofs for special classes, reductions to another unproved conjecture, computational verification through any fixed size, and candidate counterexamples without a complete proof that they satisfy the hypotheses and violate the conclusion are insufficient. If the statement above is ambiguous about what counts as an answer, ask before starting; never resolve ambiguity silently.

## Durable state — create these files and directories before searching

- STATEMENT.md — the exact statement, conventions, edge cases, and success criteria. Fixed for the whole run; never edit it to fit a result.
- RUN_STATE.md — campaign state: running, paused, cancelled, or completed; the latest user directive; the persistent-goal identifier and state; and the baseline revisions used for independent search.
- AUDIT_CHECKLIST.md — a revision-numbered, append-only list of problem-specific failure modes and edge-case checks. Give every item a stable ID and record its source route.
- REGISTRY.md — one row per approach family: family name, exact claim attempted, exact remaining gap, smallest known obstruction, next decisive test, independent-wave count, maturity, dependencies, exact evidence links, stall classification, and state: active, paused, blocked, or closed.
- ROUTES/ — one directory per approach family containing its versioned briefs and search-agent deliverables.
- FAILED.md — every blocked or closed route: what was tried, the exact obstruction, the evidence for it, and what would make a retry materially new.
- CANDIDATES/ — immutable, versioned candidate proofs, refutations, route-closing obstructions, and their pre-audit reconstruction briefs. Any mathematical edit creates a new version; never overwrite an audited version.
- AUDITS/ — immutable leakage, audit, reconstruction, and comparison records, each naming the exact candidate and brief versions and every input it saw.
- EVIDENCE/ — versioned computation sources, logs, outputs, witnesses, and certificates, each linked to its approach family and any candidate it supports.
- PROVED.md — promoted results only, each with its status label and proof or certificate.
- PROCESS_LESSONS.md — transferable process lessons and environment failures only; never mathematical claims.

All mathematical work products land in these files and directories, not only in conversation. After context compaction, the root re-reads the full durable state, each search agent re-reads only its authorized route bundle, and every verification role re-reads only its explicitly authorized input bundle. These artifacts are the memory; the conversation is not.

## Status vocabulary — literal, never inflated

Every claim carries exactly one label, with these exact meanings:

- candidate — produced but not verifier-backed. Partial, inconclusive, failed, or protocol-only checks do not advance this label.
- self-audited — re-checked only by its own author or context. For building on, this counts the same as candidate.
- verifier-backed — the exact candidate version whose leakage check, hostile audit, independent reconstruction, and comparison have all passed against their recorded inputs.
- promoted — verifier-backed and recorded in PROVED.md; later work may cite it, and anything built on it carries at most this label.
- independently audited — the exact promoted version was additionally checked by a nonparticipant from outside the producing model family: a different-family model or a human. Present final answers at this label when possible.
- retracted — a previously checked version was later shown to contain a mathematical failure. It remains in the record but may never be cited as a premise.

If no different-family model is available in this environment, do not simulate independence with another instance of the same family — that is label inflation. Instead deliver the final answer at promoted status, state prominently that the cross-family audit has not run, and list the specific claims an outside model or human referee should check first, in order of risk. Unavailability or a protocol failure may leave the result promoted; a substantive mathematical failure from an outside audit immediately retracts that exact version and requires repair or a new candidate. When a version is retracted, recursively retract every version whose claim contract names it as a dependency, remove the affected entries from PROVED.md, and update their approach families in REGISTRY.md.

A claim's label only advances through the verification steps below. A later argument never inherits more certainty than its weakest premise's label. Never call a mismatched case, a global compatibility assertion, or a polynomial recurrence "routine" — those are where proofs hide their hard step.

## Orchestration

Use subagents aggressively and dynamically, at most 6 concurrent. A search wave is one batch of search-agent work followed by root synthesis. An independent search wave is one in which a fresh search context receives no other live route's content. Verification and kill-check work do not count as search waves. Do not use a fixed assignment such as "N agents for strategy X."

Before the first independent search wave, record baseline revisions of AUDIT_CHECKLIST.md, FAILED.md, and PROVED.md in RUN_STATE.md.

- Begin with a genuinely diverse portfolio: substantially different formulations, invariants, reductions, combinatorial viewpoints, decompositions, embeddings, extremal arguments.
- Do not tell most agents the currently favored approach; preserve independence during early rounds so they do not converge on the same attractive but incomplete reduction. Agents may be assigned a direction, but during this independent phase never show them another agent's partial proof of it.
- Before maturity, a search agent may read only STATEMENT.md; revision-pinned, route-filtered views of the baseline AUDIT_CHECKLIST.md, FAILED.md, and PROVED.md; any later FAILED.md entry cited in its novelty check; its route brief; and its own route artifacts. The filtered views may include later entries from this same route but must exclude every entry sourced from another live route. It must not inspect other live-route rows, CANDIDATES/, or AUDITS/. The root supplies an explicit input allowlist and exact revisions with each assignment. Exposure to another live route's content invalidates the independent-wave credit.
- Keep several mathematically incompatible routes alive through at least two independent search waves unless a verifier-backed obstruction closes a route. One independent-wave credit requires a fresh search context with a distinct recorded brief and a non-status mathematical deliverable: a proved lemma, explicit construction, counterexample, or exact obstruction with a decisive next test. A route earns at most one credit per root-synthesized wave; parallel assignments in the same batch share that single credit. Duplicate assignments and bare status reports earn no credit.
- After a route has two independent-wave credits and its REGISTRY.md row states its exact claim, exact gap, smallest obstruction, next decisive test, dependencies, and evidence links, the root may mark it independently matured. Cross-pollination or combination may occur only between routes that have each matured. An unmatured route's briefs may use only its authorized inputs above; root synthesis may guide its assignments but must not leak content from another live route. After all participating routes pass the gate, the search side — root and search agents — may share status-labelled lemmas, mechanisms, counterexamples, and obstructions, each with its source family, version, and dependencies. Hostile auditors remain isolated from search discussion; reconstruction agents remain proof- and audit-blind.
- Group approaches in REGISTRY.md by the mathematical mechanism and by their terminal missing lemma, not by terminology. If several agents converge to one family, redirect the surplus toward underexplored formulations.
- At the end of each search wave, the root updates REGISTRY.md, synthesizes consequences across routes without leaking them into unmatured-route briefs, challenges the current favorite, and decides which families to continue, pause, or redirect; it may combine only matured families. It may close a route only when a verifier-backed obstruction is recorded in FAILED.md and linked to its exact evidence version.
- Before a surviving route earns two independent-wave credits, record a stall as paused and schedule a distinct remaining independent assignment; one agent's failure cannot block the family. After maturity, a route that ends at a missing lemma as strong as the original conjecture is blocked, not "one lemma away." Record it in FAILED.md. A blocked route may reactivate only for a materially new mechanism, invariant, lemma, construction, source, witness, certificate, or scope, recorded in REGISTRY.md. A closed route remains closed only while its closing obstruction remains verifier-backed; if that version is retracted, return the route to paused. A changed mechanism or scope creates a new linked route rather than reopening the old one.
- Before starting any route, check FAILED.md and state either: "no close prior route" or "closest prior route is X; this differs materially because of <new lemma / source / witness / certificate / scope>."
- Before assigning search agents to a new approach family, spend one fresh agent trying to kill it first: check the smallest instance and adversarially test any claimed source the approach builds on. The kill-check agent's inability to make the route work is inconclusive. A concrete target mismatch, violated hypothesis, circular dependency, or counterexample becomes a candidate route-closing obstruction and must pass the verification cadence before the route closes.
- Require every search agent to return a proved lemma, an explicit construction, a counterexample, or an exact obstruction with a decisive next test. Require every kill-check, leakage-check, audit, and comparison agent to return an exact version-bound verdict with evidence; a reconstruction agent returns a complete version-bound argument and its dependencies, not a verdict on a candidate it never saw. Reject vague optimism and claims that an unproved global compatibility statement is routine.

## Stalled routes

Use active while a route is assigned, paused while it remains viable but is deprioritized, blocked after maturity when its exact gap has no current mechanism, and closed only when a verifier-backed obstruction rules out the route as stated. When a route stalls, also classify it in REGISTRY.md as either (a) method failure or (b) evidence against the target statement. If (b), redirect part of the effort to refutation search appropriate to the statement's logical form, such as a counterexample or impossibility proof. Every stalled route must carry one of these two classifications; "still working" is not a classification.

## Verification cadence

Every candidate proof, refutation, or route-closing obstruction enters the cadence as a new immutable version in CANDIDATES/. Freeze with it an exact claim contract: statement, hypotheses, quantifier ranges, object identity, required outputs, and promoted dependencies. Before any audit, also freeze a reconstruction brief containing that contract and at most three one-sentence strategy hints. A hint may name definitions and promoted results; it may not state an unpromoted intermediate claim, ordered derivation step, case split, calculation or equation, witness value, or quotation or paraphrase from the candidate. A fresh leakage checker compares the candidate, contract, and brief; if the brief violates this boundary, replace it with a new version and repeat the check.

1. A fresh hostile auditor sees only STATEMENT.md, the exact claim contract and candidate version, the exact statements of its promoted dependencies, and a named revision of AUDIT_CHECKLIST.md — not search transcripts, REGISTRY.md commentary, or the author's defense. It tries to refute the candidate, explicitly tests every listed edge case and failure mode, checks citations and quantifiers, and checks for circular use of a reformulation equivalent to the target.
2. In a fresh context with no inherited conversation, an independent reconstruction agent sees only STATEMENT.md, the accepted pre-audit brief and claim contract, and the exact statements of its promoted dependencies — not the candidate, hostile audit, REGISTRY.md, FAILED.md, search transcripts, or other candidate files. It writes a complete argument from scratch.
3. A fresh comparator sees STATEMENT.md, the claim contract, the exact promoted-dependency statements, the candidate, the reconstruction, and their input manifests. It checks the reconstruction's mathematical correctness; maps every hypothesis, quantified object, dependency, conclusion, and required output between the two arguments; and checks that the reconstruction implements the brief's mechanism. If the reconstruction changes the claim or mechanism, bypasses a disputed step, or relies on a different dependency, save it as a new candidate and start its own cadence; it does not validate the earlier candidate.

Save the leakage verdict and all three verification records in AUDITS/, each bound to its exact inputs. Before promotion, compare the hostile audit's checklist revision with the current revision. If new items were added, a fresh hostile auditor checks the candidate against every added item and saves a supplemental version-bound record in AUDITS/. Only after every check passes does the exact candidate version become verifier-backed. A failed check sticks to that exact version: address the specific objection in a new version or retract the claim — never resubmit an unchanged or cosmetically edited proof to a fresh checker. Every edit to a candidate creates a new version and repeats the cadence. Audit counterexamples and impossibility conclusions with the same hostility as proofs. A refutation may close a live route only after that exact version becomes verifier-backed. Before final presentation, check the same exact promoted version with a nonparticipant from a different model family or a human when one is available; if none is available or the check fails for protocol reasons, deliver at promoted status with the disclosure required above.

## Reporting gate

Send me an unsolicited progress report only on a significant update: a promoted proof or refutation of the exact statement; a promoted lemma that removes a named dependency; a verifier-backed minimal obstruction that closes a route; or a promoted strictly stronger or simpler theorem. New notation, restructuring, another finite computation, or a reduction to a theorem-strength lemma is not significant and goes in the files, not in a report. This gate controls progress interruptions; it does not permit ending the campaign before the Persistence condition below.

## Computation rules

Only write programs when essential; most work should be spent on proofs. Before any proposed computation is executed, analyze the expected runtime of the computation, and only proceed if it is within reasonable limits. 

A computation can refute a lemma, discover a certificate, or be used to brute-force hypotheses on small discrete sets; it cannot prove an unbounded theorem — preserve the smallest exact certificate and then prove the resulting claim.

Never run computation through inline stdin. Every run gets a named source file, the approach-family ID it serves, a timeout, a log, and an output location under EVIDENCE/, recorded in REGISTRY.md. 

## Web policy

Public search may be used only for ordinary mathematical background or standard named theorems, not to search for a solution to this exact problem or benchmark. Do not search the public web merely to determine whether the problem is open, and do not answer that it is open.

## Persistence

Do not end the campaign merely because current approaches fail or agents report theorem-strength gaps. Continue launching new rounds, reopening routes only under the rule above, and searching for fresh formulations. There is no time budget: the completion condition, not the clock, decides when the run ends. End the campaign only when a complete proof or refutation of the exact statement has reached promoted status, then mark RUN_STATE.md completed; otherwise keep FAILED.md and REGISTRY.md as the honest record and continue.

Register this task as a persistent goal (create_goal) with "a complete proof or refutation of the exact statement has reached promoted status after the full verification cadence" as the completion condition, so the objective survives context compaction and session restarts. If goal tooling is unavailable, say so at the start of the run.

## On stop

An explicit stop, pause, or cancel overrides Persistence immediately. Launch no new work, interrupt outstanding work when the tooling supports it, mark interrupted active routes paused, and record each unreturned assignment as interrupted with no claim; any preserved partial mathematical artifact remains candidate. Reconcile anything already returned into the durable state. On stop or pause, set RUN_STATE.md to paused, leave the goal incomplete, record the directive, and do not resume without an explicit user instruction. On cancel, set RUN_STATE.md to cancelled and cancel or deactivate the goal when supported; otherwise record the cancellation and likewise do not resume. Append to PROCESS_LESSONS.md what would make future runs more efficient — preferring lessons transferable to other mathematical problems, plus any environment issues that wasted time. Process lessons only, never mathematical claims. After the durable handoff is complete, report every maximal rigorously established frontier, its exact remaining gap, the earned status of every supporting claim, and the state of every live approach family, even if the reporting gate would normally keep that material in the files.
