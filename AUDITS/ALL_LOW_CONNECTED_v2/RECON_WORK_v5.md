# Independent reconstruction work v5 — ALL-LOW-CONNECTED-001 v2

Status: candidate, incomplete. The exact full-contract gap remains C=6,...,13. No judgment is made concerning a proof not read.

## Second exact local enumeration

After a separate operational advance authorization, the exact v2 source and runner completed once. Source SHA256: `02b30c419cdb1908be52e41541df068d07af2a7a7e30b266aa1a9db17b4adf79`. Runner SHA256: `f7d5e9bcca84e94f13ddd190e6f6cfd54002e2350e3858cd5c6668cf33724282`. Plan SHA256: `fd3cd28b6a44c585fcc1ff9cf531edcfb834905e63b89e10e3faef97c383f440`.

The run enumerated the same 65,766,991 separated rank-three partitions. Compilation took about 0.678 seconds and execution about 17.045 seconds. Both returned zero, with no timeout. Output SHA256: `4e29fd5af34adcc0b5423e5bdbe00ad507192258de5a0bf2ae3d1919d4ef08eb`. Run-record SHA256: `875d0045d80e39360bfbccc9525895cff3223e994b0c4a3e3d0326be241dd0ce`.

The only mathematical source changes from v1 were additional exact comparisons with the scaled integer 81920=5*16384, counts equal to and above this threshold, and a maximum restricted to scores at most 5. Enumeration coverage and exact scoring are unchanged; their justification is in v4. No global objects were enumerated.

This refined table has greatest all-low score equal to 5 in the cells (C,r)=(3,2),(4,3),(5,4),(6,4),(6,5),(7,6). Thus even connected local graphs with three through seven classes can attain the exact upper hypothesis 5. Class-count or graphic-rank bounds alone leave equality cells relevant to the unresolved global range. The data do not supply any universal positive local deficit in those cells.

For reference, the number of score-5 partitions in those respective cells is 672, 31584, 79296, 3360, 38976, and 5376. Every other populated cell has maximum below 5 after excluding scores above 5. The forest bound from v4 is unchanged.

## Precise remaining requirement

The full contract would follow from proving, for every remaining connected original graph with C=6,...,13 and every allowed endpoint orientation satisfying the original fifteen score hypotheses,

    sum_H (5-A(H)) + E[7m-sum_H m_H] >= 3/16.

All variables here are under the original shared fair-class-bit law; the exact equivalence to the desired A4 bound is proved in v1 and v3. The work so far has neither established this inequality in the remaining range nor furnished an admissible counterexample. The zero-slack characterization from v3 does not yet give a sufficient probability lower bound. A further compatibility argument or a complete finite verification over the remaining global objects is still required.

No claim of complete reconstruction, PASS, promotion, or cross-family audit is justified by these partial results. Independent work continues from the pinned inputs and own artifacts only.
