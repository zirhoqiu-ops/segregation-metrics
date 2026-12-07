# Segregation metrics

This project extends residential segregation metrics to graphs constructed from real-world data, including interpersonal networks and geographic graphs derived from maps. Each graph definition should preserve the aspect of segregation measured by the original and come with a theoretical justification and an intuitive interpretation.

Study segregation on two linked layers of the same population. The geographic layer records where people live. The graph layer records the relationships represented by edges. For each index, compute the geographic and graph versions side by side when both are defined and the inputs are available. If the graph version is undefined, report the geographic score alone and explain why. Use matched populations, group labels, and observation periods to study where the two layers agree or diverge.

The work starts with the metrics in Massey and Denton (1988), followed by a comprehensive review and extension of other widely used segregation measures. The main contribution is empirical. We will apply the metrics to real-world data with demographic information at the unit observed, such as individual race or ethnicity on person graphs and group counts on region graphs to measure segregation and identify unexpected patterns, including changes over time where the data permit. PNAS and Nature are candidate venues for the resulting paper.

## Handoff as of 2026-12-06

All 20 Massey–Denton entries have completed definition review. Use the [approved LaTeX source](paper/approved-segregation-metrics.tex) for formulas and the [approved PDF](paper/approved-segregation-metrics.pdf) for interpretation. The earlier [candidate draft](paper/graph-segregation-metrics.tex) and the team’s proposals document alternatives. Where they differ, the approved report governs.

The next planned research phase is the broader literature review. Dataset selection, implementation, and empirical analysis are open. Read [STATUS.md](STATUS.md) for the layer decisions, proof scope, and restart instructions, then consult the latest dated entry in [RESEARCH_LOG.md](RESEARCH_LOG.md).

| Directory | Purpose |
| --- | --- |
| literature | Citation details and reading notes |
| theory | Definitions, notation, assumptions, and derivations |
| ideas | Open questions and exploratory notes |
| src | Reusable analysis code |
| tests | Checks for implementations and calculations |
| experiments | Run configurations and reproduction instructions |
| results | Outputs and notes linking them to the runs that produced them |
| paper | Manuscript drafts and supporting materials |

Start with [project status](STATUS.md) for approvals and next steps, the [approved metrics PDF](paper/approved-segregation-metrics.pdf) for accepted definitions, and the [research log](RESEARCH_LOG.md) for dated decisions and their rationale.
