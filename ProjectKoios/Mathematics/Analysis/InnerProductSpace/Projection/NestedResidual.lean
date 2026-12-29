/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.InnerProductSpace.Projection.Basic

/-!
# Residuals for nested orthogonal projections

The reduction in least-squares error is the squared displacement of the prediction.

## i. Overview

For nested real submodules admitting orthogonal projections, compare the two projections of
one target in the same norm. The identity uses Mathlib's `Submodule.starProjection` and does
not require finite dimension or a choice of basis.

## ii. Key results

- `norm_sub_starProjection_sq_eq_of_le`: exact squared residual decrement.

## iii. Table of contents

- A. Proof schematic

## iv. References

Mathlib `Submodule.starProjection_inner_eq_zero` and
`norm_add_sq_eq_norm_sq_add_norm_sq_real`, for projection orthogonality and Pythagoras.

## A. Proof schematic

```mermaid
flowchart TD
    S[Inclusion of the prediction subspaces] --> D[Prediction difference lies in the larger subspace]
    R[Larger-model residual is orthogonal to that subspace] --> P[Pythagorean decomposition]
    D --> P
    P --> T[Smaller squared residual equals larger squared residual plus squared prediction shift]
```
-/

@[expose] public section

namespace Submodule

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Enlarging a real projection subspace saves exactly the squared change of the prediction.

Project Koios declaration ID: `MATH-INNER-PROJ-THM-001`.

Both subspaces must have orthogonal projections. The target and Hilbert norm are common;
the statement does not compare projections in different norms or estimate out-of-sample error. -/
theorem norm_sub_starProjection_sq_eq_of_le
    (U V : Submodule ℝ E) [U.HasOrthogonalProjection] [V.HasOrthogonalProjection]
    (hUV : U ≤ V) (y : E) :
    ‖y - U.starProjection y‖ ^ 2 =
      ‖y - V.starProjection y‖ ^ 2 + ‖V.starProjection y - U.starProjection y‖ ^ 2 := by
  have hD : V.starProjection y - U.starProjection y ∈ V :=
    V.sub_mem (V.starProjection_apply_mem y) (hUV (U.starProjection_apply_mem y))
  have hsplit : y - U.starProjection y =
      (y - V.starProjection y) + (V.starProjection y - U.starProjection y) := by abel
  rw [hsplit]
  simpa only [pow_two] using
    norm_add_sq_eq_norm_sq_add_norm_sq_real (V.starProjection_inner_eq_zero y _ hD)

end Submodule
