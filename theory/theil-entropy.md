# Theil's entropy index and dissimilarity

**Proposition.** On either layer, \(H\le D\). Equality holds exactly when every positive-mass context has \(X\) share in \(\{0,p,1\}\). If \(p=1/2\), then
\[
 1-h((1+D)/2)\le H\le D.
\]
Equality in the lower bound holds exactly when \(|2q_i-1|\) is constant over positive-mass contexts. For each rational \(d\in[0,1]\), the upper bound is attained at \(D=d\) on both layers for every rational \(p\in(0,1)\). The lower bound is attained at \(D=d\) on both layers for \(p=1/2\).

**Proof.** For each positive-mass context set
\[
 r_i=\min\{q_i/p,(1-q_i)/(1-p)\}.
\]
If \(q_i\le p\), then \(q_i=r_i p+(1-r_i)0\). If \(q_i\ge p\), then \(q_i=r_i p+(1-r_i)1\). Strict concavity of binary entropy gives \(h(q_i)\ge r_i h(p)\) in both cases, with equality precisely at \(q_i\in\{0,p,1\}\). Since \(w_i r_i=\min(f_i,g_i)\), summation gives
\[
 1-H\ge\sum_i\min(f_i,g_i)=1-D.
\]

Now suppose \(p=1/2\). The identities \(w_i q_i=pf_i\) and \(w_i(1-q_i)=(1-p)g_i\) give \(D=\sum_i w_i|2q_i-1|\). By symmetry of binary entropy and Jensen's inequality,
\[
 1-H=\sum_i w_i h((1+|2q_i-1|)/2)
       \le h((1+D)/2).
\]
Strict concavity gives the stated equality criterion.

For upper-bound attainment, put a fraction \(1-d\) of each group in one tract and put the remaining members of each group in separate pure tracts. The mixed tract has composition \(p\), and the overlap of the group distributions is \(1-d\). For lower-bound attainment, take two equal-size tracts with \(X\) shares \((1+d)/2\) and \((1-d)/2\). Every positive-mass context has \(|2q_i-1|=d\). Omit empty tracts at the endpoints. Rational inputs allow integer counts. Disjoint tract cliques preserve \(H\) and \(D\) by Proposition 2.1 of the approved report.

**Interpretation.** At \(D=1/2\) with equal groups, two equally populated tracts with compositions \(3:1\) and \(1:3\) give \(H=1-h(3/4)\approx0.189\). A tract with the overall composition and half of the population, with the other half in two pure tracts, gives \(H=0.5\). Thus the same aggregate distributional gap can produce different reductions in group-label uncertainty.

**Literature.** The numerator \(h(p)H\) is the weighted Jensen–Shannon divergence between \(f\) and \(g\). The total-variation upper bound is covered by Melbourne (2020), Theorem 6, specialized to two components. The balanced lower bound is the Jensen–Shannon bound of Sason (2015), Proposition 3. The formulation here gives context-composition equality conditions and finite tract and graph realizations. The sharp lower bound for unequal group shares is outside the scope of this note.

- James Melbourne. [Strongly Convex Divergences](https://doi.org/10.3390/e22111327). *Entropy* 22(11), 1327 (2020).
- Igal Sason. [Tight Bounds for Symmetric Divergence Measures and a Refined Bound for Lossless Source Coding](https://arxiv.org/abs/1403.7164). *IEEE Transactions on Information Theory* 61(2), 701–707 (2015).
