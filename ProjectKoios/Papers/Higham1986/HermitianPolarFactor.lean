/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.PolarDecomposition

import ProjectKoios.Mathematics.Analysis.Matrix.Order

/-!
# Higham (1986), the Hermitian polar factor

The polar midpoint minimizes the operator-norm error over positive semidefinite matrices.

## i. Overview

This work-specific adapter identifies Higham's midpoint of a Hermitian matrix and its positive
polar factor with Mathlib's positive spectral part. It uses the reusable matrix results from
`Analysis/Matrix/Order.lean` and `PolarDecomposition.lean` rather than owning a parallel calculus.
This paper adapter does not introduce a quantum-state or Hamiltonian model.

## ii. Key results

- `polarMidpoint_minimizes`: Higham's minimum and a minimizing matrix, Lemma 2.4(i)–(ii).
- `norm_sub_positiveFactor_le_two_mul_norm_sub`: the polar-factor error bound, Lemma 2.4(iii).
- `positiveFactor_eq_eigenvectorUnitary_diagonal_abs`: the common eigenbasis, Lemma 2.4(iv).

## iii. Table of contents

- A. Source binding and scope
- B. Proof schematic

## iv. References

- Higham, *Computing the Polar Decomposition—with Applications* (1986), DOI `10.1137/0907079`,
  §2.3, Eqns. (2.6)–(2.11) and Lemma 2.4, printed pp. 1162–1163 / PDF pp. 4–5.

## A. Source binding and scope

The error uses the induced Euclidean operator norm. `IsMinOn` records the exact attained minimum
by comparing with every positive semidefinite matrix, equivalent to the additive perturbations
in Eqn. (2.6) by taking the difference from the input. The eigenvalue formula takes the last
position of Mathlib's decreasing sequence; an empty matrix has no such position. The comparison
and common-basis lemmas require no nonemptiness, nonsingularity or positive definiteness.
We use the half-sum and the eigenvalue absolute value, not a numerical implementation. The proof
uses the native C⋆-order bound in place of Higham's Courant–Fischer argument for Eqn. (2.7).
Proof companion: `HIGHAM1986-HERMITIAN-LEM-001-nearest-positive-semidefinite`.

## B. Proof schematic

```mermaid
flowchart TD
    gram[Positive polar factor is the Gram square root]
    abs[Self-adjoint spectral absolute value]
    half[Polar midpoint is the positive part]
    best[Operator-norm minimum attained by clipping]
    factor[Twice-distance bound for the polar factor]
    basis[Shared eigenbasis with absolute eigenvalues]
    gram --> abs
    abs --> half --> best
    abs --> factor
    best --> factor
    abs --> basis
```
-/

@[expose] public section

open Matrix
open scoped ComplexOrder Matrix MatrixOrder Matrix.Norms.L2Operator

namespace ProjectKoios.Papers.Higham1986

open ProjectKoios.Matrix

variable {n : Type*} [Fintype n] [DecidableEq n] {A X : Matrix n n ℂ}

private lemma polarMidpoint_eq_posPart (hA : A.IsHermitian)
    (p : RectangularPolarDecomposition A) :
    (1 / 2 : ℝ) • (A + p.positiveFactor) = A⁺ := by
  have he : p.positiveFactor = CFC.abs A := p.positiveFactor_eq_sqrt_gram
  rw [he, add_comm, CFC.abs_add_self _ hA, ← ofNat_smul_eq_nsmul (R := ℝ), smul_smul]
  norm_num

private lemma norm_sub_positiveFactor_eq_two_mul_norm_negPart (hA : A.IsHermitian)
    (p : RectangularPolarDecomposition A) : ‖A - p.positiveFactor‖ = 2 * ‖A⁻‖ := by
  have he : p.positiveFactor = CFC.abs A := p.positiveFactor_eq_sqrt_gram
  rw [he, ← norm_neg, neg_sub, CFC.abs_sub_self _ hA, ← ofNat_smul_eq_nsmul (R := ℝ), norm_smul]
  norm_num

