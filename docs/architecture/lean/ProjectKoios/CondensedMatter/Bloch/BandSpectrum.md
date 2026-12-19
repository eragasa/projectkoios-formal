# Ordered energies under an exact right gauge

A supplied Hermitian field on an arbitrary sample type is read by the native descending eigenenergy array, retaining all multiplicities. Pointwise square-unitary conjugation preserves the characteristic polynomial and therefore the entire ordered array on those same samples. A separate supporting identity cancels one constant reference within each field when taking a difference of two labeled samples, even if the two fields use different constants. It does not identify their absolute plotting zeros.

The local namespace is ProjectKoios.CondensedMatter.Bloch; intended semantic ownership is a proposed PhyslibAlpha Bloch BandSpectrum file, not an existing upstream API or accepted port. Sample indices have no finiteness, topology or smoothness premise. This is the descending native order, not the prescribed ascending finite-well mode order. No gauge is constructed, retained projector changed, branch tracked through crossings, independently built interpolants equated, or physical/runtime identity authenticated. No reference/gauge adjustment of operator or observable error budgets is authorized.

## Dependencies

```mermaid
flowchart TD
    U[Exact pointwise unitary] --> P[Same characteristic polynomial]
    P --> E[Same ordered spectrum with multiplicity]
    H[Hermitian Hamiltonian] --> E
    E --> F[Same energy field on the supplied samples]
    F --> D[Same labeled energy differences]
    R[Constant energy reference within each field] --> D
```

## Authorities and complete proof

- [Lean owner](../../../../../../ProjectKoios/CondensedMatter/Bloch/BandSpectrum.lean).
- [Declaration status](../../../../../theorem-manifest/ProjectKoios/CondensedMatter/Bloch/BandSpectrum.md).
- [Complete proof](../../../../../../proofs/CondensedMatter/CM-BLOCH-BANDS-THM-001-ordered-gauge-spectrum.tex).
- [Integrated checks](../../../../../audit/trusted-base-audit.md#aud-val-234).

Historical saved-data observations are qualified separately and are not rerun or reauthenticated by this formal-only adoption. This page is dependency/scope documentation, not a second status ledger.
