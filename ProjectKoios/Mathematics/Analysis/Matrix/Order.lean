/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.Matrix.Order

import ProjectKoios.Mathematics.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order

/-!
# Operator-norm approximation by positive semidefinite matrices

The positive part of a Hermitian matrix attains the Euclidean operator-norm minimum.

## i. Overview

For a finite Hermitian matrix, clipping the negative eigenvalues gives a nearest positive
semidefinite matrix in the Euclidean operator norm. Mathlib's continuous functional calculus
already supplies the positive and negative parts; the matrix order identifies nonnegativity with
positive semidefiniteness. The abstract order argument is in the sibling C⋆-algebra staging module.
This stages reusable mathematics for `Mathlib/Analysis/Matrix/Order.lean` in namespace `Matrix`.
The Higham §2.3 adapter is a separate consumer.

## ii. Key results

- `norm_negPart_le_norm_sub_of_posSemidef`: every positive semidefinite competitor has error at
  least the norm of the negative part.
- `norm_negPart_eq_max_neg_eigenvalue`: the last decreasing eigenvalue determines that norm.
- `posPart_isMinOn_norm_sub_posSemidef`: the lower bound is attained by the positive part.

## iii. Table of contents

- A. Spectral lower bound and nearest matrix
- B. Proof schematic

## iv. References

- Pinned Mathlib `Analysis/CStarAlgebra/ContinuousFunctionalCalculus/Order.lean` (self-adjoint
  order bounds), `Analysis/Matrix/Order.lean` (matrix order and calculus), and
  `Analysis/Matrix/Spectrum.lean` (decreasing eigenvalues).

## A. Spectral lower bound and nearest matrix

The norm notation below uses `Matrix.Norms.L2Operator`, not the entrywise Frobenius norm. The
minimizer need not be unique. Only the formula with a last eigenvalue needs a nonempty index.

## B. Proof schematic

```mermaid
flowchart TD
    abstract[Nearest nonnegative element in the C⋆-norm]
    bridge[Matrix order is positive semidefiniteness]
    last[Last eigenvalue maximizes the scalar negative part]
    neg[MATH-MATRIX-PSD-LEM-002: exact norm of the negative part]
    minimum[MATH-MATRIX-PSD-THM-001: Euclidean operator-norm minimum]
    abstract --> minimum
    bridge --> minimum
    last --> neg
```
-/

@[expose] public section

open scoped ComplexOrder MatrixOrder Matrix.Norms.L2Operator

namespace ProjectKoios.Matrix

open _root_.Matrix

variable {n : Type*} [Fintype n] [DecidableEq n] {A B : Matrix n n ℂ}

/--
The norm of the negative spectral part of a Hermitian matrix is a lower bound on its
Euclidean operator-norm error from any positive semidefinite competitor.

Project Koios declaration ID: `MATH-MATRIX-PSD-LEM-001`.
-/
lemma norm_negPart_le_norm_sub_of_posSemidef (hA : A.IsHermitian) (hB : B.PosSemidef) :
    ‖A⁻‖ ≤ ‖A - B‖ :=
  ProjectKoios.CStarAlgebra.norm_negPart_le_norm_sub_of_nonneg hA hB.nonneg

/--
The negative-part norm is the amount by which the smallest eigenvalue falls below zero.
The final position `j` in the finite decreasing eigenvalue sequence excludes the empty case.

Project Koios declaration ID: `MATH-MATRIX-PSD-LEM-002`.
-/
lemma norm_negPart_eq_max_neg_eigenvalue (hA : A.IsHermitian)
    (j : Fin (Fintype.card n)) (hj : ∀ i, i ≤ j) :
    ‖A⁻‖ = max 0 (-hA.eigenvalues₀ j) := by
  rw [CFC.negPart_def, cfcₙ_eq_cfc]
  let e := Fintype.equivOfCardEq (Fintype.card_fin (Fintype.card n))
  have hEigen (i : Fin (Fintype.card n)) :
      hA.eigenvalues (e i) = hA.eigenvalues₀ i := by
    simp [e, IsHermitian.eigenvalues]
  apply le_antisymm
  · apply norm_cfc_le (le_max_left _ _)
    intro x hx
    rw [hA.spectrum_real_eq_range_eigenvalues] at hx
    obtain ⟨k, rfl⟩ := hx
    obtain ⟨i, rfl⟩ := e.surjective k
    rw [hEigen, negPart_def, Real.norm_eq_abs, abs_of_nonneg le_sup_right, sup_comm]
    exact max_le_max_left _ (neg_le_neg (hA.eigenvalues₀_antitone (hj i)))
  · have hmem : hA.eigenvalues₀ j ∈ spectrum ℝ A := by
      rw [hA.spectrum_real_eq_range_eigenvalues]
      exact ⟨e j, hEigen j⟩
    have hscalar : ‖(hA.eigenvalues₀ j)⁻‖ = max 0 (-hA.eigenvalues₀ j) := by
      rw [negPart_def, Real.norm_eq_abs, abs_of_nonneg le_sup_right, sup_comm]
    rw [← hscalar]
    exact norm_apply_le_norm_cfc (·⁻ : ℝ → ℝ) A hmem (ha := hA)

/--
The positive spectral part is a nearest positive semidefinite matrix to a Hermitian matrix in
Euclidean operator norm. The attained error is the norm of the negative part; the assertion
includes the empty matrix and does not assert uniqueness.

Project Koios declaration ID: `MATH-MATRIX-PSD-THM-001`.
-/
theorem posPart_isMinOn_norm_sub_posSemidef (hA : A.IsHermitian) :
    A⁺.PosSemidef ∧ IsMinOn (fun B => ‖A - B‖) {B | B.PosSemidef} A⁺ ∧ ‖A - A⁺‖ = ‖A⁻‖ := by
  refine ⟨(CFC.posPart_nonneg _).posSemidef, ?_, ProjectKoios.CStarAlgebra.norm_sub_posPart hA⟩
  intro B hB
  exact ProjectKoios.CStarAlgebra.posPart_isMinOn_norm_sub_nonneg hA hB.nonneg

end ProjectKoios.Matrix
