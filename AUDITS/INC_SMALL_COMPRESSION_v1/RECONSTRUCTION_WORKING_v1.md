# Independent reconstruction working record, version 1

Status: **candidate**. This is an unfrozen working record.

Authorized mathematical inputs only: `STATEMENT.md` revision `S-0001`, `CANDIDATES/INC_SMALL_COMPRESSION_v1/CLAIM_CONTRACT_v1.md`, and `CANDIDATES/INC_SMALL_COMPRESSION_v1/PREAUDIT_BRIEF_v1.md`, with the hashes recorded in the final input manifest. No promoted dependencies. The candidate proof and all other campaign content have not been read.

The contract concerns the union of the cut subspaces annihilating the seven edges labelled by each linear hyperplane. On fixing a root vertex bit, there are \(2^{C-1}\) cuts; the required upper bounds on the number of cuts contained in some \(Q_z\) are respectively \(32\), \(75\), and \(155\).

For a hyperplane graph with component count \(c_z\), the corresponding cut subspace has cardinality \(2^{c_z-1}\). The union is therefore controlled by component ranks and by overlaps forced by shared singleton cuts. The supplied mechanism asks for a neighbor-transfer compression to a graph with a universal vertex.

A complete combinatorial route has emerged. Status: **candidate**.

For a connected graph with fifteen edges and \(C\) vertices, adjacent-vertex neighbor transfers preserve connectedness and never decrease the number of copies of \(K_4\); iterating at a fixed vertex makes it universal. Removing that universal vertex leaves \(16-C\) edges. Elementary small-edge bounds on triangles and copies of \(K_4\) then give upper bounds \(9,6,5\) on the number of copies of \(K_4\) for \(C=7,8,9\), respectively.

A seven-edge hyperplane graph has component rank at least four. At rank four, it either has one nontrivial component on five vertices or consists of \(K_4\), \(K_2\), and isolated vertices. Every hyperplane of the latter type determines a distinct copy of \(K_4\): its six edge labels span the unique three-dimensional hyperplane containing them.

Union counting after charging globally distinct singleton cuts gives the required bounds for \(C=7,8\). For \(C=9\), charge both singleton and two-vertex cuts globally; the remaining number of cuts per hyperplane is at most six, except that the \(K_4\cup K_2\) type contributes eight. This gives at most \(146\) good cuts out of \(256\), stronger than the required upper bound \(155\). All these assertions will be proved explicitly in the frozen reconstruction.
