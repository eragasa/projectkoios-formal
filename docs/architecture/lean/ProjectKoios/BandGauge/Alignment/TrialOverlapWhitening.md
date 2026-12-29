# Trial overlaps: a coordinate change versus a larger space

Whitening a full-column-rank trial matrix changes the coordinates of the cross overlap but not its kernel. Enlarging the trial space can instead expose a missed direction: at a fixed reference the gain in overlap Gram is exactly the Gram of the action of the added projector. The gain can be zero even for a proper enlargement.

```mermaid
flowchart TD
    G[Positive definite trial Gram] --> W[Whitened orthonormal columns and inverse factorization]
    W --> K[Same cross-overlap kernel]
    W --> P[Same whitened projector]
    F[Mutual column factorizations] --> P
    N[Orthonormal nested trial frames] --> E[Difference of projectors is a projector]
    E --> D[Overlap Gram gain equals added-action Gram]
    R[One fixed reference] --> D
    D --> S[Positive semidefinite gain]
```

The [Lean owner](../../../../../../ProjectKoios/BandGauge/Alignment/TrialOverlapWhitening.lean) uses `FiniteFrame` for the projector algebra and the existing matrix `Orthonormalization` module for the two column factorizations. No new normalization or metric is defined. See the [declarations and assumptions](../../../../../theorem-manifest/ProjectKoios/BandGauge/Alignment/TrialOverlapWhitening.md) and the [proof dossier](../../../../../../proofs/BandGauge/Alignment/BG-TRIAL-THM-003-trial-space-enlargement.tex).
