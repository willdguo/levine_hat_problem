# Frozen theorem contract v1

Let G be any finite loopless undirected graph with exactly seven distinguishable edge occurrences, allowing parallel edges, disconnected components, and isolated vertices. Bijectionally label its edges by L=F_2^3 \ {0}. Give every vertex an independent fair bit. Let A be the set of labels whose edge endpoints have different bits. Let O be the event that A contains an odd-cardinality subset with vector sum zero. For the usual dot product over F_2, define

tau(A)=min_(t in F_2^3 \ {0}) |{a in A : t dot a=0}|.

The claimed conclusions are

P(O) >= 3/16 and E[tau(A)] >= 3/16.

Both constants are sharp simultaneously: there exists a graph and a label bijection within this same model for which P(O)=E[tau(A)]=3/16.

These conclusions concern exactly the joint law induced by the independent vertex bits, with no independence assumption on different edges. No classification of all equality cases, minimum number of vertices, or infinite-game conclusion is asserted.
