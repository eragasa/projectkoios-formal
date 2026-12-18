# `ProjectKoios.Mathematics.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order`

The staging module targets Mathlib’s `Analysis/CStarAlgebra/ContinuousFunctionalCalculus/Order.lean` in `CStarAlgebra`. Self-adjoint order bounds constrain the bottom of the real spectrum; the negative-part norm lower-bounds every comparison error. Functional calculus supplies the positive part that attains it. Only the comparisons use the star order; the norm identity does not. The [matrix order specialization](../../Matrix/Order.md) exposes the result in the Euclidean operator norm on matrices.

```mermaid
flowchart LR
    order[Self-adjoint order bound] --> spectrum[Real spectral lower bound] --> minimum[C⋆-norm minimum]
    parts[Positive and negative part decomposition] --> minimum
    minimum --> matrix[Matrix operator-norm specialization]
```
