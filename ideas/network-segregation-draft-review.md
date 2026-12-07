# Review of the team’s network segregation drafts

Sources supplied by the team: *Segregation index ideas* (July 2022, 2 pp.) and Andrew Yuan, *Dimension of Segregation in Networks Proposal* (11 pp.). The proposal assumes a connected graph of people with two group labels. The two drafts are working references.

| Topic | Draft proposals and interpretation |
| --- | --- |
| Edge mixing | The short draft uses (same-group edges − cross-group edges) / all edges. This measures aggregate mixing and its baseline depends on group representation among edge endpoints. |
| Dissimilarity | Proposal eq. (2) compares distributions over destination nodes reached by sampling incident ties from each group. This weights source people by degree. Eq. (3) compares distributions of same-group and cross-group edge endpoints over nodes. Either exposure category can be absent, making that formula undefined. Eq. (4) compares neighbor counts per source-group member using a common normalization. Its zero condition requires equal local neighbor proportions matching the population share, while eq. (2) uses the group share of edge endpoints. The short draft also lists an average of group-specific scores without defining them. |
| Entropy | The short draft equates the mean absolute deviation with the absolute mean deviation, which generally differ. It also equates quadratic diversity with Shannon entropy. Proposal eq. (10) uses the signed mean neighborhood entropy shortfall from the population entropy. |
| Exposure | Both drafts sample a focal-group person uniformly, then sample a neighbor uniformly. This estimates the experience of the average person. The multihop versions choose a distance shell by a preset weight, then a node uniformly within that shell. |
| Concentration | Proposal eq. (18) divides population-weighted within-group induced-subgraph density by overall graph density. Its symmetry under swapping the labels contrasts with geographic RCO’s directionality. It measures within-group tie density relative to overall tie density. The analogue of land area remains open. |
| Centralization | Proposal eq. (20) translates PCC into the focal-group share adjacent to a single center, with closeness centrality suggested for choosing it. The proposal questions the substantive meaning of the center. ACE and RCE are separate targets requiring an ordered distance-to-center comparison and a reference distribution. |
| Clustering | Proposal eq. (22) keeps the SP ratio and substitutes mean shortest-path distances. This reverses the direction of the similarity comparison. The original uses a decreasing function of distance. |

## Checks and open questions

- On a graph with five majority vertices forming a cycle and one minority vertex adjacent to all five, mean neighborhood Shannon entropy is (5/6)h(1/3), which exceeds overall node entropy h(1/6). Therefore the proposal’s signed entropy index can be negative. A joint distribution over people and contexts would let the global entropy use the same sampling weights as the local entropies.
- On a four-node path labeled A–A–B–B, each distinct within-group pair is at distance 1 and the average distance among all distinct pairs is 5/3. The raw-distance SP is 3/5. A decreasing proximity kernel preserves the original interpretation of larger values as greater relative within-group proximity for this example.
- A connected graph can have empty distance shells. In a three-node path, the middle node has no distance-two neighbors even though the graph diameter is two. The shell-weighted formula needs a rule for missing shells. Massey and Denton’s distance-decay exposure weights destinations individually, so larger shells carry more total weight at the same per-node decay.
- The edge rewiring interpretation of eq. (2) needs proof under the graph constraints. An undirected rewiring changes incidence counts at multiple nodes, and a perfectly proportional allocation can be infeasible with integer degrees.
- The proposal identifies Bojanowski and Corten (2014) as related work and suggests adapting the James–Taeuber criteria. Its assessment of prior work remains to be verified during the literature review.

The project retains all five Massey–Denton dimensions. The proposals provide candidates for subsequent evaluation.
