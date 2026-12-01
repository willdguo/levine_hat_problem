# The unrestricted two-player Levine hat value

The two distribution files are levine-proof.tex and levine-proof.pdf. The manuscript proves V₂ = 7/20. It contains all new analytical arguments, including the measurable reduction, the physical and quotient rank bounds, the rank-eight degeneracy, the original-anchor exclusions, the three repeated-triangle price banks, signed K5 orbit proofs, six two-hub models, and the exceptional seven-hat comparison.

The LaTeX file embeds a verified offline replay supplement, including a minimal Git object pack. The default invocation regenerates the complete native catalogue, checks the stored rational witnesses, and reruns the physical classes and final joins. It needs Python 3.10+, NumPy, Git, and a GCC/Clang C++17 compiler supporting signed 128-bit products. No internet connection, database service, commercial solver or existing Git repository is required. A Git checkout containing the original object may optionally be supplied.

    python3 -c "import sys;exec(next(x[8:] for x in open(sys.argv[1]) if x.startswith('%RUNPY: ')))" levine-proof.tex --jobs 4 --receipt result.json

The optional --stored mode treats finite graph-enumeration outputs as inputs. It still checks 27,628 stored gradient-price records, the complete canonical and primal/dual tables, all local-family price calculations and the exact joins. The output explicitly reports whether the native data were regenerated. The default path is a complete regeneration, and the two different modes have separate logs. The manifest BUILD.json identifies the exact distributed typeset bytes, source fragments and helper bytes. The acceptance receipts live in checks/.

Run python3 build.py in this directory to rebuild the two distribution files. The manuscript's standalone LaTeX source also compiles with pdflatex; multiple passes resolve its contents, equations and references. The files in contributions/ are the original proof sections and module packages. They do not need to be distributed separately.
