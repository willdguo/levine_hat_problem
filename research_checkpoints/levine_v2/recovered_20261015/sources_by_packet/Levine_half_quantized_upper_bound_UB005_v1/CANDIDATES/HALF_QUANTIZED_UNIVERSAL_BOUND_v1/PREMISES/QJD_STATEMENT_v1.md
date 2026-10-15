# Quantized joint range defect: theorem contract v1

Let d >= 4 be an integer, V = F_2^d with its standard dot product, V* = V minus {0}, q = 2^d - 1, and k = 2^(d-1) - 1. Let G be any finite loopless multigraph with vertex set B and exactly q distinguishable edge objects E. Parallel edges, isolated vertices, and disconnected components are allowed. Fix a bijection ell: E -> V* and an arbitrary fixed orientation (u_e,v_e) of each edge, with u_e != v_e.

Assign independent uniform bits epsilon_b in {0,1} to all vertices b in B. Interpret these bits as ordinary integers when defining, for a=ell(e),

    c_a(epsilon) = (epsilon_{u_e} - epsilon_{v_e})/2,
    chi_a(x) = (-1)^(a dot x),                         x in V,
    F_epsilon(x) = sum_{a in V*} c_a(epsilon) chi_a(x).

The vertex incidence row is

    f_b(x) = (1/2) [sum_{e: u_e=b} chi_{ell(e)}(x)
                         - sum_{e: v_e=b} chi_{ell(e)}(x)],

so that F_epsilon = sum_b epsilon_b f_b. An evaluation row means an index x in V. All sums count edge objects individually and empty sums are zero.

Let H range over all distinct codimension-one linear subspaces of V. Define

    F_{epsilon,H}(x) = sum_{a in H minus {0}} c_a(epsilon) chi_a(x),
    range(G) = max_{x in V} G(x) - min_{x in V} G(x),
    R(epsilon) = sum_H range(F_{epsilon,H}) - k range(F_epsilon),
    A(epsilon) = {ell(e): epsilon_{u_e} != epsilon_{v_e}},
    t-perp = {a in V: a dot t = 0},                    t in V*,
    tau(epsilon) = min_{t in V*} |A(epsilon) intersect t-perp|.

All ranges, including those of F_{epsilon,H}, are over the full set V. For every integer m >= 2 define

    alpha_m = min_{integers j with 2 <= j <= m}
                  (ceil(sqrt(j)) - 1)/(j - 1),

where sqrt is the nonnegative real square root and ceil is the least integer greater than or equal to its argument. Let 1_{tau>0} denote the indicator of the event tau>0.

Then for every bit assignment,

    R(epsilon) >= ceil(sqrt(tau(epsilon)))
        >= alpha_k tau(epsilon) + (1-alpha_k) 1_{tau(epsilon)>0}.

Moreover, for expectation with respect to the original independent fair vertex bits,

    E[R] >= alpha_k (3(2^d - 1)/112) + (1-alpha_k)(3/8).

The exact values alpha_7=1/3, alpha_15=3/14, and alpha_31=1/6 hold. In particular,

    d=4: E[R] >= 43/112,
    d=5: E[R] >= 741/1568,
    d=6: E[R] >= 19/32.
