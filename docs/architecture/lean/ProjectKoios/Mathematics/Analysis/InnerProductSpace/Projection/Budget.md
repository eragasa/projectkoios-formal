# Minimization on a distance budget

Fix a real subspace $U$ and a target $y$. The cap $U\cap\overline B(y,b)$ is nonempty exactly when $b$ reaches the projection distance. At that distance the only feasible prediction is the projection; different parameter vectors can still give that prediction.

```mermaid
flowchart TD
    P[Orthogonal projection] --> S[Squared distance split]
    P --> F[Projection reaches the feasibility floor]
    D[Finite-dimensional ambient space] --> K[Compact cap]
    K --> M[Continuous loss attains its minimum]
    F --> M
    M --> T[Nearest point among minimizers]
    M --> C[Threshold for joint feasibility]
    T --> N[Nondominated prediction]
```

Compactness applies to predictions, not their coefficient preimages. The loss need only be continuous on $U$. See the [manifest](../../../../../../../theorem-manifest/ProjectKoios/Mathematics/Analysis/InnerProductSpace/Projection/Budget.md) and the [fixed-frame spectral consumer](../../../../BandGauge/Projection/OrderedSpectralBudget.md).
