# `ProjectKoios.Mathematics.Analysis.Matrix.Order`

## Role

This [staging module](../../../../../../../ProjectKoios/Mathematics/Analysis/Matrix/Order.lean) targets `Mathlib/Analysis/Matrix/Order.lean` in `Matrix`. It specializes the [abstract C⋆-order minimum](../CStarAlgebra/ContinuousFunctionalCalculus/Order.md) using the native matrix order, the positive and negative spectral parts, and the Euclidean operator norm. The [Higham adapter](../../../Papers/Higham1986/HermitianPolarFactor.md) is its paper-facing consumer.

```mermaid
flowchart TD
    order[Abstract C⋆-norm minimum] --> pos[Matrix positive part is a nearest PSD matrix]
    matrix[Matrix order is positive semidefiniteness] --> pos
    spectrum[Smallest eigenvalue] --> neg[Explicit value of the negative-part norm]
```

No uniqueness, floating-point result, or claim about non-Hermitian inputs is made. Only the explicit smallest-eigenvalue formula needs a final index; attainment also covers the empty matrix.
