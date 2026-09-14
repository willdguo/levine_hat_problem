# R-ZEROSHARP-COMP v3 computation-plan amendment 1

Before the v3 census source is authored, correct one preregistered operation bound. The Direct
`b=0` loss table is not pointwise invariant under complementing all endpoint bits; rather, the
authenticated polarity identity is `rho_D(e)=rho_W(1-e)`. Therefore the primary class-state route
uses all `2^k` states, not a doubled `2^(k-1)` half-domain. The independently derived Walsh-dual
route uses `2^(14-k)` masks. The checker chooses the smaller route, so the exact per-relation bound
is

`min(2^k,2^(14-k)) <= 128`,

not 64. The complete outside-interface bound is therefore below 1.2 billion table/Fourier terms,
still within the already declared 1.5-billion primitive-operation estimate and unchanged
1,800-second internal, 1,860-second outer, and 2-GiB RSS limits. The checker will additionally
reconcile Direct and Walsh expectations through the even-block dual subspace and by explicit
full-state checks on the catalog, exception representatives, and deterministic rank grid.

No input, mathematical predicate, timeout, output basename, or passing condition is changed.
