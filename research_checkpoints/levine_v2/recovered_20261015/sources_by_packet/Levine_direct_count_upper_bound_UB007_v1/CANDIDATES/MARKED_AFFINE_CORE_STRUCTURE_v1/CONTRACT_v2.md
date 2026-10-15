# Marked affine-core structure: theorem contract v2

Let G be a finite loopless multigraph with original vertex set V and exactly 31 distinct edge objects. At most two edge objects have any given unordered pair of distinct endpoints. All isolated or unused vertices remain in V. Edges may have arbitrary orientations, which are ignored for connectivity and endpoint multiplicity. Let lambda be a bijection from the edge objects of G to F_2^5 minus {0}.

Fix any nonzero vector a in F_2^5 and any two distinct marked vertices u,v in V. There is no adjacency assumption on u,v and no requirement that G have a doubled pair.

Let F be any family of distinct linear functionals h:F_2^5 -> F_2 with h(a)=1. For every h in F, form the full spanning kernel graph G_h on V by including exactly those edge objects e satisfying h(lambda(e))=0. Assume G_h has exactly one component containing an edge, that this component has exactly five vertices, and that all other vertices are isolated. Denote the vertex set of that component by W_h, and assume that W_h does not contain both u and v.

Then |F|<=6. Moreover, if |F|>=3, there exists Z contained in V with exactly six elements such that W_h is contained in Z for every h in F and u,v are not both in Z.
