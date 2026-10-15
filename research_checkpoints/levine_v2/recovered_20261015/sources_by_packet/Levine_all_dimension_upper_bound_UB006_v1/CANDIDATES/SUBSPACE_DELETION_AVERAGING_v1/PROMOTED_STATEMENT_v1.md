# Arbitrary-law subspace theorem

Let d and r be integers satisfying d >= r >= 2. Let V = F_2^d, let V* = V \ {0}, and let t · a = sum_i t_i a_i denote the standard pairing over F_2. For nonzero t in V, define t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be an arbitrary probability space, and let A assign a subset of V* to every omega in Omega. Assume that for each a in V* the event {omega : a in A(omega)} belongs to F. Let p in [0,1]. Suppose that for every r-dimensional linear subspace U of V,

    P(there exists B subset of A intersect U
      with |B| odd and sum_{b in B} b = 0 in V) >= p.

Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

The conclusion is

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

The theorem concerns all such d, r, p, probability spaces, and random subsets A. No independence, uniform distribution, finite probability-space assumption, graph structure, coefficient-sign assumption, or common choice of the subset B across different subspaces is imposed. The conclusion is only this auxiliary inequality; it asserts no game value or consequence for a game.
