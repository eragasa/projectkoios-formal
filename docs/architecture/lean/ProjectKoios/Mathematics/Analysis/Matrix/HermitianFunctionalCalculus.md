# HermitianFunctionalCalculus

Two finite Hermitian matrices and a rectangular intertwiner are supplied over one RCLike field. In their spectral bases, couplings between different eigenvalues vanish, so the same scalar function preserves intertwining. Neither invertibility nor isometry of the rectangular matrix is assumed; global continuity of the function is unnecessary on finite spectra.

The generic helper targets Mathlib semantic ownership; the two BandGauge owners compose the existing local adjoint-compression and leakage APIs. A matrix frame does not authenticate physical states, a selected subspace, runtime output or an unbounded operator domain. No occupation law, chemical-potential solution, density, error tolerance or solver guarantee is supplied. Empty finite index types remain algebraic boundary cases, not physical endorsements.

## Dependencies

```mermaid
flowchart TD
    H[Two Hermitian spectral decompositions] --> D[Intertwining in diagonal coordinates]
    I[Rectangular intertwining identity] --> D
    D --> E[Only equal eigenvalues can have nonzero coupling]
    E --> F[Apply the same function to equal eigenvalues]
    F --> C[Intertwining after functional calculus]
```

## Authorities and complete proof

- [Lean owner](../../../../../../../ProjectKoios/Mathematics/Analysis/Matrix/HermitianFunctionalCalculus.lean).
- [Declaration status](../../../../../../theorem-manifest/ProjectKoios/Mathematics/Analysis/Matrix/HermitianFunctionalCalculus.md).
- [Complete proof](../../../../../../../proofs/BandGauge/Projection/BG-PROJECTION-THM-029-functional-calculus-invariance.tex).
- [Integrated checking](../../../../../../audit/trusted-base-audit.md#aud-val-231).

This is dependency and scope documentation, not a second declaration-status ledger.
