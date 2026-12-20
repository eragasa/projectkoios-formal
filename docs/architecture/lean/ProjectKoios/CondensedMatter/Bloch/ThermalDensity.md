# Joint thermal occupation/observable covariance

A supplied exact right unitary acts on both the same represented Hermitian Hamiltonian and observable. The adopted Hermitian intertwining lemma gives occupation-matrix covariance; cyclic trace then cancels the unitary in the joint pairing. Real parts, unchanged real weights and finite summation give mesh invariance. The identity observable identifies the scalar count over every mesh/eigenmode pair, including multiplicities. The prior unique-root theorem and identity-observable covariance give one common chemical potential for both gauges.

The occupation matrix is one-particle spectral occupation, not trace-one density or the normalized many-body Gibbs state. An arbitrary complex observable is allowed in the trace identity; the mesh definition takes its real part rather than certifying observable Hermiticity. Covariance/count identities allow signed real weights and arbitrary real inverse temperature/chemical potential. The common-root result alone needs positive absolute temperature, nonnegative weights and an interior target relative to capacity summed over K × n, with each fiber weight repeated over its modes. No mesh/spin normalization is built in.

## Conceptual dependencies

```mermaid
flowchart TD
    U[Unitary change of retained coordinates] --> C[Occupation matrix covariance]
    F[Finite spectral functional calculus] --> C
    C --> D[Jointly conjugate the observable and occupation]
    D --> X[Cyclic trace cancels the gauge]
    X --> M[Finite weighted density invariance]
    X --> N[Identity observable gives gauge independent count]
    E[Weighted count over eigenenergies] --> N
    N --> K[Same unique chemical potential]
    V[Nonnegative weights, interior target and positive temperature] --> K
```

## Authorities and full derivation

- [Lean owner](../../../../../../ProjectKoios/CondensedMatter/Bloch/ThermalDensity.lean).
- [Declaration status](../../../../../theorem-manifest/ProjectKoios/CondensedMatter/Bloch/ThermalDensity.md).
- [Complete companion](../../../../../../proofs/CondensedMatter/CM-THERMAL-DENSITY-THM-003-common-chemical-potential.tex).
- [Current checks](../../../../../audit/trusted-base-audit.md#aud-val-237).

The intended semantic target is a proposed PhyslibAlpha Bloch ThermalDensity file, not an existing API, contribution or accepted port. Both gauges concern the same retained fiber; no topology/smoothness, changed projector, real-space observable/embedding, independent interpolant fidelity, truncation, numerical root, material calibration or runtime/scientific certificate is provided. The unpaired-swap control is a matrix-trace witness, not a finite-temperature occupation calculation. Root-linked manifests alone assign status.
