# Root all-low quantization observation v1

Status: self-audited. Same-family input only when explicitly authorized. No computation. This observes that the full p>=3/8 auxiliary bound is stronger than needed in some actual target subcases.

Suppose all fifteen actual local scores are at most5. Then sum local scores<=75. The original incidence identity gives7A4<=75-E Delta. The W4 universally proved-on-paper E Delta>=3/32 therefore gives A4<=2397/224. If the actual global class countC<=6, its numerator2^C A4 is an integer, and this already implies A4<=171/16: at C6 the upper numerator is(2397/224)*64=4794/7=684+6/7, whose floor684is the target numerator; smaller powers of two give the same or stronger rounding. No unknown local-score classification is assumed; this is conditional on actual scores<=5.

Now take a connected simple class graph withC7, hence cut rankq6. Every seven-edge local simple graph has incidence rank at least4. Indeed a loopless simple graph with total component rankr has at mostbinom(r+1,2)edges, andr<=3allows at most6. Each affine-good event D subsetQ_z thus has probability at most1/16. All fifteen contain the zero cut, which has probability1/64. Subtracting its fourteen extra union-bound copies gives

    Pr(good)<=15/16-14/64=46/64,
    p>=18/64=9/32,
    E Delta>=9/64.

The full7-class numeratorN=128A4 is integral. Thus7N<=75*128-18=9582, whenceN<=1368 andA4<=171/16. This proves the all-low connected simpleC7subcase on paper even without p>=3/8. For general (possibly disconnected) q6graphs, Cmayexceed7, so the denominator argument must not silently substituteqforC.

Remaining q6/m14 idea, unproved: the sole parallel triangle supplies a codimension-two bad eventE of probability1/4. Any three-edge forest frequency-triangle eventF not contained inE would have intersection at most1/16, and give p>=5/16, enough for connectedC7quantization above. Existence of suchF is NOT established. The case with one possible rank-three localK4-plus-duplicate plane needs actual graph-frequency control. This is a proposed decisive test only, not an additional lemma.