/--
The Hermitian polar midpoint attains the positive-semidefinite approximation minimum in the
matrix 2-norm. The last eigenvalue determines the attained value, which is half the error of
using the positive polar factor alone. The midpoint need not be the unique minimizer.

Project Koios declaration ID: `HIGHAM1986-HERMITIAN-LEM-001`.

`[Higham1986, Lemma 2.4(i)–(ii)]`, printed p. 1163 / PDF p. 5.
-/
lemma polarMidpoint_minimizes (hA : A.IsHermitian) (p : RectangularPolarDecomposition A)
    (j : Fin (Fintype.card n)) (hj : ∀ i, i ≤ j) :
    ((1 / 2 : ℝ) • (A + p.positiveFactor)).PosSemidef ∧
      IsMinOn (fun B => ‖A - B‖) {B | B.PosSemidef} ((1 / 2 : ℝ) • (A + p.positiveFactor)) ∧
      ‖A - (1 / 2 : ℝ) • (A + p.positiveFactor)‖ = max 0 (-hA.eigenvalues₀ j) ∧
      ‖A - (1 / 2 : ℝ) • (A + p.positiveFactor)‖ = (1 / 2 : ℝ) * ‖A - p.positiveFactor‖ := by
  rw [polarMidpoint_eq_posPart hA p]
  obtain ⟨hPSD, hMin, hDist⟩ := posPart_isMinOn_norm_sub_posSemidef hA
  refine ⟨hPSD, hMin, hDist.trans (norm_negPart_eq_max_neg_eigenvalue hA j hj), ?_⟩
  rw [hDist, norm_sub_positiveFactor_eq_two_mul_norm_negPart hA p]
  ring

/--
For a Hermitian input, using its positive polar factor incurs at most twice the 2-norm error of
any positive semidefinite competitor, independently of the rank of the input.

Project Koios declaration ID: `HIGHAM1986-HERMITIAN-LEM-002`.

`[Higham1986, Lemma 2.4(iii)]`, printed p. 1163 / PDF p. 5.
-/
lemma norm_sub_positiveFactor_le_two_mul_norm_sub (hA : A.IsHermitian)
    (p : RectangularPolarDecomposition A) (hX : X.PosSemidef) :
    ‖A - p.positiveFactor‖ ≤ 2 * ‖A - X‖ := by
  rw [norm_sub_positiveFactor_eq_two_mul_norm_negPart hA p]
  exact mul_le_mul_of_nonneg_left (norm_negPart_le_norm_sub_of_posSemidef hA hX) zero_le_two

/--
The Hermitian input and its positive polar factor share the input's native orthonormal eigenbasis.
The positive factor has the absolute values of the input's eigenvalues in this basis.

Project Koios declaration ID: `HIGHAM1986-HERMITIAN-LEM-003`.

`[Higham1986, Eqn. (2.10) and Lemma 2.4(iv)]`, printed pp. 1162–1163 / PDF pp. 4–5.
This is the positive-factor formula, not the sign choice for the unitary factor at zero.
-/
lemma positiveFactor_eq_eigenvectorUnitary_diagonal_abs (hA : A.IsHermitian)
    (p : RectangularPolarDecomposition A) :
    p.positiveFactor = (hA.eigenvectorUnitary : Matrix n n ℂ) *
      diagonal (fun i => ((|hA.eigenvalues i| : ℝ) : ℂ)) *
      (hA.eigenvectorUnitary : Matrix n n ℂ)ᴴ := by
  have he : p.positiveFactor = CFC.abs A := p.positiveFactor_eq_sqrt_gram
  rw [he, CFC.abs_eq_cfcₙ_norm _ hA, cfcₙ_eq_cfc, hA.cfc_eq]
  simp [IsHermitian.cfc, Unitary.conjStarAlgAut_apply, star_eq_conjTranspose, Function.comp_def]

end ProjectKoios.Papers.Higham1986
