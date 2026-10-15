# Independent reconstruction input manifest

Version: 1. Date: 2026-10-08 UTC.

## Assignment and isolation

The parent assigned a fresh, proof-blind independent reconstruction of every conclusion of the finite-object CONTRACT_v1.md, with no imported premises and no verdict on any unseen proof. The assignment authorized reading exactly the three pre-existing campaign files listed below and writing only the two named reconstruction outputs in AUDITS/HEAVY_CORE_CONCENTRATION_v1. It prohibited proof/author/audit/checklist/leakage/routes/registry/failed/history/team or directory-listing reads, mathematical execution, external access, further delegation, and promotion.

The worker did not inspect any such prohibited content. No other worker's mathematical findings or proof hints were received. The parent's task description supplied the candidate name, input/output paths, exact expected input hashes, scope, restrictions, and reporting instructions; it supplied no additional mathematical premise or proof plan.

## Exact allowlisted file inputs

All paths below are relative to /workspace/scratch/460af07d77b1/levine_campaign. Each hash was computed locally before the file content was read, and matched the parent-supplied value.

1. STATEMENT.md
   - Revision: frozen S0001.
   - SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5.
   - Exposure: entire file.
   - Role: campaign context and boundaries only. The user-supplied game bounds and any other historical/status language in this file were not used as mathematical premises.
   - Its GitHub URL and source-blob identifier were seen as text only; neither was opened or otherwise retrieved.

2. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md
   - Revision: version 1.
   - SHA-256: 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7.
   - Exposure: entire file.
   - Role: sole mathematical specification. Its definitions and quantified hypotheses define the objects; every claimed conclusion is independently derived in the reconstruction rather than treated as an established result.

3. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/BRIEF_v1.md
   - Revision: version 1.
   - SHA-256: f44dc6b9b5cf27087102f8fc791e2a8852c29593fde2e427054b8443371c2d46.
   - Exposure: entire file.
   - Role: proof-blind reconstruction instructions and scope. It contains no mathematical proof plan used by the worker.

## Other exposures and dependencies

- The parent assignment text, system/developer instructions, tool descriptions, environment metadata, working-directory path, UTC date/time reminders, and administrative tool results were visible.
- These supplied operating instructions and context, not additional mathematical premises.
- The worker used general elementary mathematical knowledge: finite conditional expectation, finite Doob martingale telescoping, Jensen's inequality for the exponential, elementary exponential/hyperbolic-cosine power series, natural logarithms, elementary differentiation/integration, finite-field dot products, and elementary graph counting. The bounded-difference moment estimate, minimum estimate, row-diameter estimate, complement-symmetry step, core bounds, numerical dimension threshold, and degeneracy optimization are derived explicitly in the reconstruction. There is no imported theorem dependency from another campaign artifact.
- All arithmetic in the mathematical argument was performed by reasoning while drafting. No calculator, computation script, theorem prover, enumeration, simulation, browser, web search, external source, or delegated worker was used.
- No campaign directory listing or search was performed. No proof, author manifest, other audit, checklist, leakage report, routes, registry, failed-work record, history, or team output was read.
- The worker's own reconstruction text and its administrative file hash are also visible to the worker. This is newly generated output, not an additional proof input.

## Administrative operations

The worker used shell tools only for the following authorized administrative operations:

1. Compute SHA-256 digests of the three allowlisted inputs.
2. Read those three inputs with cat.
3. Create the specified output directory if necessary, without listing or reading its contents.
4. Write each specified output using shell noclobber redirection, so an existing file is not overwritten.
5. Mark each output read-only with chmod 444.
6. Compute hashes of the generated output files and, if needed, recheck hashes of the three allowlisted inputs.

No command executed mathematical analysis. The creation and hashing operations do not expand the set of mathematical inputs.

## Output artifacts

1. AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_v1.md
   - SHA-256: 79c1b238c8754baf6799d39878fb6888a373451d0311106297d16a7febdca609.
   - Result: complete independent arguments for every contract conclusion, including all listed edge cases and the finite-object boundary.
   - Written with exclusive/no-clobber semantics and made read-only immediately after creation. No revision or replacement was performed.

2. AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
   - This manifest.
   - Written with exclusive/no-clobber semantics and made read-only immediately after creation. Its SHA-256 digest is reported to the parent after creation; it is not inserted here, avoiding a self-referential hash.

No result was promoted, no verdict on an unseen proof was rendered, and no files outside these two outputs were modified by this worker.
