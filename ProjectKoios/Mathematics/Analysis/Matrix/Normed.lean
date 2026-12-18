/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.Matrix.Normed
public import Mathlib.LinearAlgebra.Matrix.PosDef

/-!
# Frobenius estimates for matrix multiplication

Control matrix actions and Sylvester sums using exact semidefinite floors.

## i. Overview

A row-Gram floor controls right multiplication from below. An isometric left factor preserves
Frobenius norm. For a Sylvester sum, a scalar floor on its left coefficient and positivity on its
right coefficient give a lower bound without requiring the coefficients to commute. Intended
Mathlib home: `Mathlib/Analysis/Matrix/Normed.lean`, namespace `Matrix`.

## ii. Key results

- `mul_frobenius_norm_sq_le_of_posSemidef`: a row-Gram floor gives the right-action bound.
- `frobenius_norm_mul_of_conjTranspose_mul_eq_one`: an isometric left factor preserves the norm.
- `mul_frobenius_norm_le_sylvester`: a semidefinite shift yields a bound for a Sylvester sum.

## iii. Table of contents

- A. Frobenius convention
- B. Proof schematic

## iv. References

- Mathlib's `Matrix.frobenius_norm_def` and `Matrix.PosSemidef.mul_mul_conjTranspose_same`
  at the pinned revision, and `re_inner_le_norm` for Euclidean Cauchy–Schwarz.

## A. Frobenius convention

The norm is Mathlib's scoped Frobenius norm on finite rectangular matrices. The Gram is `R * Rᴴ`,
not `Rᴴ * R`, because the test matrix multiplies `R` on its left.

## B. Proof schematic

```mermaid
flowchart TD
    floor[Semidefinite row-Gram shift]
    congruence[Congruence by the test matrix]
    trace[Nonnegative trace of the shifted congruence]
    norms[Real trace of a row Gram equals squared Frobenius norm]
    result[MATH-MATRIX-NORM-LEM-001: right-action bound]
    floor --> congruence --> trace --> result
    norms --> result
    isometry[Left Gram identity and cyclic trace]
    isometric[MATH-MATRIX-NORM-LEM-002: isometric left multiplication]
    isometry --> isometric
    norms --> isometric
    two[Positive congruences from the left shift and the right coefficient]
    cs[Cauchy–Schwarz on flattened entries]
    sylvester[MATH-MATRIX-NORM-LEM-003: Sylvester sum lower bound]
    two --> sylvester
    cs --> sylvester
    norms --> sylvester
```
-/

@[expose] public section

open scoped Matrix ComplexOrder Matrix.Norms.Frobenius
open Matrix

namespace ProjectKoios.Matrix

variable {𝕜 : Type*} [RCLike 𝕜]

/-- The real trace of a row Gram equals the squared Frobenius norm, by summing its diagonal. -/
private lemma re_trace_mul_conjTranspose {m n : Type*} [Fintype m] [Fintype n]
    (A : Matrix m n 𝕜) : RCLike.re (trace (A * Aᴴ)) = ‖A‖ ^ 2 := by
  have hsum : 0 ≤ ∑ i, ∑ j, ‖A i j‖ ^ (2 : ℝ) :=
    Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => Real.rpow_nonneg (norm_nonneg _) _
  rw [Matrix.frobenius_norm_def, ← Real.sqrt_eq_rpow, Real.sq_sqrt hsum]
  simp_rw [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Matrix.conjTranspose_apply,
    map_sum, ← starRingEnd_apply, RCLike.mul_conj, ← RCLike.ofReal_pow, RCLike.ofReal_re]
  simp only [Real.rpow_two]

/-- If the row Gram of the right factor is bounded below by a real scalar times the identity,
right multiplication bounds the squared Frobenius norm below by that scalar times the original
squared norm. The factors may be rectangular; positivity of the floor is not required for the
inequality itself.
Project Koios declaration ID: `MATH-MATRIX-NORM-LEM-001`. -/
lemma mul_frobenius_norm_sq_le_of_posSemidef {m n p : Type*}
    [Fintype m] [Fintype n] [Fintype p] [DecidableEq n]
    (D : Matrix m n 𝕜) {R : Matrix n p 𝕜} {q : ℝ}
    (hR : (R * Rᴴ - q • (1 : Matrix n n 𝕜)).PosSemidef) :
    q * ‖D‖ ^ 2 ≤ ‖D * R‖ ^ 2 := by
  have ht : 0 ≤ RCLike.re (trace (D * (R * Rᴴ - q • (1 : Matrix n n 𝕜)) * Dᴴ)) :=
    (RCLike.nonneg_iff.mp (hR.mul_mul_conjTranspose_same D).trace_nonneg).1
  have hmul : D * (R * Rᴴ) * Dᴴ = (D * R) * (D * R)ᴴ := by
    simp only [conjTranspose_mul, Matrix.mul_assoc]
  rwa [Matrix.mul_sub, Matrix.sub_mul, trace_sub, map_sub, hmul, Matrix.mul_smul,
    Matrix.mul_one, Matrix.smul_mul, trace_smul, RCLike.smul_re,
    re_trace_mul_conjTranspose, re_trace_mul_conjTranspose, sub_nonneg] at ht

