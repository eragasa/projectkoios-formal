# Cartesian derivatives of one hopping-symbol entry

Hold the displacements and coefficient matrices fixed. Shifting momentum by $t e_a$ multiplies the phase for term $r$ by $\exp(i t R_{ra})$. Its derivative at zero contributes $iR_{ra}$ to the coefficient. Because the inventory is finite, differentiation commutes with the entrywise sum. The differentiated sum has the same form, so differentiating it along $b$ contributes $iR_{rb}$ and yields the product $-R_{ra}R_{rb}$.

```mermaid
flowchart TD
    S[Shift momentum along one coordinate] --> P[Differentiate one phase]
    P --> F[First entry derivative]
    T[Finite inventory and fixed coefficients] --> F
    F --> M[Mixed entry derivative]
    I[Product of two imaginary units] --> M
```

The indices $a,b$ may coincide. The block row and column types need not agree, and distinct inventory terms may share a displacement. This is not an eigenvalue derivative. In contrast, the existing scalar dispersion uses one orbital and a reduced-coordinate phase containing $2\pi$. No identification between the two coordinate conventions is assumed here. See the [manifest](../../../../../theorem-manifest/ProjectKoios/CondensedMatter/Bloch/CartesianHoppingDerivatives.md) and [proof dossier](../../../../../../proofs/CondensedMatter/CM-BLOCH-JET-THM-001-cartesian-entry-derivatives.tex).
