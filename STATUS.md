# Project status

## Approved metrics

All 20 Massey–Denton measures are approved. The first nine person-graph definitions use closed neighborhoods and split each person’s total contribution equally across the neighborhoods containing them.

- **Dissimilarity** compares the two groups’ distributions across neighborhoods by total variation. Its properties and four-vertex counterexample are documented in the approved report. The finite-mass proofs passed Lean 4.19.0 in [Dissimilarity.lean](theory/Dissimilarity.lean).
- **Gini** samples a person uniformly and then one of their closed neighborhoods uniformly. It averages the absolute gap in adjusted X fractions across two independent draws and divides by 2P(1−P), where P is the population fraction in X. Its sharp bounds in terms of dissimilarity and two graph examples were verified in [Gini.lean](theory/Gini.lean).

- **Theil’s entropy index** measures the fraction of group-label uncertainty explained by the sampled neighborhood under the same person-first rule.

- **Symmetric Atkinson (b = 0.5)** measures overlap between the two group distributions over closed neighborhoods.

- **Directional Atkinson (b = 0.1)** emphasizes underrepresentation of an explicitly identified focal group.

- **Directional Atkinson (b = 0.9)** emphasizes overrepresentation of the named focal group. It gives the same rankings as b = 0.1 with the groups reversed.

- **Interaction** measures exposure from X to Y through a shared neighborhood using person-first sampling for both draws.

- **Isolation** measures own-group exposure under the same person-first draws. With two groups it equals one minus interaction.

- **Correlation ratio (eta squared)** normalizes graph isolation above the population share and equals the normalized variance of neighborhood composition.

- **Duncan’s delta** compares each region’s share of the focal population with its share of land area. Use the original definition directly on region data or on graph vertices representing those same regions.

- **Absolute concentration (ACO)** normalizes mean home-region area using exact-fill population benchmarks on the geographic layer.

- **Relative concentration (RCO)** uses published equation (12) on the geographic layer with whole-tract benchmarks. Values can fall below −1.

- **Proportion in the central city (PCC)** uses the original geographic boundary and the metropolitan focal-group population as the denominator.

- **Absolute centralization (ACE)** compares focal residents with land by distance to the central business district, using original equation (15).

- **Relative centralization (RCE)** compares X and Y residents by distance to the central business district using original equation (14).

- **Absolute clustering (ACL)** retains original geographic equation (16) and a person-graph extension based on shortest-path proximity.

- **Spatial proximity (SP)** compares mean proximity under same-group and population-wide sampling on both layers.

- **Relative clustering (RCL)** compares the two groups’ mean within-group proximities on both layers, with Y as the reference.

- **Distance-decay interaction** gives the probability of selecting Y from a uniformly drawn X origin using proximity-weighted destinations on each layer.

- **Distance-decay isolation** measures proximity-weighted own-group exposure on both layers. With two exhaustive groups it complements distance-decay interaction.

The [approved report](paper/approved-segregation-metrics.pdf) presents shared notation in Section 1, measures 1–9 and their properties in Section 2, measures 10–15 in Section 3, and measures 16–20 in Section 4. Proposition 2.1 proves tract-clique recovery for all nine context measures. The [full draft](paper/graph-segregation-metrics.pdf) records earlier candidates. Use the [approved source](paper/approved-segregation-metrics.tex) for implementation.

## Conventions to carry forward

- Entries 1–9 pair the residential definitions with person-graph measures. On the person graph, each person contributes a total of one, split across their closed neighborhoods. A person of degree d contributes 1/(1+d) to each. Use X and Y for group sets and n_X and n_Y for counts. Global proportions use people as the denominator.
- Entries 10–15 have geographic approvals. A region graph can supply the required attributes directly. Social ties alone supply neither land area nor a designated geographic center. ACO uses exact-fill extrema, whereas RCO retains the published whole-tract benchmarks. PCC uses an administrative boundary. ACE and RCE rank tracts by distance to the central business district and pool equal distances.
- Entries 16–20 have both geographic and person-graph approvals. Graph proximity is exp(−distance/ℓ) on undirected shortest paths, one for self-pairs and zero across disconnected components. Record ℓ in hops. SP and RCL use independent pair draws. Distance-decay interaction and isolation normalize destination weights separately for each origin. Ordinary interaction and isolation use the shared-neighborhood construction instead.

## Reproduction and verification scope

Build the approved PDF from the repository root with `tectonic paper/approved-segregation-metrics.tex` (add `-C` for a cached offline build). The current report has 20 numbered measures on sixteen pages.

Lean 4.19.0 checks the finite-mass dissimilarity and Gini results and the rational reporting results in Section 2.3. The latter include exact erasure identities, sharp bounds, arbitrary rational postprocessing, and a parametric ranking reversal. To reproduce from the repository root:

```sh
check_dir=$(mktemp -d)
lean -o "$check_dir/Dissimilarity.olean" theory/Dissimilarity.lean
LEAN_PATH="$check_dir" lean -o "$check_dir/Gini.olean" theory/Gini.lean
LEAN_PATH="$check_dir" lean -DwarningAsError=true theory/ReportingNoise.lean
```

## Main theorems and metric propositions

Theorem 2.1 gives the response and exact equality criteria for measures 1–9 under group-independent reporting of contexts. Theorem 4.1 gives the response of measures 16–20 to scaling cross-group proximity, including the graph ACL sign and reporting-domain criterion. Theorems 2.2 and 2.3 give the sharp quantitative reporting bounds, ranking reversals, and the common-component factorization. Additional properties are in Sections 2.2, 3, and 4.2. All 20 measures are covered by proved results in the approved report. ACE and RCE share the ordered-rank proposition. The Lean scope is the finite-mass development described above. The general real-valued extension and tract-clique realization for the new reporting results are proved in the manuscript.

## Overleaf sync

The GitHub Actions workflow syncs `paper/approved-segregation-metrics.tex` to `main.tex` at the Overleaf project root. It requires repository secrets `OVERLEAF_PROJECT_ID` and `OVERLEAF_GIT_TOKEN`. The local file-update and conflict checks passed. The first authenticated workflow run successfully added the approved source to Overleaf.

## Next steps

Resume with the broader literature inventory. For each additional widely used measure, record its source, what it measures, its inputs, and whether a graph version already exists before proposing an extension. The project has no selected empirical dataset, metric implementation in `src/`, regression suite, or saved empirical results yet. The small-graph checks recorded in the log concern definitions.

- For each metric, report paired geographic and graph scores for the same population when defined and supported by the data. Explain geographic-only cases and distinguish an undefined graph measure from missing inputs.
- Evaluate candidate datasets by vertex meaning, edge meaning, demographic resolution, and spatial coverage. Region polygons with group counts directly support Duncan’s delta. Coordinates alone require a territory assignment if area per vertex is needed.
- Assess sensitivity to neighborhood assignment, proximity scale, self-pair conventions, and reference inputs. Concentration and absolute centralization require a space reference.
- Extend the literature review to additional widely used measures and identify real-world networks with race or ethnicity data for the empirical study. Dataset selection and empirical study design remain open.

## Background

The [original paper](literature/Massey-Denton-1988.pdf), [measure inventory](literature/massey-denton-1988-notes.md), and [review of the team’s graph proposals](ideas/network-segregation-draft-review.md) document the starting point.
