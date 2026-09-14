# MANY_CLASSES W2 early argument v1

Status: self-audited preliminary lemma; frozen on creation. No mathematical execution occurred. This file records the first decisive test, not a universal C>=10 conclusion.

Take the W1 obstruction frequencies P=e3+D and Q=e4+D, D=span(e1,e2). Allow arbitrary endpoint orientations: a sign function q_P:P->{-1,1} chooses one endpoint at each P frequency for one class, and its opposite endpoints form the second; likewise independently for Q. The other fourteen tokens are singletons. Complementary separation and the W1 local class counts are unchanged.

For independent class signs, reconstructing the score expansion gives A4=15/2+(1/4)E max_x Z_x, where Z_x is the signed token-character sum. At a fixed row, the singleton contribution has the distribution T=B1+...+B14 for independent fair signs. The P pair contributes 2 eta_P F_P(t), and Q contributes 2 eta_Q F_Q(t), where eta variables independently have probabilities (1/4,1/2,1/4) at (-1,0,1), t is the restriction of the row character to D, and F is the four-point Walsh transform of q. Translation characters can be absorbed into eta.

A four-sign Walsh transform has precisely one of two absolute-value profiles: a single 4 and three zeroes, or four 2s. Indeed even parity gives one of the eight signed characters, and odd parity gives transform entries all of magnitude two. Thus the average threshold-eight stop loss has just four cases: two spikes at the same t; spikes at different t; one spike and one flat profile; or two flat profiles. This exhausts all 2^8 legal orientation functions.

Write g(k)=E(T-k)_+. Direct binomial expansion gives, with common denominator 16384,

g(0)=24024/16384, g(4)=4126/16384, g(8)=244/16384, g(12)=2/16384, and g(k)=0 for k>=14. Symmetry gives g(-k)=g(k)+k.

The threshold-eight stop losses for added lazy variables are

- T: 244/16384.
- T+4eta: 4616/65536.
- T+8eta: 6128/16384.
- T+4eta+4eta': 42000/262144.
- T+8eta+4eta': 131070/262144.
- T+8eta+8eta': 228876/262144.

Consequently the four row-averaged cases, expressed over denominator 1048576, are respectively

240588, 203904, 186462, and 168000.

The worst value is 240588/1048576=60147/262144. The pointwise inequality max_x Z_x<=8+sum_x(Z_x-8)_+ uses all sixteen rows and their actual shared signs, with no independence claim. It yields

E max_x Z_x <= 8+60147/16384,

A4 <= 682739/65536 = 171/16 - 17677/65536.

This is a complete candidate/self-audited lemma for the obstruction family with every orientation. It is not yet a theorem for arbitrary eighteen-class partitions or the missing ten-through-eighteen range. The new mechanism keeps the exact orientation-dependent row distribution instead of taking absolute values of all dual Fourier coefficients. Next work tests whether class/difference-space structure extends this exact distribution bound uniformly.
