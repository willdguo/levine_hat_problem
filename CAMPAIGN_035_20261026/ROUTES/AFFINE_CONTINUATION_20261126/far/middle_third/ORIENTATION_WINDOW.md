# Restricting the score to a narrow interval above the target

Fix \(-1<t\), any \(\varepsilon>0\), and a noncolliding pair of deterministic finite strategies with signed score \(S>t\). There is another deterministic finite pair with signed score \(t<S'<t+\varepsilon\), the same maximum physical coefficient in the specified direction, and the same raw pair scores and relative exterior high density after copying the original chart over unused input coordinates.

Write \(W=\mathbb E AB=(1+S)/4\) in the checkpoint's notation. Append fresh coordinates to \(X\), the stack observed by Bob. Parities of disjoint pairs of the new independent fair bits give independent fair bits invariant under negation of the whole stack. Hence any dyadic mass \(h\in[0,1]\) can be realized by an antipodally invariant event \(D\) independent of the original game. Alice ignores the extra coordinates in the sense that her output is still an original hat. Bob uses his former choice at \(X\) off \(D\), and his former choice at the antipode of the original \(X\) on \(D\). On each full antipodal pair its two physical choices are therefore the original distinct hats, in the original or reversed order according to \(D\).

The first signed half-difference \(A\) is unchanged, and Bob's half-difference becomes \((1-2\mathbf 1_D)B\). Thus
\[
 1+S'=4\mathbb E[A(1-2\mathbf1_D)B]=(1-2h)(1+S).
\]
If \(S<t+\varepsilon\), use \(h=0\). Otherwise choose a dyadic \(h\) strictly between \((S-t-\varepsilon)/(2(1+S))\) and \((S-t)/(2(1+S))\). The interval has positive length, its lower endpoint is nonnegative, and its upper endpoint is at most one since \(S>t>-1\). This gives the claimed strict score window, including the case \(S=t+\varepsilon\).

The unordered edge chosen at each extended input by Bob is unchanged. Alice's row edges still name only original hats, so their characters depend only on the original bits of \(X\). Every directional physical coefficient is consequently an original coefficient, and every original coefficient still occurs. Extend the chosen anchor by zeros on the extra dimensions. Raw pair scores are copied over the extra bits, and a containing exterior copies with the same relative density. Signed deficits may change; every subsequent comparison is applied to the modified strategy's own signed deficits. The lemma makes no statement about preserving the maximum in the other direction.

Consequently to exclude \(S>t\) on any specified coefficient and raw-density region, it suffices to exclude \(t<S<t+\varepsilon\) there. In the notation of CONDITIONAL.md the real loss budget then obeys
\[
 6-n-8(t+\varepsilon)
 <\mathbb E L+s_A+4Y
 <6-m-8t.
\]
Here \(t=201/320\). The choice of \(\varepsilon\) is a precision parameter for verifying a contradiction; no extra hypothesis on the original strategy is made.