open scoped InnerProductSpace in
/-- Bound the real trace pairing by Euclidean Cauchy–Schwarz on the matrix entries. -/
private lemma re_trace_mul_conjTranspose_le {m n : Type*} [Fintype m] [Fintype n]
    (A B : Matrix m n 𝕜) : RCLike.re (trace (A * Bᴴ)) ≤ ‖A‖ * ‖B‖ := by
  let flatten (C : Matrix m n 𝕜) : EuclideanSpace 𝕜 (m × n) :=
    WithLp.toLp 2 (fun ij => C ij.1 ij.2)
  have hnorm (C : Matrix m n 𝕜) : ‖flatten C‖ = ‖C‖ := by
    rw [PiLp.norm_eq_of_L2, Matrix.frobenius_norm_def, ← Real.sqrt_eq_rpow,
      Fintype.sum_prod_type]
    simp only [flatten, Real.rpow_two]
  have hinner : ⟪flatten B, flatten A⟫_𝕜 = trace (A * Bᴴ) := by
    simp only [PiLp.inner_apply, Fintype.sum_prod_type, Matrix.trace, Matrix.diag_apply,
      Matrix.mul_apply, Matrix.conjTranspose_apply, RCLike.inner_apply, flatten,
      starRingEnd_apply]
  simpa only [hinner, hnorm, mul_comm] using re_inner_le_norm (𝕜 := 𝕜) (flatten B) (flatten A)

/-- Multiplication by a left factor with orthonormal columns preserves the Frobenius norm.
The left factor can be rectangular: the proof uses only its column Gram identity.
Project Koios declaration ID: `MATH-MATRIX-NORM-LEM-002`. -/
lemma frobenius_norm_mul_of_conjTranspose_mul_eq_one {m n p : Type*}
    [Fintype m] [Fintype n] [Fintype p] [DecidableEq n]
    {Q : Matrix m n 𝕜} (hQ : Qᴴ * Q = 1) (E : Matrix n p 𝕜) : ‖Q * E‖ = ‖E‖ := by
  have htrace : trace ((Q * E) * (Q * E)ᴴ) = trace (E * Eᴴ) := calc
    _ = trace ((Q * (E * Eᴴ)) * Qᴴ) := by simp only [conjTranspose_mul, Matrix.mul_assoc]
    _ = trace ((Qᴴ * Q) * (E * Eᴴ)) := by rw [trace_mul_comm, Matrix.mul_assoc]
    _ = _ := by rw [hQ, one_mul]
  have hsq : ‖Q * E‖ ^ 2 = ‖E‖ ^ 2 := by
    rw [← re_trace_mul_conjTranspose, ← re_trace_mul_conjTranspose, htrace]
  exact le_antisymm
    ((sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp hsq.le)
    ((sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp hsq.ge)

/-- The Sylvester sum is bounded below in Frobenius norm by the floor of the left coefficient,
provided the right coefficient is positive semidefinite. The two coefficients may have different
sizes and no commutation is used.
Project Koios declaration ID: `MATH-MATRIX-NORM-LEM-003`. -/
lemma mul_frobenius_norm_le_sylvester {m n : Type*}
    [Fintype m] [Fintype n] [DecidableEq m] {L : Matrix m m 𝕜} {R : Matrix n n 𝕜}
    {q : ℝ} (hL : (L - q • (1 : Matrix m m 𝕜)).PosSemidef) (hR : R.PosSemidef)
    (E : Matrix m n 𝕜) : q * ‖E‖ ≤ ‖L * E + E * R‖ := by
  have hleft : 0 ≤ RCLike.re (trace (((L - q • (1 : Matrix m m 𝕜)) * E) * Eᴴ)) := by
    rw [trace_mul_comm, ← Matrix.mul_assoc]
    exact (RCLike.nonneg_iff.mp (hL.conjTranspose_mul_mul_same E).trace_nonneg).1
  rw [Matrix.sub_mul, Matrix.sub_mul, trace_sub, map_sub, Matrix.smul_mul, Matrix.one_mul,
    Matrix.smul_mul, trace_smul, RCLike.smul_re, re_trace_mul_conjTranspose, sub_nonneg] at hleft
  have hright : 0 ≤ RCLike.re (trace ((E * R) * Eᴴ)) :=
    (RCLike.nonneg_iff.mp (hR.mul_mul_conjTranspose_same E).trace_nonneg).1
  have hbound := re_trace_mul_conjTranspose_le (L * E + E * R) E
  rw [Matrix.add_mul, trace_add, map_add] at hbound
  have hnorm := hleft.trans ((le_add_of_nonneg_right hright).trans hbound)
  by_cases h : ‖E‖ = 0
  · simpa only [h, mul_zero] using norm_nonneg (L * E + E * R)
  · apply le_of_mul_le_mul_right _ (lt_of_le_of_ne (norm_nonneg E) (Ne.symm h))
    simpa only [pow_two, mul_assoc] using hnorm

end ProjectKoios.Matrix
