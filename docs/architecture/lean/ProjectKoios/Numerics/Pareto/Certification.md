# Closing a cover under one fixed cap

The feasible set is fixed by the operator budget. A proof of a [regional lower bound](../Search/LipschitzRegionBounds.md) plus an upper bound on incumbent loss justifies a prune when the upper value is at most the lower value plus tolerance. This is only one way to construct a valid step; the global theorem is not restricted to Lipschitz losses.

```mermaid
flowchart TD
    L[Regional lower and incumbent upper enclosures] --> P[Valid prune]
    A[Initially feasible incumbent and full cover] --> I[Final cover-or-gap invariant]
    P --> T[Finite path with justified steps]
    T --> I
    I --> G[Feasible incumbent within tolerance of every feasible point]
    E[Empty final frontier supplied] --> G
```

The [cover invariant](../Search/CoverRefinement.md) and an independently supplied empty frontier imply the final comparison. No termination proof, solver output, attained optimum or runtime checker follows. See the [manifest](../../../../../theorem-manifest/ProjectKoios/Numerics/Pareto/Certification.md) and [proof dossier](../../../../../../proofs/Numerics/NUMERICS-PARETO-COVER-THM-001-fixed-cap-gap.tex).
