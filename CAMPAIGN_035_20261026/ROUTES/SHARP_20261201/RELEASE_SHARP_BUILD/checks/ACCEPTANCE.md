# Final release acceptance

The distribution consists of `levine-proof.tex` and `levine-proof.pdf`. The LaTeX SHA-256 is `01b762761caceb72e045c0465777941265ac70c484a174d6eadd6d3dcb2a37bc` and the PDF SHA-256 is `eff29acb305b0b549b39ca1283571aa4da3be0203dd7b997303596257a518f91`. The embedded offline payload has SHA-256 `c8660fe6fa8792f62f65c238a59f87c1b56296613adbc8ecad1242788c41af55`. All 21 pages have passed visual inspection and an independent compilation produced identical PDF bytes.

The final stored-data and native-regeneration runs use the two log names `final-stored.log` and `final-fresh.log`. Each writes a JSON receipt on success. The fresh run executes the exact command printed in the distributed source, with `--jobs 4` and a receipt path, from a directory containing only an isolated copy of the LaTeX source. It regenerates the November Git inputs offline. It includes the additional comparison of every physical-cover output with the exact cut-space basis sent to orientation recovery.

The earlier `replay-full.log` records a deliberately interrupted run of a predecessor launcher. Raw integers and native generators were unchanged in the final revision. Only the final-named receipts are used to seal the released files.

The exact final source passed stored-data verification, including the 537 cut-space cover outputs and all 1,288 recovered orientations. The terminal receipt is [final-stored.json](final-stored.json), SHA-256 fb5517e1522135d5b8ea64ce87a263130861f9745e7a83c37ff888c36600c1e8. The independent full native run is recorded in [final-fresh.log](final-fresh.log).
