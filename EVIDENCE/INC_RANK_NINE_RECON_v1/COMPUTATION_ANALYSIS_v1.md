# Original reconstruction computation, version `v1`

Status: **candidate**.

Source: `spanning_set_counts_v1.py`. Runtime: system `python3`; no external packages. Expected work: at most \(15\cdot 2^{15}\) integer zeta-transform updates plus enumeration of the fifteen affine-halfspace subset families and \(2^{15}\) masks. Tool timeout: thirty seconds; the script performs no network or filesystem reads. Output: `spanning_set_counts_v1.log`.

Purpose: determine whether the independent cut bits on an arbitrary nine-edge spanning tree already imply the contract. This finite calculation is exploratory and does not establish the universal graph theorem. It counts, for each frequency subset \(S\), the subsets of \(S\) that lie in some \(Q_z\), by exact integer subset enumeration and a zeta transform.
