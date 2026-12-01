# Truncating the light-error count at the endpoint 413/128

Let $M=13/4$, $\ell=413/128$, $d=M-\ell=3/128$, $e=3d/4$, and $\kappa=13d/32=39/4096$. Suppose that every extension of a fixed maximizing anchor with $B>\ell$ belongs to one of the 59 triangle classes of ceiling $M$ or $155/48$. Then $\mathbb E B\le\ell$. The complete sharp-level raw census puts the next possible raw class at $361/112<\ell$, apart from the original cycles and book whose anchor profiles are disjoint from the triangle profile.

Use the common triangle data, physical repair at mismatch $5/64$, and label selection of the entropy-repair argument. The two triangle error estimates with common ceiling $M$ hold here, since the secondary triangles obey $p\le(3/4)(155/48-B)<1/512<(13/32)(M-155/48)$. The old eleven use their projected certificates. Here $2e<1/8$ and $8(1/2-2e)>M$. Let $G=\{B>\ell\}$, let $\eta$ be the total wrong old restriction on the three mixed cylinders, and put $s=\min(e-\eta,\kappa-\eta/4)$. The case $G=\varnothing$ is immediate; otherwise $s>0$. For every member of $G$ there is a choice of three target signs with total light error $Q<s$. Select all labels of weight above $s$, and then the largest other labels until the remaining total light mass $r\le D-\eta$, where $D=5/64$. Each class originally has mass at least $1/4-\eta>D-\eta$, so at least one label in each is selected. Let $A$ be agreement of all selected signs within each class; if $N$ labels are selected, $\Pr(A)=8\,2^{-N}$.

If no light label was selected, $G\subseteq A$. Otherwise let $m\ge1$ be the number of selected lights and $u\in(0,s]$ the smallest such weight. The stopping rule gives $r>D-\eta-u$, and $mu+r\le3/4$. Fix the three target signs. Each selected light sign mismatches its target independently with probability $1/2$. The remaining lights have weights at most $u$. For an integer $K$ choose $\lambda=(\log K)/u$. Convexity of $\log_2[(1+\exp(-\lambda t))/2]$ and its value zero at $t=0$ bound the remaining lights' joint exponential moment by $[(1+1/K)/2]^{r/u}$.

We claim $\Pr(Q<s)\le2^{-m}$ for any fixed three target signs, where $Q$ includes all lights. If $u\le 2s/5$, use the full exponential bound with $K=64$:
$$
 u\log_2(2^m\Pr(Q<s))
 \le 6s+(mu+r)\log_2(65/64)-r .
$$
Since $65^{44}<2\cdot64^{44}$ and $s\le\kappa-\eta/4$, we have $6s+u+\eta+3/176\le(32/5)\kappa+3/176<D$. This proves the claim in this range.

If $2s/5<u\le s/2$, at most two of the $m$ selected light signs can mismatch on $Q<s$. If $s/2<u\le s$, at most one can mismatch. In the respective cases put
$$
 (j,b,K)=(2,1/2,64),\qquad (j,b,K)=(1,1,32).
$$
We have $u\le b\kappa$. Denote $P_1(t)=1+t$, $P_2(t)=1+t+t^2/2$. Conditioning on the set of selected mismatches, summing only the terms with at most $j$ mismatches, and using exponential Markov on the remaining lights gives
$$
 u\log_2(2^m\Pr(Q<s))
 \le s\log_2 K +u\log_2 P_j(m/K)-r(1-\log_2(1+1/K)).
$$
Indeed a fixed set of $k$ mismatches has selected mass at least $ku$ and probability $2^{-m}$, and $\binom{m}{k}\le m^k/k!$. The function $\log P_j(z)$ is concave for $z\ge0$ and vanishes at zero. For $j=2$ its second derivative has numerator $-z-z^2/2$; for $j=1$ concavity is immediate. Thus $u\log P_j(c/u)$ increases in $u$, and
$$
 u\log_2 P_j(m/K)\le b\kappa\log_2 P_j(3/(4Kb\kappa)).
$$
The last argument is $32/13$ in both cases. For $j=2$ use $P_2(32/13)=1097/169<2^{11/4}$ and $\log_2(65/64)<1/44$. For $j=1$ use $P_1(32/13)=45/13<2^{9/5}$ and $\log_2(33/32)<1/22$. Call these pairs of upper bounds $(q,a)=(11/4,1/44),(9/5,1/22)$. Since $\log_2 K\ge 4(1-a)$,
$$
 s\log_2 K+(1-a)\eta \le \kappa\log_2 K .
$$
The exact inequalities
$$
 (D-b\kappa)(1-a)>\kappa\log_2 K+b\kappa q
$$
hold in each case. Substituting $r>D-\eta-u$ proves the claim, including the boundaries $u=2s/5,s/2,s$. The integer power comparisons and fractions are checked by entropy_413.py.

The $N-m$ selected heavy signs must all match exactly on $G$; their signs are independent of all lights for each fixed triple of target signs. Taking the union over eight triples yields $\Pr(G)\le 8\,2^{-N}=\Pr(A)$. On $A$ the usual physical identification leaves mismatch at most $\eta+r\le D$, so the $5/64$ repair gives $\mathbb E[B\mid A]\le3+U/2\le3+13/64$. Away from $A$, use the cap $\ell+d$ on $G$ and $\ell$ elsewhere. Since $\ell-3-13/64=d$ exactly, averaging gives $\mathbb E B\le\ell$.

Combined with the global classification above $\ell$, the two sharp cycle and book arguments applied to visits or to product pairs above this same $\ell$ would give $V_2\le(1+\ell/8)/4=1437/4096$. This note supplies the triangle estimate.
