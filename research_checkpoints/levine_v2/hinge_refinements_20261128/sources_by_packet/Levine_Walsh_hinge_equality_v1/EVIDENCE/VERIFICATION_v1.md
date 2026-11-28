# WALSH_HINGE_EQUALITY v1 verification record

**Review status — self-audited.** The producing team checked the two possible numbers of paid positions and reran the standalone verifier in an isolated Python interpreter. It enumerates all 29,212 subspaces on seven positions. The inclusive distance cutoff leaves 288 subspaces, organized into 12 orbits, with 13 attaining graph covers. Its remaining tests include 91,368 joint edge choices for the five-head case and 154,035 exact grid points for each of the four designated output classes in the final case. [Verifier](../experiments/verify.py) · [Recorded replay](replay.log)

The proof explains why the finite comparisons cover arbitrary measurable rules and how the infinite continuation attains each claimed formula. The run used Python 3.11.7 and NumPy 1.26.2. Independent review and promotion remain pending. [Proof manuscript](../latex/main.tex)
