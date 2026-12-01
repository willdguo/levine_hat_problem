# The ten two-hub charts through rank five

Among the 117 exact low-rank classes above $16/5$, the physical incidence types comprise 102 repeated triangles, four charts on $K_5$, ten two-hub charts, and the remaining seven-hat chart with two universal hubs and one edge between two of their leaves. For each of the ten two-hub charts the following more precise normalization is possible. There is a central position $c$ and a complementary formal plane of dimension three $K$, so $V=K\oplus\langle c\rangle$. For each $t\in K\setminus\{0\}$, the oriented positions have the form
$$
 c:B\longrightarrow A,\qquad t:A\longrightarrow u_t,\qquad
 t+c:B\longrightarrow v_t .
$$
Here $A,B$ are fixed physical hubs, all $u_t,v_t$ are outside them, the single common Walsh shift and optional global reversal have been applied, and $u_t=v_t$ on at least six of the seven $t$.

| Raw value | Classes | Mismatched slots | Distinct matched leaves | Total distinct leaves |
|--:|--:|--:|--:|--:|
| $727/224$ | 1 | 0 | 7 | 7 |
| $361/112$ | 1 | 0 | 6 | 6 |
| $825/256$ | 1 | 1 | 6 | 8 |
| $617/192$ | 1 | 1 | 6 | 6 |
| $411/128$ | 2 | 1 | 6 | 7 |
| $411/128$ | 1 | 1 | 5 | 7 |
| $77/24$ | 3 | 1 | 5 | 6 |

For the finite verification, book_shapes.py tests every ordered pair of physical hubs and every normal giving $K$. It requires exactly one central edge at $c$, and an endpoint at the specified hub on every other position. It compares the orientation pattern on all fifteen edges against all 32 global and Walsh gauges, then compares every physical leaf pair and counts distinct labels. This is a description of the raw charts on the full low-rank census; a common six-label alignment across a set of physical extensions would require an additional argument.

The completed rank-six census contributes four additional charts of the same oriented book template. All have exactly two mismatched slots and five distinct matched physical leaves. The class of value 4933/1536 has nine distinct leaves in total; the class of value 6557/2048 and the two classes of value 2869/896 each have eight. Ranks seven and eight add no further charts. The total is therefore fourteen two-hub chart classes in the global list of 121. The verifier now includes these four cases.
