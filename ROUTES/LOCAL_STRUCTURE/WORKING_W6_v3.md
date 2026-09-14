# W6 exact auxiliary counterexample, awaiting final literal table

Status: self-audited. The first registered run and its separately implemented literal-token recheck completed successfully. This refutes the auxiliary bound, not S-0001. A second registered certificate request is pending and will add a complete shared-assignment table and exact global score.

The actual global partition is specified by ordered class endpoints at low-bit-first frequencies1,...,15:

`(05,42,12,15,10,15,45,04,01,02,53,43,13,23,05)`.

All six classes0,...,5 are nonempty, and each pair has distinct entries. Thus the partition is all separated. There is one independent fair bit per global class; no local copies are introduced.

For z=1,...,15 the exact local score vector is

`(5,79/16,161/32,161/32,161/32,5,161/32,79/16,5,79/16,161/32,5,5,161/32,5)`.

These are six scores161/32, six scores5, and three scores79/16. None equals81/16. Their sum is75, strictly above2397/32 by3/32. The total nonsharp deficit is

`6*0 +6*(1/32)+3*(3/32)=15/32 <9/16`,

again failing by3/32. This is an actual globally compatible mixed profile.

Each of the six above-five restrictions was compared as a complete actual14-token equivalence relation to the digest-pinned W5 complete catalogue. All six lie in orbit11, identified by the W5 summary as N3. Thus the exact counterexample uses a single one of the eight top-score orbits, six at-threshold restrictions, and three lower restrictions. The U family was allowed by the search and the complete comparison; its absence here is an observed witness feature, not an exclusion assumed by the method.

The complete cap branch independently corroborated the paper calculation: all32768 orientations are none-sharp, the maximum sum is1185/16, and3840 orientations attain it. The five class-capacity heuristic branches made exactly100000 proposals and1229548 total local-score calls including the cap branch. Only the six best retained profiles were literal-rechecked. The sole emitted strict auxiliary counterexample is the six-class partition displayed above (it arose in the capacity-eight branch; capacity is not actual class count).

No exhaustive six-class global classification or minimal-class claim follows. The certificate is a compact exact obstruction: six actual global classes and64 shared assignments. It does not show that no smaller counterexample exists. No route or candidate promotion is asserted.
