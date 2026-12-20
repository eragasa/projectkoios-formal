# Finite weighted count and the interior chemical potential

The supplied scalar count is a finite weighted sum of Fermi–Dirac occupations, with one common chemical potential across fixed real energies. It is not divided by total capacity. For positive inverse temperature, each scalar occupation is strictly increasing in chemical potential. Nonnegative weights and at least one positive weight make the count strictly increasing. Continuity, the two chemical-potential limits and intermediate value give the exact open range from zero to capacity. The interior target and native positive-temperature convention then give existence and uniqueness.

Zero-weight modes are allowed; positive capacity rules out the all-zero or empty weighted inventory in the main results. The final theorem derives capacity positivity from its interior-target premise. Neither endpoint is attained at finite chemical potential. The scalar inverse-temperature-zero control gives a constant midpoint count, not a zero-absolute-temperature claim. The only native total-number bridge is the unit-weight specialization, which itself needs no positivity premise. Arbitrary weights remain caller-supplied, not authenticated mesh/spin conventions or the same native observable.

## Conceptual dependencies

```mermaid
flowchart TD
    O[Scalar Fermi Dirac occupation] --> M[Strict monotonicity in chemical potential]
    O --> L[Continuity and limits zero and one]
    W[Nonnegative weights and positive capacity] --> S[Strictly increasing weighted count]
    M --> S
    L --> C[Weighted count limits zero and capacity]
    C --> R[Open range by intermediate value]
    W --> R
    S --> U[Unique chemical potential in the open range]
    R --> U
    T[Positive absolute temperature] --> U
```

The explicit weight-premise edge into the range node documents its strict interior bounds; it changes no declaration or proof.

## Authorities and complete derivation

- [Lean owner](../../../../../../ProjectKoios/CondensedMatter/QuasiLocal/ChemicalPotential.lean).
- [Declaration status](../../../../../theorem-manifest/ProjectKoios/CondensedMatter/QuasiLocal/ChemicalPotential.md).
- [Complete companion](../../../../../../proofs/CondensedMatter/CM-FERMI-THM-006-finite-chemical-potential.tex).
- [Current bounded evidence](../../../../../audit/trusted-base-audit.md#aud-val-236).

The prospective semantic target is a local finite independent-mode application of PhyslibAlpha/CondensedMatter/QuasiLocal/Gibbs.lean in CondensedMatter.QuasiLocal, not an upstream contribution or accepted port. Root-linked manifests alone assign status. No numerical root, effective bracket-selection procedure, convergence rate, material normalization, fixed-number conditioning, thermal-density covariance or runtime/scientific certificate is supplied.
