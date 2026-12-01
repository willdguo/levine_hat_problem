# Unrestricted boundary release at 539/1536

The two distribution files are levine-bound.tex and levine-bound.pdf. At the verified exterior cutoff 155/48, the repeated triangle, five-cycle and book each have mean exterior sum at most the cutoff. The entropy estimate for the triangle, five-bin orbit comparison and book product proof are written out in the source. The unrestricted probability upper is 539/1536, with remaining gap 7/7680 to 7/20. The complete reproducible proof supplement is embedded after the LaTeX document.

The published inputs are the three November 28 physical/Walsh checkpoints in Git object 5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4. The native census at 155/48 has two additional low records with exact signed prices 239/76 and 205/64. The checked auxiliary files, including these prices, are frozen in physical_helpers/. The build script adds run_entropy.py as the executable supplement.

To regenerate the two documents run python3 build.py. To regenerate the entire proof computation from the distributed TeX file use the command on the article's final page, in a Git checkout holding the indicated object. The final complete run is replay-fresh-539.log, and replay-output-539.log is the independent reprice of the same packet using existing native census transcripts. RELEASE.json gives the relevant file hashes.

The earlier product release with a weaker triangle estimate, 68993/196608, is retained under prior_68993/. RELEASE_BUILD in the parent directory contains the still earlier pooled 12074491/34406400 proof. The options --prior-triangle and --matching-fallback are for rebuilding alternative historical computations and replace the local build outputs until the default build runs again.
