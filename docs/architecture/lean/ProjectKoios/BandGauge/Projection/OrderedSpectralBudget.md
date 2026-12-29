# Complete ordered spectrum under an action cap

The model maps real channel coefficients to stacked complex actions $H_k F_k$. Unstacking this observation and multiplying by $F_k^*$ recovers the compression of a Hermitian model. Taking the Hermitian part extends this decoder continuously to the whole prediction carrier; it does not alter model compressions.

```mermaid
flowchart TD
    A[Stacked model action] --> D[Decode the Hermitian compression]
    D --> W[Continuous ordered eigenvalues with multiplicity]
    W --> R[Continuous equal-weight RMS loss]
    B[Feasible action cap in prediction space] --> M[Least RMS and nearest tie]
    R --> M
    M --> C[Coefficient witness for both thresholds]
```

The spectral loss uses all retained levels, not selected ambient bands. The cap is an unnormalized observation distance. Orthonormal frames identify that distance with the full intertwining residual; they are not a hypothesis of the minimizer theorem. The [generic budget](../../Mathematics/Analysis/InnerProductSpace/Projection/Budget.md) supplies attainment. The [manifest](../../../../../theorem-manifest/ProjectKoios/BandGauge/Projection/OrderedSpectralBudget.md) and [dossier](../../../../../../proofs/BandGauge/Projection/BG-SPECTRAL-BUDGET-THM-001-ordered-spectrum-budget.tex) distinguish this existence result from an algorithm or numerical certificate.
