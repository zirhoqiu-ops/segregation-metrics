# Research log

## 2026-11-27

Initialized the local workspace for research on segregation metrics. Future entries should record decisions, rationale, evidence or outputs, and open questions as applicable.

Downloaded Massey, Douglas S., and Nancy A. Denton (1988), “The Dimensions of Residential Segregation,” *Social Forces* 67(2), 281–315. The [publisher record](https://doi.org/10.1093/sf/67.2.281) confirms the citation. The [Urban Policy copy](https://urbanpolicy.net/wp-content/uploads/2014/11/Massey-Denton_1988_DimensionsOfResiSegregation.pdf) is saved as `literature/Massey-Denton-1988.pdf`.

Established the project scope. Start with Massey and Denton’s measures, extend each to graphs while preserving the aspect of segregation it measures, and then broaden the literature review. The study will emphasize empirical findings from real social networks with individual-level race or ethnicity data. The paper review is deferred for now.

Read Massey and Denton (1988) and recorded all 20 empirical measure variants, their inputs, and the factor-analysis findings in `literature/massey-denton-1988-notes.md`. Checked the printed relative concentration and centralization formulas against simple examples. The relative concentration formula can fall below its stated minimum, and a zero centralization score can hide offsetting differences in distance distributions.

Reviewed the team’s two graph-extension drafts as references. Recorded their sampling interpretations and checked three issues using small graphs: the proposed entropy score can be negative, distance shells can be empty in connected graphs, and substituting raw distance for proximity reverses the spatial-proximity comparison. See `ideas/network-segregation-draft-review.md`.

Drafted all 20 graph extensions in `paper/graph-segregation-metrics.tex`. Used person-normalized context assignment for evenness and ordinary exposure, explicit location-space attributes for concentration, a group-blind reference core for centralization, and a decreasing shortest-path proximity for clustering. Used exact feasible concentration benchmarks and recalibrated the relative concentration ratio to attain both stated endpoints. Included the shared transport principle for the two additional distance-based dissimilarity variants discussed on p. 296. Build from the repository root with `tectonic paper/graph-segregation-metrics.tex`.

Checked the evenness bounds, interaction–isolation complement, and correlation-ratio variance identity on all 64 simple undirected graphs on four labeled vertices and all 14 nonconstant binary labelings. Also checked the two-tract RCO endpoints and the cancellation example for centralization. Compiled and visually reviewed the six-page PDF.

Made the proposed dissimilarity formula explicit in vertex neighborhoods and degrees in the report.

Revised the report to display a graph equation for every Table 1 measure, including all three Atkinson settings, with graph inputs defined explicitly.

Clarified the rationale for inverse closed-neighborhood size in dissimilarity: each person contributes one total unit of representation across overlapping neighborhoods. Local weighted balance can differ from headcount balance.

The user approved the graph dissimilarity definition: allocate one unit per person across their closed neighborhoods and take the total variation distance between the two group distributions. Approval applies to dissimilarity only.

Created the approved-metrics LaTeX document with dissimilarity as its first entry. Standardized group and size notation in both reports and rebuilt the PDFs with Tectonic.

Proved range, endpoints, label symmetry, recovery on tract cliques and contraction under context pooling. Checked a cross-group edge addition raising D from 0 to 1/3 on four vertices. Reproduce with Lean 4.19.0 by running lean theory/Dissimilarity.lean from the repository root (Std only). Rational masses are represented by clearing denominators. Rebuild the PDF with tectonic paper/approved-segregation-metrics.tex.

Revised notation across the 20-metric draft and the approved dissimilarity report. The draft now introduces fractions through an example with three different denominators and distinguishes neighborhood mass from resident counts.

User approved the person-first graph Gini following comparison with size-proportional sampling of raw neighborhood memberships. Added the residential and approved graph definitions to page 3 of the approved report. The normalization uses the person-level group share.

Proved D ≤ Gini ≤ 2D − D² for the two approved scores via the total variation distance between the ordered-pair distributions f⊗g and g⊗f. Page 4 of the approved PDF gives both sharpness families for rational D. Lean 4.19.0 checked the general finite-mass inequalities and two graph witnesses at D=1/2. To reproduce from the repository root, run `mkdir -p /tmp/seg-gini-check`, then `lean -o /tmp/seg-gini-check/Dissimilarity.olean theory/Dissimilarity.lean`, then `LEAN_PATH=/tmp/seg-gini-check lean theory/Gini.lean`. No additional libraries are required. The sharpness constructions allow disconnected graphs.

## 2026-12-04

Approved the person-first graph extension of Theil’s entropy index. Added the residential and graph definitions to the approved report. Atkinson is next for review.

Recorded approval for the symmetric Atkinson measure (b = 0.5), the setting recommended in the review. Added its definition to page 6. The two asymmetric settings remain separate candidates.

Approved Atkinson at b = 0.1 for directional comparisons with an explicitly named focal group. Added its residential and graph formulas and label-reversal example to page 7 of the approved report. Atkinson at b = 0.9 is next for review.

Approved directional Atkinson at b = 0.9 and recorded its exact monotone relationship to reverse-direction b = 0.1 on page 8 of the approved report. All six evenness entries are now approved. Interaction is next.

Approved the original graph interaction formula with person-first sampling for both draws. The local Y probability is its overlap-adjusted share conditional on selecting the same neighborhood. Added the definition to page 9. Isolation is next for review.

Approved graph isolation with the shared-neighborhood person-first rule and self-draws allowed. Added its residential and graph definitions, two-group complement identity, and worked path example to page 10 of the approved report. The correlation ratio is next.

Approved the graph correlation ratio using person-first isolation and the person-level population share. Added its equivalent variance formula and worked example on page 11 of the approved report. Duncan’s delta is next.

## 2026-12-05

Clarified the empirical scope to include graphs constructed from geographic maps as well as interpersonal networks. For Duncan’s delta, polygon areas and group counts on the same regions suffice; adjacency is incidental to its value. Point-based graphs require an explicit area assignment. Dataset selection and delta approval remain open.

Adopted a measurement principle for experiments: use the original residential definition directly when the question and data match its inputs. Use graph extensions when the relationships are part of what we aim to measure. One dataset can support both.

Approved Duncan’s delta in its original area-based form for geographic units with matching focal-group counts and land areas, including regions represented as graph vertices. Added the formula and two-region example on page 12 of the approved report. Absolute concentration is next.

Approved ACO on the geographic layer with exact-fill extrema. The final region supplies only the remaining number of focal-group residents needed. Added the definition and worked example on page 13. Relative concentration is next.

## 2026-12-06

Revised the RCO candidate in the full draft to use the published geographic formula and its original whole-tract benchmarks. The separate rescaling suggested earlier addressed the stated range. The draft now documents the range caveat directly. RCO remains pending review.

Approved geographic RCO as published in equation (12), with original whole-tract benchmarks and the range caveat. Recorded on page 14 of the approved report. All three concentration measures are approved. PCC is next.

Approved the original geographic PCC (eq. 13), using the designated central-city boundary. Added it to page 15 of the approved report. Absolute centralization is next for review.

Approved original geographic ACE (eq. 15) on page 16. Equal-distance tracts are pooled for the pairwise interpretation. Relative centralization is next for review.

Approved the original geographic RCE (eq. 14), completing centralization. Added the definition and two-tract example to page 17. Absolute clustering is next for review.

Approved both original geographic ACL and its person-graph extension on page 18. Geographic proximity answers the residential question, while shortest-path proximity measures clustering along ties. Spatial proximity is next.

Adopted paired geographic and graph measurement as the project framing. Compute both versions of each index on the same population where defined and observable. Report the geographic score alone when the graph version is undefined. Differences across layers are empirical outcomes to investigate.

Approved geographic and graph SP with the same population-weighted within-group numerator and population-wide reference. Added both definitions on page 19. Relative clustering is next.

Approved geographic and graph relative clustering (RCL) on page 20. Both compare mean proximity within X to mean proximity within Y using independent draws. Distance-decay interaction is next.

Accepted geographic and graph distance-decay interaction following review. Page 21 documents normalization at each origin and uniform sampling of X people. Distance-decay isolation remains for review.

Approved geographic and graph distance-decay isolation on page 22, including self-destinations and the two-group complement identity. This completes the review of all 20 Massey–Denton measures.

Updated the project handoff after the twentieth approval. README identifies the canonical report and current phase. STATUS consolidates layer choices, sampling conventions, proof scope, reproduction commands, and outstanding literature and empirical work. Earlier log entries preserve the sequence of proposals and decisions.

Refactored the approved report into a seven-page mathematical writeup after reviewing the preliminaries, definitions, and proofs in the four supplied papers by Qiu and coauthors. The report now introduces population and context notation once, states results as propositions, and uses the same assignment model for measures 1–9 and the same proximity model for measures 16–20. The approved formulas, benchmark choices, and layer conventions carry forward. Proposition 2.1 extends the tract-clique recovery argument to all nine context measures. The concentration section gives the exact-fill exchange argument and derives the signed pair interpretation of centralization. It also records the whole-tract RCO cutoff tie order when that order affects the benchmark.

Rebuilt with `tectonic -C paper/approved-segregation-metrics.tex` and rendered all seven pages with Poppler for visual review. Cross-checked context recovery by enumerating all ordered triples of occupied tracts with each group count in 0 through 3 and both groups present (3,321 cases), replacing each tract with one neighborhood per resident and dividing its masses by its population. Used exact rational arithmetic for dissimilarity, Gini, ordinary exposure, and the correlation ratio, and an absolute tolerance of 1e-13 for entropy and Atkinson near zero. Checked the exact-fill extrema against all feasible integer allocations for ordered triples of areas and tract populations in 1 through 3, with every focal-group size from one through total population minus one. Checked the centralization identity in exact arithmetic for every ordered pair of nonzero triples of level masses in 0 through 2 (676 cases). These are definition checks. Lean proof files were inspected and were not rerun during this revision.

Began the metric-by-metric proposition review with Theil's entropy index, following the existing dissimilarity and Gini results. Saved a proof of the sharp bound H ≤ D, the sharp balanced-group lower bound, context-level equality criteria, and rational tract and graph witnesses in [theory/theil-entropy.md](theory/theil-entropy.md). The divergence bounds have precedents in Melbourne (2020) and Sason (2015), cited in the note. The sharp lower bound for unequal group shares was left open in this draft. The proposition is ready for discussion before incorporation into the approved report.

Incorporated the reviewed Theil result as Proposition 2.4 on page 4 of the approved report, including both equality conditions, the tract and graph sharpness constructions, the equal-dissimilarity comparison, and references to Melbourne and Sason. Rebuilt with cached Tectonic resources and inspected all seven rendered pages. Symmetric Atkinson is next.

Added symmetric Atkinson as Proposition 2.5. On both layers, D² ≤ A₀.₅ ≤ Gini ≤ 2D − D². The result gives equality conditions for the Atkinson bounds and the Gini comparison, and establishes sharpness at every rational D using the existing tract and clique witnesses. The fixed-D bounds are the classical Bhattacharyya coefficient bounds expressed on the Atkinson scale (Sason 2015, Proposition 1). The Gini comparison follows termwise from the ordered-pair overlap formula. Rebuilt with cached Tectonic resources and inspected all eight pages. Directional Atkinson at b = 0.1 is next.

Added directional Atkinson at b = 0.1 as Proposition 2.6. Pooling contexts by the sign of the group-share gap preserves dissimilarity and increases overlap, reducing the lower envelope to a strictly concave two-context calculation with a unique interior optimizer. Rational tract counts and tract cliques approach that infimum at fixed rational D. The shared and pure tract construction attains the upper bound. Cited Gilardoni's minimum f-divergence result and corrigendum. Rebuilt with cached Tectonic resources and inspected all nine pages.

Completed the metric proposition pass in the approved report. Added the b = 0.9 sharp envelope and a focal-label reversal witness, interaction bounds and reciprocity, the exact isolation loss under pooling, and the squared-error interpretation of the correlation ratio. Added the maximum-gap interpretation of Duncan's delta, the ACO change under a resident exchange and invariance to affine area transformations, an RCO example above one, sharp PCC bounds for split tracts, and the shared comparator-rank representation for ACE and RCE. For proximity measures, documented a nonpositive graph ACL denominator, decomposed SP into within- and cross-group means, exhibited an RCL sign reversal, derived the extreme-scale limits of distance-decay interaction, and proved nonmonotonic distance-decay isolation on a four-vertex star. Verified the RCO example, the star reversal at t = 1/2, 7/10, and 9/10, and the interaction lower witness at p in {1/10, 1/2, 8/9} and D in {0, 1/2, 1} using Python Fraction arithmetic. Rebuilt with tectonic -C, with a warning-free final log, and inspected all twelve rendered pages. The new proofs were not formalized in Lean.

Organized the report around two central theorems. Theorem 2.1 treats group-independent reporting of contexts by conditional expectations of the original group composition. It proves contraction for the context segregation measures, increases in interaction, and exact equality conditions. Gini uses two independent context draws. A three-tract example with weights (1/4, 1/4, 1/2) and compositions (9/10, 7/10, 1/5) shows that pooling the first two tracts preserves dissimilarity while strictly changing all eight other context scores. Theorem 4.1 scales only cross-group proximity, and derives the direction for SP, RCL, and distance-decay exposure and an explicit graph ACL derivative and reporting domain. Graph examples show ACL can increase or decrease; the increasing example uses a four-vertex Y clique, a single attached X vertex, and two isolated X vertices with one-hop weight 9/10. Verified the pooling example's dissimilarity and Gini and the graph ACL coefficients at scaling factors 0, 1/2, and 1 with exact rational arithmetic. Rebuilt with cached Tectonic and inspected all fourteen pages. The perturbation is defined on proximity weights, and graph realizability after scaling is not assumed. These theorems were proved in the manuscript and have not been formalized in Lean.

Prepared a GitHub Actions workflow to sync only the approved LaTeX manuscript to the root of the collaborator Overleaf project. The workflow starts from the current Overleaf branch, records the last synced content hash, rejects conflicting manuscript edits, and pushes without forcing. Tested the update helper on temporary projects for initialization, repeat runs, source updates, collaborator edits, a deleted synced file, and a pre-existing manuscript. The live workflow requires Overleaf Git credentials stored in GitHub Actions secrets.

Strengthened the resolution scheme with Theorems 2.2 and 2.3. Exact independent-erasure identities give a sharp fixed-D envelope and explicit Gini ranking reversals at every partial retention rate. A group-independent reporting matrix factors through erasure at the rate determined by its common row component, giving a sharp upper bound even after randomized reporting. The erasure-channel framing has precedent in Polyanskiy and Wu (arXiv:1508.06025); no novelty claim is made. Added ReportingNoise.lean with weighted splitting, permutation, block pooling, exact identities, two parametric endpoint constructions, common-component bounds, and cross-multiplied ranking reversals. Built all three Lean modules from a fresh temporary directory with official Lean 4.19.0 and warnings treated as errors for the new module. Axiom reports for the main results contain only propext, Quot.sound, and in some results Classical.choice. The manuscript handles real probabilities and tract-clique realization beyond the certified finite-mass formulation. Rebuilt the PDF with cached Tectonic resources and inspected all sixteen pages.

Updated the Overleaf workflow destination to main.tex after the manuscript was renamed in Overleaf. The GitHub source path and the content-hash check are unchanged. Tested that a renamed file matching the last synced checksum updates and that an edited file is preserved.
