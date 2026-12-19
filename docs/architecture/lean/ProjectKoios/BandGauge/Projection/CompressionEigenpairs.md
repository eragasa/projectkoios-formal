# CompressionEigenpairs

For one supplied complex parent and an exact orthonormal retained frame, a lifted eigenvalue equation requires both the compressed equation and zero leakage on that vector. For a Hermitian parent, the compressed-square defect is exactly the leakage Gram matrix, so zero defect detects exact invariance. The residual identity itself needs neither Gram orthonormality nor Hermiticity; the eigenvalue-equation equivalence does not exclude the zero vector.

The generic helper targets Mathlib semantic ownership; the two BandGauge owners compose the existing local adjoint-compression and leakage APIs. A matrix frame does not authenticate physical states, a selected subspace, runtime output or an unbounded operator domain. No occupation law, chemical-potential solution, density, error tolerance or solver guarantee is supplied. Empty finite index types remain algebraic boundary cases, not physical endorsements.

## Dependencies

```mermaid
flowchart TD
    C[Adjoint compression] --> R[Retained and discarded residuals]
    G[Exact frame Gram identity] --> O[Leakage annihilated by adjoint frame]
    R --> L[Criterion for an exact parent eigenpair]
    O --> L
    O --> S[Square defect as Gram of discarded action]
    H[Hermitian parent] --> S
    S --> I[Square preservation exactly when discarded action vanishes]
```

## Authorities and complete proof

- [Lean owner](../../../../../../ProjectKoios/BandGauge/Projection/CompressionEigenpairs.lean).
- [Declaration status](../../../../../theorem-manifest/ProjectKoios/BandGauge/Projection/CompressionEigenpairs.md).
- [Complete proof](../../../../../../proofs/BandGauge/Projection/BG-PROJECTION-THM-028-square-defect-invariance.tex).
- [Integrated checking](../../../../../audit/trusted-base-audit.md#aud-val-231).

This is dependency and scope documentation, not a second declaration-status ledger.
