# Final release acceptance

The distribution consists of `levine-proof.tex` and `levine-proof.pdf`. The LaTeX SHA-256 is `01b762761caceb72e045c0465777941265ac70c484a174d6eadd6d3dcb2a37bc` and the PDF SHA-256 is `eff29acb305b0b549b39ca1283571aa4da3be0203dd7b997303596257a518f91`. The embedded offline payload has SHA-256 `c8660fe6fa8792f62f65c238a59f87c1b56296613adbc8ecad1242788c41af55`. All 21 pages have passed visual inspection and an independent compilation produced identical PDF bytes.

The final stored-data and native-regeneration runs use the two log names `final-stored.log` and `final-fresh.log`. Each writes a JSON receipt on success. The fresh run executes the exact command printed in the distributed source, with `--jobs 4` and a receipt path, from a directory containing only an isolated copy of the LaTeX source. It regenerates the November Git inputs offline. It includes the additional comparison of every physical-cover output with the exact cut-space basis sent to orientation recovery.

The earlier `replay-full.log` records a deliberately interrupted run of a predecessor launcher. Raw integers and native generators were unchanged in the final revision. Only the final-named receipts are used to seal the released files.

The exact final source passed stored-data verification, including the 537 cut-space cover outputs and all 1,288 recovered orientations. The terminal receipt is [final-stored.json](final-stored.json), SHA-256 fb5517e1522135d5b8ea64ce87a263130861f9745e7a83c37ff888c36600c1e8. The successful full native run is recorded in [final-fresh.log](final-fresh.log).

The independent stage-by-stage native replays also passed. The eight quotient tables and 53,095,441 low-rank graph candidates were regenerated from source. All rank-six and rank-seven gradient outputs, every residual physical-cover result, and the 1,288 recovered orientations matched byte for byte. [Low-stage receipt](../../catalogue_16_5/independent-low-native.json) · [High-stage receipt](../../catalogue_16_5/independent-high-native.json)

The final native command exited zero with native_inputs_regenerated=true and win=7/20. Its [terminal receipt](final-fresh.json) has SHA-256 0d10c69269ebb504478a345d5678ac63fa1248bccf2174a54dd56277e233b25c and its [full log](final-fresh.log) has SHA-256 d90c2c52a04e1618f4db6c76b04639da5ba81176d99f9d4a7f575f75cf7d37f8. The release manifest has SHA-256 c663d1c20007892ce1708ddb6dbb7b4c9a7bd8f82008657e36bfa01e54fb28dd.

A second, independent serial regeneration of the raw catalogue also exited zero, with 121 surviving classes. Its [receipt](native-independent-full.json) and [terminal log](native-independent-full.log) are preserved alongside the separate replay of the final wrapper’s added rank-nine check. All verification jobs are terminal.
