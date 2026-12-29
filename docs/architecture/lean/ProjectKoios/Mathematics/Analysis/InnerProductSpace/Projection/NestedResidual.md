# Nested projection residuals

For nested submodules $U\subseteq V$ of a real inner-product space, with orthogonal projections onto both, the change of projection lies in $V$. The residual from projecting onto $V$ is perpendicular to that change. The squared norm identity compares both residuals at the same target; neither finite dimension nor strict improvement is required.

```mermaid
flowchart LR
    incl[Subspace inclusion] --> diff[Difference of projections lies in V]
    ortho[Residual perpendicular to V] --> pyth[Pythagorean decomposition]
    diff --> pyth
    pyth --> gain[Exact squared residual saving]
```

- [Lean owner](../../../../../../../../ProjectKoios/Mathematics/Analysis/InnerProductSpace/Projection/NestedResidual.lean) and [declaration manifest](../../../../../../../theorem-manifest/ProjectKoios/Mathematics/Analysis/InnerProductSpace/Projection/NestedResidual.md).
- [BandGauge consumer](../../../../BandGauge/Projection/OperatorModelComparison.md): the two submodules are ranges of fixed-frame action designs on nested active channel sets.
