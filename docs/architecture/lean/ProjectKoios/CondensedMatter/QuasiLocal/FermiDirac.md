# Independent binary-mode grand-canonical occupations

The supplied finite inventory labels binary configurations. Its Hamiltonian and total number are additive diagonal matrices; the same full configuration space and native PhyslibAlpha Gibbs state are retained throughout. Finite distributivity factors the partition. Inserting one mode-number observable alters exactly one factor; all other strictly positive factors cancel to give the Fermi–Dirac occupation. Linearity and the exact observable-sum identity give the finite expected count.

The model assumes independent binary modes; it does not derive them from interacting physics or a fermionic creation/annihilation algebra. Algebraic statements allow every real inverse temperature and chemical potential. Only the physical-temperature bridge retains positive absolute temperature, although its algebraic rewrite does not use that guard. Underlying total division at zero is not a zero-temperature limit. Empty mode inventory means one configuration and partition one, not an empty state space. No spin factor, momentum measure or mesh averaging is added, and no chemical potential is solved for.

## Conceptual dependencies

```mermaid
flowchart TD
    E[Additive energy and number] --> B[Product of binary Gibbs weights]
    B --> P[Product partition function]
    B --> O[Insert one number observable]
    O --> Q[One altered factor in the numerator]
    P --> R[Cancel all other positive factors]
    Q --> R
    R --> F[Fermi Dirac occupation]
    T[Physlib inverse temperature] --> F
    F --> N[Sum of occupations gives the expected count]
```

## Authorities and full derivation

- [Lean owner](../../../../../../ProjectKoios/CondensedMatter/QuasiLocal/FermiDirac.lean).
- [Declaration status](../../../../../theorem-manifest/ProjectKoios/CondensedMatter/QuasiLocal/FermiDirac.md).
- [Complete companion](../../../../../../proofs/CondensedMatter/CM-FERMI-THM-002-independent-mode-occupations.tex).
- [Current bounded evidence](../../../../../audit/trusted-base-audit.md#aud-val-235).

The prospective semantic target is a local independent-mode extension of PhyslibAlpha/CondensedMatter/QuasiLocal/Gibbs.lean in CondensedMatter.QuasiLocal, not an upstream port, submission or acceptance. Root-linked manifests alone assign declaration status. Fixed-number ensembles, chemical-potential existence/uniqueness, thermal-density covariance, runtime arithmetic and material validation remain separate.
