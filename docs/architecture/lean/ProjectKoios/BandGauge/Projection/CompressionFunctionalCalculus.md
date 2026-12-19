# CompressionFunctionalCalculus

For one finite Hermitian parent and an exact orthonormal retained frame, zero leakage suffices for compression to commute with any real scalar spectral function. Conversely, preservation of every function includes the square and therefore forces zero leakage. Agreement for one occupation function alone does not supply the converse.

The generic helper targets Mathlib semantic ownership; the two BandGauge owners compose the existing local adjoint-compression and leakage APIs. A matrix frame does not authenticate physical states, a selected subspace, runtime output or an unbounded operator domain. No occupation law, chemical-potential solution, density, error tolerance or solver guarantee is supplied. Empty finite index types remain algebraic boundary cases, not physical endorsements.

## Dependencies

```mermaid
flowchart TD
    L[Zero discarded action] --> I[Parent and retained operators intertwine]
    I --> F[Their spectral functions intertwine]
    G[Orthonormal frame Gram identity] --> C[Exact compression of every spectral function]
    F --> C
    C --> S[Square preservation is a necessary test]
    S --> L
```

## Authorities and complete proof

- [Lean owner](../../../../../../ProjectKoios/BandGauge/Projection/CompressionFunctionalCalculus.lean).
- [Declaration status](../../../../../theorem-manifest/ProjectKoios/BandGauge/Projection/CompressionFunctionalCalculus.md).
- [Complete proof](../../../../../../proofs/BandGauge/Projection/BG-PROJECTION-THM-029-functional-calculus-invariance.tex).
- [Integrated checking](../../../../../audit/trusted-base-audit.md#aud-val-231).

This is dependency and scope documentation, not a second declaration-status ledger.
