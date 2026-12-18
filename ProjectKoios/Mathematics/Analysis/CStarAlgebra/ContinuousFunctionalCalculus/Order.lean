/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order

/-!
# Norm approximation by nonnegative elements

The positive part of a self-adjoint element is a nearest nonnegative element.

## i. Overview

The lower bound and attainment use only the order and continuous functional calculus of a
unital C⋆-algebra. This file stages additions to
`Mathlib/Analysis/CStarAlgebra/ContinuousFunctionalCalculus/Order.lean` in `CStarAlgebra`.
The matrix specialization supplies the Euclidean operator-norm statement used by Higham's adapter.

## ii. Key results

- `norm_sub_posPart`: using the positive part gives the negative-part norm as the error.
- `norm_negPart_le_norm_sub_of_nonneg`: that norm bounds every nonnegative comparison.
- `posPart_isMinOn_norm_sub_nonneg`: the positive part minimizes the error on the nonnegative cone.

## iii. Table of contents

- A. Order and distance
- B. Proof schematic

## iv. References

- Pinned Mathlib `Analysis/CStarAlgebra/ContinuousFunctionalCalculus/Order.lean` (self-adjoint
  order bounds) and `Analysis/SpecialFunctions/ContinuousFunctionalCalculus/PosPart/Basic.lean`
  (spectral positive and negative parts).

## A. Order and distance

The order is the native star order. The input is self-adjoint; the comparison elements are
nonnegative. The norm is the C⋆-norm. No matrix dimension or minimizer uniqueness is assumed.

## B. Proof schematic

```mermaid
flowchart TD
    order[Self-adjoint order bound on the error]
    scalar[Lower bound on the real spectrum]
    neg[Negative-part norm bounds all admissible errors]
    part[Positive and negative part decomposition]
    min[Positive part attains the least error]
    order --> scalar --> neg --> min
    part --> min
```
-/

@[expose] public section

namespace ProjectKoios.CStarAlgebra

variable {A : Type*} [CStarAlgebra A] {a b : A}

/--
For a self-adjoint element the norm error of keeping its positive part is the negative-part norm.

Project Koios declaration ID: `MATH-CSTAR-ORDER-LEM-002`.
-/
lemma norm_sub_posPart (ha : IsSelfAdjoint a) : ‖a - a⁺‖ = ‖a⁻‖ := by
  have hsub : a - a⁺ = -a⁻ := (sub_eq_iff_eq_add).2 (by
    simpa only [add_comm, sub_eq_add_neg] using (CFC.posPart_sub_negPart a ha).symm)
  rw [hsub, norm_neg]

variable [PartialOrder A] [StarOrderedRing A]

/--
A self-adjoint element's negative part gives a lower bound on its norm distance to every
nonnegative element of the C⋆-algebra.

Project Koios declaration ID: `MATH-CSTAR-ORDER-LEM-001`.
-/
lemma norm_negPart_le_norm_sub_of_nonneg (ha : IsSelfAdjoint a) (hb : 0 ≤ b) :
    ‖a⁻‖ ≤ ‖a - b‖ := by
  have hdiff := ha.sub hb.isSelfAdjoint
  have hshift : algebraMap ℝ A (-‖a - b‖) ≤ a := by
    simpa only [map_neg, add_zero, sub_add_cancel] using
      add_le_add hdiff.neg_algebraMap_norm_le_self hb
  rw [CFC.negPart_def, cfcₙ_eq_cfc]
  apply norm_cfc_le (norm_nonneg _)
  intro x hx
  have hxlo := (algebraMap_le_iff_le_spectrum (R := ℝ) (p := IsSelfAdjoint) ha).mp hshift x hx
  rw [negPart_def, Real.norm_eq_abs, abs_of_nonneg le_sup_right]
  exact max_le (neg_le.mp hxlo) (norm_nonneg _)

/--
The positive part of a self-adjoint C⋆-algebra element minimizes the norm error over all
nonnegative elements. Membership of the minimizer in the cone is `CFC.posPart_nonneg`.

Project Koios declaration ID: `MATH-CSTAR-ORDER-THM-001`.
-/
theorem posPart_isMinOn_norm_sub_nonneg (ha : IsSelfAdjoint a) :
    IsMinOn (fun b => ‖a - b‖) (Set.Ici 0) a⁺ := by
  intro b hb
  change ‖a - a⁺‖ ≤ ‖a - b‖
  rw [norm_sub_posPart ha]
  exact norm_negPart_le_norm_sub_of_nonneg ha hb

end ProjectKoios.CStarAlgebra
