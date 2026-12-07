# Massey and Denton (1988) reading notes

Douglas S. Massey and Nancy A. Denton, “The Dimensions of Residential Segregation,” *Social Forces* 67(2), 281–315. [Publisher record](https://doi.org/10.1093/sf/67.2.281).

## Measure inventory

| Dimension | Table 1 measures | Required inputs |
| --- | --- | --- |
| Evenness | Dissimilarity, Gini, entropy, Atkinson at 0.1, 0.5, and 0.9 | Group counts in mutually exclusive units |
| Exposure | Interaction, isolation, correlation ratio | Group counts and unit population totals |
| Concentration | Duncan’s delta, absolute concentration, relative concentration | Counts and land areas, with tract population totals for the extreme allocations |
| Centralization | Proportion in central city, absolute centralization, relative centralization | Central-city membership for PCC. An ordering by distance to the central business district plus land area for ACE or comparison group counts for RCE |
| Clustering | Absolute clustering, spatial proximity, relative clustering, distance-decay interaction and isolation | Counts and pairwise proximity, using centroid distances and a land-area-based within-tract distance |

Sections 1–5 (pp. 283–297) define the measures in equations (1)–(22). Distance-based dissimilarity alternatives discussed on p. 296 were omitted from the empirical comparison because of the computational cost of their max–min programs.

## Empirical evidence

The authors used 1980 tract data for 60 U.S. metropolitan areas. Each of three focal groups (Black, Hispanic, and Asian) was compared separately with non-Hispanic Whites. Each comparison excluded the other groups and gave one of 180 group–metro observations per index. The main factor analysis used minority-share-weighted correlations, principal axis factoring, and five extracted factors rotated by varimax and promax (Tables 3–5). Two-group interaction and isolation are exact complements, both with and without distance decay. The authors report that removing the redundant isolation variables barely changed the factor results (note 2).

The authors recommend D, P*, RCO, ACE, and SP (pp. 307–312). Evenness measures correlated strongly. V straddled evenness and exposure, DEL loaded strongly on centralization, and ACL and SP also loaded on exposure. Distance-decay exposure largely tracked its tract-only counterpart. The five-variable PCA used all five components and the rotations describe the dependence among the selected scores. Subgroup checks found that exposure and clustering tended to merge for Asian comparisons and that evenness and exposure merged in the North Central region (note 3). The authors report replication on 1970 data for the same groups and metropolitan areas (note 4).

## Checks before generalization

- Preserve the distinction between matching group shares across units, the average person’s potential contacts, the amount of space occupied, position relative to a center, and mutual proximity. The original inputs include irregular tracts and several kinds of spatial information.
- The RCO range stated on p. 291 fails for the printed equation (12). Two equally populated tracts with areas 1 and 3, one occupied entirely by each group, give RCO = (3/1 − 1)/(1/3 − 1) = −3 when X occupies the larger tract.
- Equations (14) and (15) are signed rank comparisons. A zero score can result from cancellation. If X is split equally between the nearest and farthest units and Y occupies the middle unit, RCE is zero despite different distance distributions. The same logic applies to ACE with equal land area in all three units.
- A graph extension will need to specify the role of units or local contexts, available space or capacity, a reference center, and pairwise proximity for the measures that use them. Which of these can be justified from observed ties remains open.
