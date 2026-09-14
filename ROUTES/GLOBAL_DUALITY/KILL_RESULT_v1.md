# `GLOBAL_DUALITY` kill result v1

Status: **candidate** (the analytic statements below have been self-checked but
have not entered the campaign verification cadence).

## Verdict on the first source inequality

The smallest admissible class count does **not** kill
\(\mathbb E\Delta\geq3/8\).  The exhaustive exact program
`kill_two_class_v1.py` checks every one of the \(2^{15}\) orientations of a
two-class separated partition and obtains
\[
 \min \mathbb E_s\Delta(s)=1.
\]
This is a computationally verified finite statement, not an analytic theorem.
Every such restriction has at most two classes, whereas every member of the
literal sharp catalogue in `STATEMENT.md` has at least four classes; hence all
these two-class tests are none-sharp.  The output is frozen in
`kill_two_class_v1.out`.

The proposed inequality therefore remains viable, but the analytic dual
calculation below exposes the precise limitation of any certificate that uses
only a nonnegative linear combination of the fifteen hyperplane maxima.

## Proved Walsh-process identities

For every separated partition and every sign state, the definitions in
`KILL_BRIEF_v1.md` give
\[
 A_4(\pi)=\frac{15}{2}+\frac12\mathbb E_s M(s).
\]
Indeed write each selector as \(e_c=(1+s_c)/2\).  At every row exactly one
token from each complementary frequency pair evaluates to one, so the part
coming from the constant \(1/2\) is \(15/2\); the remaining part is
\(Y_s(x)/2\).  (Changing every sign if necessary only changes the harmless
choice of sign in the definition of the centered characters.)

Also, for every nonzero \(z\),
\[
 \frac{Y_s(x)+Y_s(x+z)}2
\]
is precisely the centered Walsh process of the restriction to \(H_z\): every
character outside \(H_z\) cancels and every character in \(H_z\) survives.
Since \(Y_s\) has mean zero, if \(x_0\) maximizes it then
\[
 \sum_{z\ne0}\frac{Y_s(x_0)+Y_s(x_0+z)}2
 =\frac{15Y_s(x_0)+\sum_{x\ne x_0}Y_s(x)}2
 =7M(s).
\]
Taking each maximum separately proves the pointwise inequality
\[
 7M(s)\leq\sum_{z\ne0}M_z(s),
 \qquad \Delta(s)\geq0.
\]

## Exact obstruction to a source-only nonnegative LP dual

**Lemma GD-001 (proved).** Suppose nonnegative constants \(\lambda_z\),
independent of the process, satisfy
\[
 M(Y)\leq\sum_{z\ne0}\lambda_zM_z(Y)
\]
for every mean-zero Walsh polynomial \(Y\) on \(\mathbb F_2^4\) with no
constant term.  Then
\[
 \sum_{z\ne0}\lambda_z\geq\frac{15}{7}.
\]
Equality is attained by \(\lambda_z=1/7\) for every \(z\ne0\).

**Proof.** Test the proposed inequality on the single character
\(Y(x)=(-1)^{a\cdot x}\), for each nonzero \(a\).  Here \(M(Y)=1\), while
\(M_z(Y)=1\) when \(a\cdot z=0\) and \(M_z(Y)=0\) otherwise.  Thus
\[
 \sum_{z:a\cdot z=0}\lambda_z\geq1
\]
for each of the fifteen nonzero \(a\).  Sum these constraints over \(a\).
For each fixed nonzero \(z\), exactly seven nonzero \(a\) satisfy
\(a\cdot z=0\), giving
\(7\sum_z\lambda_z\geq15\).  Conversely the pointwise identity above proves
feasibility of the uniform weights \(1/7\). \(\square\)

This obstruction is exact: no orientation-sensitive proof can improve the
known averaging coefficient merely by choosing better fixed nonnegative
weights on the local maxima.  It must use either the slack \(\Delta\), signed
or state-dependent multipliers with additional valid inequalities, or the
none-sharp restrictions jointly.

## Decisive next test

The next test is to minimize \(\mathbb E\Delta\) over literal separated
partitions with increasing class count, while recording exact equality states,
and attempt to prove the structural alternative
\[
 \mathbb E\Delta\geq\frac38
 \quad\text{or one local restriction has }A_3>5.
\]
Together with an independently available theorem covering every extension of
the complete promoted list of nonsharp local types above \(5\), that alternative
would settle the target; without such a covering premise, it is only the exact
next inequality to test and is not claimed here.  Any retry that merely changes
fixed nonnegative weights is ruled out by `GD-001`.
