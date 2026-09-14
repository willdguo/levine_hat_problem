# Final PDF quality assurance

Status: **PASS**

The exact seven-page release PDF is `output/pdf/proof_weak.pdf`, 390,699 bytes, SHA-256
`8b9872d2d1aedc029f1918b3f2150cfdad314fdc3c2b18531416adc927362e71`. It was built from
`latex/main.tex`, SHA-256
`334295e01e90473aca60b63b715c217cbaabe0f965429d922b10117b7083d414`, with the command in
`BUILD.md`.

All seven pages were rendered and inspected individually. There is no clipping, overlap, blank or
duplicate page, unresolved reference, missing citation, overfull box, draft marker, or occurrence
of the unused identifier `P-ZSC-UNION`. Layout-preserving text extraction contains both theorem
endpoints and their exact simplifications. The only typesetting diagnostic is one harmless
underfull box in a long monospaced package path.

The exact build transcript is distributed as
`verification/build/PDF_BUILD_LOG_v1.txt`; its SHA-256 is
`f4b7577d6b7cc34f384ab096d3f9ee4797310985e3c0e95b074fa766633f6cab`.
