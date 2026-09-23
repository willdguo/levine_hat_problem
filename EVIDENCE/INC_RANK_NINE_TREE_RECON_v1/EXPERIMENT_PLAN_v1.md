# Exploration plan

Status: **candidate**.

Family: `INC_RANK_NINE_TREE` proof-blind reconstruction.

The source `compatible_nine_v1.py` enumerates the \(\binom{15}{9}=5005\) subsets of nine nonzero vectors in \(\mathbb F_2^4\) and counts their compatible subsets, where compatible means contained in some \(Q_z\). It additionally records a representative of each count and its complementary six-set hyperplane distribution. This is an exploratory calculation and cannot replace the required universally quantified graph proof.

Runtime analysis: at most \(5005\cdot15\cdot2^8\) submask visits, each constant-time integer arithmetic, and \(5005\cdot15\cdot9\) dot products. Memory per subset is at most \(512\) integers. The runner imposes a real \(60\)-second process timeout and writes complete stdout/stderr and exit status; no inline standard-input script is used.
