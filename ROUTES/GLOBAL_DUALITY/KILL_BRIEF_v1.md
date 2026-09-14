# `GLOBAL_DUALITY` kill brief v1

## Input and novelty record

Authorized inputs are `STATEMENT.md`, `FAILED.md` revision `F-0005`, and
`PROVED.md` revision `P-0008`.  The closest prior route is
`CUT_FOURIER`: it discarded endpoint orientation and sought the false envelope
bound \(\mathbb E R(D_e)\leq 51/8\).  This route differs materially by retaining
the complete signed, orientation-sensitive Walsh process and seeking a dual
certificate involving all fifteen hyperplane conditional maxima.  It will not
use the candidate `ALL_LOW` proof.

## Proposed source inequality to kill

For signs \(s_c\in\{-1,1\}\), put
\[
 Y_s(x)=\sum_c s_c\sum_{(a,b)\in c}
 \left(L_{(a,b)}(x)-\frac12\right),\qquad
 M(s)=\max_xY_s(x),
\]
and, for nonzero \(z\),
\[
 M_z(s)=\max_x\frac{Y_s(x)+Y_s(x+z)}2,
 \qquad \Delta(s)=\sum_{z\ne0}M_z(s)-7M(s).
\]
The first prospective strengthening is the universal inequality
\(\mathbb E_s\Delta(s)\geq3/8\).  Before pursuing it, exhaust the smallest
admissible class count \(C=2\), including every one of the \(2^{15}\)
orientations, and test both the inequality and the target hypotheses.

## Decisive outcomes

* A two-class none-sharp violation closes this proposed source inequality (not
  the whole orientation-sensitive route).
* Otherwise, record the exact minimum, its witnesses, and whether the local
  hypotheses strengthen it; the next search may then seek an analytic
  lower-bound certificate rather than assume strictness.
