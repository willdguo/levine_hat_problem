# Exact comparison v1 — LOCAL_DEFICIT_OBSTRUCTION candidate v1 / reconstruction argument v2

**Verdict: PASS for the exact four-item claim, its mathematical proof, the accepted mechanism, and complete finite-certificate agreement.** This verdict applies only to the frozen versions and evidence identified below. It is a same-family exact comparison; it does not promote the claim, confer an outside-family label, complete the entire audit cadence, or resolve S-0001. Authoritative claim status is not changed by this record.

The candidate and reconstruction concern exactly one six-class partition. They correctly establish an auxiliary counterexample with local sum 75 and global score 335/32. The global score is below the S-0001 threshold, so neither argument refutes S-0001. No strengthening to a family of partitions, class-count minimality, local-sum optimality, route closure, or universal global upper bound is present or endorsed.

## Exact version and input boundary

| Principal input | SHA256 |
|---|---|
| `STATEMENT.md`, fixed S-0001 | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CLAIM_CONTRACT_v1.md` | `4362161e81bedcfad6da1d79db8d514be982bdca7adcec4eaf3440afc4dbf30f` |
| `CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CANDIDATE_PROOF_v1.md` | `a087181773faf62559d34dd5baa4e745b4098ce74a82ca38a89fc3b3eea5f4fa` |
| `CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/PREAUDIT_BRIEF_v1.md` | `c912ba2448b7a1099b54d50e68d9977d0427c3382ddb3e3358b74054bec75deb` |
| `AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_v2.md` | `614fbe5d285140eff78c4a5f8b2c15d02de4692d3c9f49aeb77719fdc3700c3f` |

The complete sixteen-file external input list and actual byte hashes are in `COMPARISON_ACTUAL_INPUT_MANIFEST_v1.md`, SHA256 `955a8da95223b64de156a1f17f719969367595f36152b0a4b5e7c021ec1a14f6`. The governing allowlist is `COMPARISON_INPUT_MANIFEST_v1.md`, SHA256 `cf6593faf5e3374b434760b67e8c3727c18fb1bf605e9968d173ea474a4ed0dc`. All sixteen external input hashes matched, including reconstruction source, runner, plan, full-row JSON, standalone table, log and receipt. Promoted dependencies: none.

No forbidden references were followed. In particular no candidate copied evidence, earlier reconstruction source/runner/plan or argument v1, hostile or leakage verdict, root record, route/search record, other candidate, or web source was read. No children were used. This comparator is proof-aware: it was expressly given both the candidate proof and reconstruction v2. Its input isolation must not be confused with the reconstruction agent's separately recorded proof-blind input boundary.

## Object, hypothesis and quantifier map

| Fixed requirement | Candidate and reconstruction correspondence | Finding |
|---|---|---|
| Frequency labels are four low-bit-first binary coordinates; dot product is modulo two | Candidate uses parity(a & x); reconstruction uses p(a & x); comparator uses the sum of four coordinate products modulo two | Same linear forms and original row labels |
| Exactly thirty distinct tokens (a,b), 1<=a<=15 and b=0,1 | Both use each of the two ordered endpoints at every frequency once | No token omitted, merged or duplicated |
| Exactly the fixed partition `(05,42,12,15,10,15,45,04,01,02,53,43,13,23,05)` | Candidate endpoint table, reconstruction tuple, reconstruction source/payload and comparator recurrence agree at all fifteen positions | Identical singleton object; order within pairs retained |
| Six nonempty original classes 0,...,5 | Labels 0,5 occur at a=1; 4,2 at a=2; 1 at a=3; 3 at a=11; no other labels occur | Exactly six classes |
| All separation | The two entries differ in every one of the fifteen ordered pairs | Global separation holds and is inherited by each restriction |
| Original class bits are independent and fair, shared at every occurrence | Candidate mask m and reconstruction mask e both mean bit c controls the original class c, c=0,...,5 | Exactly the same 64 equally weighted global assignments |
| Literal affine score `(a dot x)+b mod 2`, interpreted in {0,1} | Candidate's two terms use ell_a and 1-ell_a; reconstruction sums `(p(a & x)+b)%2` | Identical integer score for every token, assignment and row |
| Every row, including zero | Both maximize over x=0,...,15; the reconstruction JSON has all sixteen scores per state | No nonzero-row substitution or omitted maximizer |
| Every nonzero z=1,...,15 and its actual H_z | Both frequency tables and reconstruction token triples use precisely a!=0 with a dot z=0 | All fifteen labelled restrictions covered without orbit reduction |
| Restrict original classes without splitting or merging; delete empty classes | Each token retains c(a,b); surviving class sets are derived from that restriction | Five classes for z=2,8,10, with absent classes 2,3,4 respectively; six classes otherwise |
| Literal A3 under any linear identification of H_z | Both identify all local functionals through restriction of ambient rows | Exact local maximum, not a relaxation or another local statistic |
| None-sharp means every one of fifteen restrictions differs from 81/16 | Each exact score is 5,79/16 or161/32, all different from81/16 | All fifteen hypotheses established numerically, using sharpness as defined |
| Quantifier scope | Exactly this one partition is evaluated for all 64 assignments, all sixteen rows and all fifteen nonzero z | Universal coverage is over the required finite internal domains, not over other partitions |

The global set partition is completely specified before any local calculation. Consequently local relations on shared token sets agree because they are restrictions of the same equivalence relation. Neither proof needs a local-to-global gluing lemma, independent local choices, or pairwise compatibility assumption. There is no coordinate translation or changed affine constant: the only local identification is linear, and b remains the original labelled constant.

## Mathematical correctness of the mechanisms

For nonzero z, a -> a dot z is a nonzero functional on F2^4; its kernel H_z has dimension three. Nondegeneracy of the coordinate dot product implies H_z's annihilator has dimension one. It contains z, hence is precisely {0,z}. Restriction of ambient functionals x -> (a -> a dot x on H_z) therefore has that kernel and has eight distinct images, all of H_z's dual. Ambient rows x and x xor z represent the same local row, and every local row occurs exactly twice. This argument remains valid when z dot z=0. Taking the maximum over all sixteen ambient rows gives exactly the eight-row rank-three maximum.

For C_z surviving original classes, each assignment of their bits occurs 2^(6-C_z) times in the 64 global masks. Scores are independent of the absent bits. Thus averaging the local maximum over all 64 masks gives the required normalization 2^(-C_z), even on the three planes with a missing class. This uses uniform marginal counting, not independence between planes. Both candidate and reconstruction use the correct order: maximize for each fixed mask, then average the maxima.

The candidate's recurrence is correct for every class-weight vector. If i is the least set-bit position of nonzero m and r=m-2^i, then mask m differs from r only by selecting class i. The score therefore increases by exactly w_(F,i)(x). The initialized zero mask and r<m prove every row score by induction. All terms are ordinary integers; modulo two is used only for affine values and bits. Maximizing all sixteen scores gives the claimed M_F(m).

The reconstruction instead evaluates the defining token sum directly. Inspection of `reconstruct_direct_v2.py` confirms that its loops cover z=1,...,15, e=0,...,63, x=0,...,15, every selected a and both b values. It obtains class labels from the same PAIRS object, computes each bit from e, and adds the literal affine contribution. The global loop uses all a=1,...,15. It then takes actual maxima and sums before asserting the contract's expected results. Its hardcoded EXPECTED vector is an assertion target only; it is not used to generate row scores, maxima or totals. There is no imported candidate evidence, optimization, symmetry quotient, sampling, class renaming or formula forcing the desired score.

These are two correct evaluations of the same score. Direct summation replaces the candidate's computational recurrence but preserves every original state and every score term. The recurrence itself was checked mathematically and was independently implemented for the complete numerical comparison below. Thus the candidate's recurrence was not skipped merely because another computation reached matching aggregate conclusions.

## Complete finite-certificate check

A bounded additional check was proposed to root with named source, runner, plan, runtime, timeout, log and result paths. Root then explicitly reported reviewing the complete source/runner/plan and registering the exact version in REGISTRY **before execution**, and authorized one invocation. This comparator did not read REGISTRY or any other root record. Exactly one invocation occurred:

`python3 EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_COMPARE_v1/run_compare_v1.py`

The registered source independently implements the candidate's class-weight recurrence and computes dot products from four binary coordinates. It neither imports nor executes the reconstruction source or candidate evidence. After verifying all sixteen external input byte bindings, it recomputes every state and compares the entire parsed reconstruction JSON object with the expected object, including list order, data types, all token triples, all row scores, all maxima, column sums and rational fields. It also parses the identified complete tables and requires every ordered state and sum row to match the recomputation; omitted, duplicated, reordered or extra rows would fail equality.

The check passed all of the following with no mismatch:

- 30 fixed endpoint assignments; all fifteen candidate frequency rows; all fifteen reconstruction restriction/surviving-class/score rows; all 210 restricted token appearances.
- All 16 domains, each with 64 assignments and sixteen rows: **16,384 row scores**. This is complete coverage, including x=0 and the absent-bit duplicates.
- All **1,024 maxima and sixteen column totals** in each of the candidate proof, reconstruction argument v2 and standalone reconstruction maxima table. The same complete comparison was performed for each of the three tables.
- Every stored exact score, the entire ordered local vector, all fifteen nonsharp comparisons, the auxiliary excess, deficit and shortfall, global score and original-threshold margin.
- Reconstruction receipt source/runner/plan hashes and successful bounded exit, consistent with the frozen evidence.

The comparator execution receipt records Python 3.11, elapsed time `0.046452999114990234` seconds, timeout twenty seconds, `timed_out=false`, `exit_code=0`, and unchanged source bytes. The result, receipt and complete log were read back after execution. No further mathematical execution, source revision, or rerun occurred.

| Comparator artifact under `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_COMPARE_v1/` | SHA256 |
|---|---|
| `compare_exact_v1.py` | `9f928802d390cf96dd49d19194a8b7c1c28046664cd15fc3705477532e93bab0` |
| `run_compare_v1.py` | `e1ebc9c12799f0afe559f8ea52d9b7a9dba14637e884092b5de74f18a70bef02` |
| `RUN_PLAN_v1.md` | `ecd2c448ac781fc0cf15f782d070d12df9db1d2ae80e36871235a33cc6d3eebd` |
| `comparison_exact_v1.json` | `f6e47e309e6ef44ba7912e7255374201ec4d8fe08b11580f08efc58f5484385d` |
| `comparison_run_v1.log` | `f8eb7fee77271667594fd78e653a010f45b5e00502052281a1681dea9c55a72d` |
| `comparison_execution_v1.json` | `d83b23f69a6b1fd6689b19a8fce5bb1eaec6931d5f5b6dfaf0a495a4fc8ef8c7` |

## Every fixed output and its scope

| Contract item | Exact verified result | Consequence |
|---|---|---|
| 1 | Fixed ordered partition, exactly six nonempty classes, all separated; actual restrictions and row domains as above | The singleton has all structural hypotheses required by the auxiliary assertion |
| 2 | Local maximum sums in z order: `(320,316,322,322,322,320,322,316,320,316,322,320,320,322,320)` | Dividing by64 gives exactly `(5,79/16,161/32,161/32,161/32,5,161/32,79/16,5,79/16,161/32,5,5,161/32,5)`; none equals81/16 |
| 3 | Six local sums are320, three are316, six are322; total4800/64=75 | `75-2397/32=3/32>0`; total deficit is `15*(161/32)-75=15/32=9/16-3/32` |
| 4 | Global maximum sum670; `A4=670/64=335/32` | `171/16-335/32=7/32>0`; the singleton satisfies the original proposed global bound |

All rational reductions are exact. In denominator64 the sharp score has numerator324, while every local numerator is316,320 or322. Establishing nonsharpness uses only the fixed definition of sharpness, not the catalog's classification or a numerical gap theorem. The deficit equality is just the algebraic identity for a sum of fifteen differences; it introduces no rank-three theorem or additional hypothesis.

The resulting existential witness refutes exactly the universal auxiliary assertion that every all-separated none-sharp partition has local-score sum at most2397/32, equivalently the stated deficit lower bound. Its strict global margin prevents treating it as an S-0001 counterexample. No step proves a statement about all other partitions, the optimum A4(P4), the matching lower bound, or V2.

## Accepted brief, dependencies and version history

All three accepted brief requirements are met: work directly from the fixed token definition and immutable contract; retain original class identities and the entire row domain under restriction; assess the auxiliary assertion and original target separately. The contract permits elementary linear algebra and a complete finite calculation. It does not require a specific recurrence implementation. The reconstruction's direct enumeration is therefore a compliant mechanism change in implementation, not a change of claim, object, hypothesis or proof boundary. There is no unproved reformulation, relaxation, external classification or unpromoted lemma dependency.

The allowed reconstruction input manifest records only S-0001, the contract and brief as supplied mathematical inputs. The allowed change/freeze record reports administrative parent messages about status wording, v2 source/runner/plan, pre-execution registration, and preservation/correction of the generated argument. Neither record reports candidate-proof mathematics being transmitted. The inspected reconstruction source contains only the fixed partition and expected outputs already present in the contract, elementary reasoning, and its own direct enumeration. Within this permitted evidence, its proof-blind input account is consistent. This comparison does not claim to have audited inaccessible message history or root registration records.

The source/runner/plan v2 receipt matches the current allowed bytes and records a successful twenty-second-bounded execution taking `0.09609198570251465` seconds. Source v2 is expressly designed to generate argument v1. Corrected argument v2 is a separate frozen document: the allowed change record states that its title and one computational-description sentence were changed so that the bound of thirty additions applies to each row score, while a table entry additionally takes a maximum of sixteen row scores. The actual v2 sentence is mathematically correct. The change record also discloses a transient edit/restoration of v1 before v2 was preserved. This history is not concealed or represented as a pristine untouched draft history.

The earlier excluded v1 files were not read, so their claimed byte-for-byte restoration and the v1-to-v2 source comparison are recorded as provenance statements from the allowed change record, not independently checked historical facts. This limitation does not leave the current v2 mathematics or certificate unchecked: current v2 text, all allowed source/evidence hashes, every stored row score and every table entry were checked directly. No conclusion in this verdict relies on the uncorrected v1 sentence or on executing the generator again. Likewise, the candidate's copied historical certificate was not verified here because it is outside the allowlist; the present conclusion rests on its explicit proof and fully checked table together with the independent reconstruction evidence.

No discrepancy was found in any permitted mathematical claim, hypothesis, object, internal quantifier, dependency, output or accepted mechanism. No missing candidate step was bypassed in reaching this verdict. This is not a statement about disputes or findings in unread audits. Further correction requires a new comparison version; this record and its bound evidence are immutable.
