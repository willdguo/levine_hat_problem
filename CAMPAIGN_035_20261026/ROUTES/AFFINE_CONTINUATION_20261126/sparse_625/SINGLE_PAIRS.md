# Linking the cubic count to the overlap at a sparse root

Use the full-group sum-free set \(E\) and the functions \(a_x,t_x\)
from ROOTED.md. For nonzero \(x\in G\), let \(V_x\) in
\(G/\langle x\rangle\) consist of classes with exactly one high
representative. Its density is \(2(w-a_x)\). Then
\[
 t_x=\tfrac14\Pr\{\bar b,\bar c,\bar b+\bar c\in V_x\}
       \le\tfrac14 H_3(2w-2a_x)\le(w-a_x)^2.
\]
Indeed if all three classes in an additive triple contain a high and
one of them contains two, summing its two possible high representatives
with a high representative of a second class yields both representatives
of the third, which sum-freeness forces low. The same argument covers
repeated classes, since a pair of equal high elements also cannot have
high sum. Consequently all three classes are singletons in any such
triple, and their three unique high representatives sum to \(x\) rather
than zero. Conditional on \(\bar b,\bar c\), exactly one of the four
choices of the lifts \(b,c\) realizes three highs at \(b,c,b+c+x\).
The compression bound and the probability of just the first two classes
being in \(V_x\) give the two inequalities. At \(x=0\) use
\(a_0=w,\ t_0=0\).

For the global low-root moments this gives
\[
 Z\le w^2\sum_j L_j-2wX+Y.
\]
The same row holds for any other nonnegative, one-point mark on the
lows, including the previously defined complementary mark. This
strengthening was derived after the initial certified interval
\([.9900,.9902]\). Its validity is independent of an LP run.
