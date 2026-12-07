/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.InnerProductSpace.SingularValues
public import Mathlib.Analysis.Matrix.Normed

import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.PolarDecomposition
import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.SingularValues

/-!
# Complex right-unitary Procrustes endpoint bounds

## i. Overview

For complex matrices `candidate reference : Matrix m n ℂ`, consider right multiplication of
`candidate` by a unitary `gauge : Matrix.unitaryGroup n ℂ`. If the cross matrix factors exactly as

`candidateᴴ * reference = minimizer * positive`,

where `minimizer` is unitary and `positive` is positive semidefinite, then the squared Frobenius
residual at `minimizer` is a global lower endpoint and the additive residual formed with the same
polar factor is a global upper endpoint.

The proof expands squared Frobenius power into a constant term and a real trace score. A unitary
cannot move the real trace of a positive-semidefinite factor outside the interval bounded by the
negative and positive traces of that factor. This gives both endpoints without a nonsingularity
hypothesis.

The exact endpoint values are the finite singular-value sums in Higham's equation (2.5). The
Gram trace gives the sum of squared singular values of each fitting matrix, while the canonical
positive factor has trace equal to the sum of singular values of the cross matrix. These sums
retain multiplicities; the earlier equality of spectral sets is not enough to justify them.
The first column-dimension entries of the native sequence include true zeros, with no singular
or empty-index exclusion and no numerical SVD or rank convention.

For a square input, setting the candidate to the identity gives Higham's Corollary 2.3: the
polar unitary is a nearest unitary in Frobenius norm, its negative is a farthest one, and the two
distances are the square roots of the sums of `(sigma - 1)^2` and `(sigma + 1)^2`. This is the
square Frobenius statement only; it does not claim uniqueness, a tall-isometry extension or all
unitarily invariant norms.

The intended promotion target is Mathlib `Analysis/Matrix/UnitaryProcrustes.lean`, namespace
`Matrix`. The outside consumers are the Project Koios BandGauge right-Procrustes endpoint theorems.
This module proves exact finite-dimensional mathematics only; it does not run or authenticate a
numerical SVD, choose a floating rank, or validate runtime factors.

## ii. Key results

- `frobeniusPower`: exact squared Frobenius power represented by a real trace.
- `re_trace_unitary_mul_posSemidef_le_trace`: the positive-semidefinite trace upper bound.
- `neg_trace_le_re_trace_unitary_mul_posSemidef`: the corresponding lower bound.
- `rightUnitary_frobeniusPower_polar_endpoints`: the two-sided Procrustes endpoint theorem.
- `rightUnitary_frobeniusPower_polar_values`: the exact finite singular-value formulas for both
  endpoint residuals.
- `frobenius_polar_unitary_extrema`: the full nearest/farthest Frobenius chain and explicit
  shifted-singular-value distance formulas for square polar factors.

## iii. Table of contents

- A. Frobenius power and unitary trace bounds
- B. Polar endpoints and unitary approximation
- C. Proof schematic

## iv. References

- `Higham1986`, Theorem 2.2, eqs. (2.4)–(2.5), and Corollary 2.3, printed pp. 1161–1162 /
  PDF pp. 3–4.
- `MathlibPinnedPolarDisplay`.

## A. Frobenius power and unitary trace bounds
-/

public section
noncomputable section

open scoped BigOperators ComplexConjugate ComplexOrder Matrix MatrixOrder Matrix.Norms.Frobenius
open Matrix

namespace ProjectKoios.Matrix

variable {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n]

/--
Exact squared Frobenius power represented as the real trace of `matrixᴴ * matrix`.

Project Koios declaration ID: `MATH-MATRIX-PROCRUSTES-DEF-001`.

This definition records exact finite-dimensional algebra. It does not represent a floating-point
norm computation.
-/
noncomputable abbrev frobeniusPower (matrix : Matrix m n ℂ) : ℝ :=
  (Matrix.trace (matrixᴴ * matrix)).re

omit [DecidableEq n] in
/--
Frobenius power is the entrywise sum of squared complex norms.

Project Koios declaration ID: `MATH-MATRIX-PROCRUSTES-LEM-001`.
-/
lemma frobeniusPower_eq_sum (matrix : Matrix m n ℂ) :
    frobeniusPower matrix = ∑ i, ∑ j, ‖matrix i j‖ ^ 2 := by
  calc
    frobeniusPower matrix = ∑ j, ∑ i, ‖matrix i j‖ ^ 2 := by
      rw [frobeniusPower, Matrix.trace, Complex.re_sum]
      apply Finset.sum_congr rfl
      intro j _
      rw [Matrix.diag_apply, Matrix.mul_apply, Complex.re_sum]
      apply Finset.sum_congr rfl
      intro i _
      simp [Complex.sq_norm, Complex.normSq_apply]
    _ = ∑ i, ∑ j, ‖matrix i j‖ ^ 2 := Finset.sum_comm

omit [DecidableEq n] in
/--
Frobenius power is the square of Mathlib's scoped Frobenius norm.

Project Koios declaration ID: `MATH-MATRIX-PROCRUSTES-LEM-002`.
-/
lemma frobeniusPower_eq_norm_sq (matrix : Matrix m n ℂ) :
    frobeniusPower matrix = ‖matrix‖ ^ 2 := by
  rw [frobeniusPower_eq_sum, Matrix.frobenius_norm_def, ← Real.sqrt_eq_rpow]
  simp only [Real.rpow_two]
  exact (Real.sq_sqrt (Finset.sum_nonneg fun i _ =>
    Finset.sum_nonneg fun j _ => sq_nonneg ‖matrix i j‖)).symm

/--
Every entry of a finite complex unitary matrix has norm at most one.

Project Koios declaration ID: `MATH-MATRIX-PROCRUSTES-LEM-003`.
-/
lemma unitary_entry_norm_le_one (gauge : Matrix.unitaryGroup n ℂ) (i j : n) :
    ‖gauge i j‖ ≤ 1 := by
  have hunitary : (gauge : Matrix n n ℂ)ᴴ * (gauge : Matrix n n ℂ) = 1 :=
    Matrix.mem_unitaryGroup_iff'.mp gauge.property
  have hsumComplex : ∑ k, star (gauge k j) * gauge k j = (1 : ℂ) := by
    have hentry := congr_fun (congr_fun hunitary j) j
    simpa [Matrix.mul_apply] using hentry
  have hsumReal : ∑ k, ‖gauge k j‖ ^ 2 = (1 : ℝ) := by
    have hre := congrArg Complex.re hsumComplex
    rw [Complex.re_sum] at hre
    simpa [Complex.sq_norm, Complex.normSq_apply] using hre
  have hsquare : ‖gauge i j‖ ^ 2 ≤ (1 : ℝ) := by
    rw [← hsumReal]
    exact Finset.single_le_sum (fun k _ => sq_nonneg ‖gauge k j‖) (Finset.mem_univ i)
  nlinarith [norm_nonneg (gauge i j)]

/--
A unitary cannot increase the real trace of a nonnegative real diagonal matrix.

Project Koios declaration ID: `MATH-MATRIX-PROCRUSTES-LEM-004`.
-/
lemma re_trace_unitary_mul_diagonal_le
    (gauge : Matrix.unitaryGroup n ℂ) (diagonalValue : n → ℝ)
    (hdiagonal : 0 ≤ diagonalValue) :
    (Matrix.trace ((gauge : Matrix n n ℂ) *
      Matrix.diagonal (fun i => (diagonalValue i : ℂ)))).re ≤
        ∑ i, diagonalValue i := by
  let G : Matrix n n ℂ := gauge
  change (Matrix.trace (G * Matrix.diagonal (fun i => (diagonalValue i : ℂ)))).re ≤
    ∑ i, diagonalValue i
  have htrace :
      Matrix.trace (G * Matrix.diagonal (fun i => (diagonalValue i : ℂ))) =
        ∑ i, G i i * (diagonalValue i : ℂ) := by
    rw [Matrix.trace]
    apply Finset.sum_congr rfl
    intro i _
    rw [Matrix.diag_apply, Matrix.mul_diagonal]
  rw [htrace, Complex.re_sum]
  apply Finset.sum_le_sum
  intro i _
  rw [Complex.mul_re]
  simp only [Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero]
  have hre : (G i i).re ≤ 1 := by
    calc
      (G i i).re ≤ ‖G i i‖ := Complex.re_le_norm _
      _ ≤ 1 := by simpa [G] using unitary_entry_norm_le_one gauge i i
  exact mul_le_of_le_one_left (hdiagonal i) hre

/--
For a positive-semidefinite complex matrix, left multiplication by a unitary cannot increase the
real trace.

Project Koios declaration ID: `MATH-MATRIX-PROCRUSTES-LEM-005`.
-/
lemma re_trace_unitary_mul_posSemidef_le_trace
    (gauge : Matrix.unitaryGroup n ℂ) (positive : Matrix n n ℂ)
    (hpositive : positive.PosSemidef) :
    (Matrix.trace ((gauge : Matrix n n ℂ) * positive)).re ≤
      (Matrix.trace positive).re := by
  let eigenvectorUnitary : Matrix.unitaryGroup n ℂ :=
    hpositive.isHermitian.eigenvectorUnitary
  let conjugatedGauge : Matrix.unitaryGroup n ℂ :=
    eigenvectorUnitary⁻¹ * gauge * eigenvectorUnitary
  let eigenvalue : n → ℝ := hpositive.isHermitian.eigenvalues
  have heigenvalue : 0 ≤ eigenvalue := fun i => hpositive.eigenvalues_nonneg i
  have hconjugatedGauge : (conjugatedGauge : Matrix n n ℂ) =
      (eigenvectorUnitary : Matrix n n ℂ)ᴴ * (gauge : Matrix n n ℂ) *
        (eigenvectorUnitary : Matrix n n ℂ) := by
    simp [conjugatedGauge, Matrix.star_eq_conjTranspose]
  have hleft :
      Matrix.trace ((gauge : Matrix n n ℂ) * positive) =
        Matrix.trace ((conjugatedGauge : Matrix n n ℂ) *
          Matrix.diagonal (fun i => (eigenvalue i : ℂ))) := by
    rw [hpositive.isHermitian.spectral_theorem, Unitary.conjStarAlgAut_apply]
    rw [hconjugatedGauge]
    change Matrix.trace
        ((gauge : Matrix n n ℂ) * ((eigenvectorUnitary : Matrix n n ℂ) *
          Matrix.diagonal (fun i => (eigenvalue i : ℂ)) *
            (eigenvectorUnitary : Matrix n n ℂ)ᴴ)) =
      Matrix.trace (((eigenvectorUnitary : Matrix n n ℂ)ᴴ *
        (gauge : Matrix n n ℂ) * (eigenvectorUnitary : Matrix n n ℂ)) *
          Matrix.diagonal (fun i => (eigenvalue i : ℂ)))
    simpa only [Matrix.mul_assoc] using
      (Matrix.trace_mul_cycle
        ((gauge : Matrix n n ℂ) * (eigenvectorUnitary : Matrix n n ℂ))
        (Matrix.diagonal (fun i => (eigenvalue i : ℂ)))
        (eigenvectorUnitary : Matrix n n ℂ)ᴴ)
  have hright : (Matrix.trace positive).re = ∑ i, eigenvalue i := by
    rw [hpositive.isHermitian.trace_eq_sum_eigenvalues, Complex.re_sum]
    simp [eigenvalue]
  rw [hleft, hright]
  exact re_trace_unitary_mul_diagonal_le conjugatedGauge eigenvalue heigenvalue

/--
The real trace of a unitary times a positive-semidefinite matrix is at least the negative trace.

Project Koios declaration ID: `MATH-MATRIX-PROCRUSTES-LEM-006`.
-/
lemma neg_trace_le_re_trace_unitary_mul_posSemidef
    (gauge : Matrix.unitaryGroup n ℂ) (positive : Matrix n n ℂ)
    (hpositive : positive.PosSemidef) :
    -(Matrix.trace positive).re ≤
      (Matrix.trace ((gauge : Matrix n n ℂ) * positive)).re := by
  have hbound := re_trace_unitary_mul_posSemidef_le_trace (-gauge) positive hpositive
  change (Matrix.trace ((-(gauge : Matrix n n ℂ)) * positive)).re ≤
    (Matrix.trace positive).re at hbound
  rw [neg_mul, Matrix.trace_neg, Complex.neg_re] at hbound
  linarith

omit [DecidableEq n] in
/--
Squared Frobenius power expands by real trace polarization under subtraction.

Project Koios declaration ID: `MATH-MATRIX-PROCRUSTES-LEM-007`.
-/
lemma frobeniusPower_sub (left right : Matrix m n ℂ) :
    frobeniusPower (left - right) =
      frobeniusPower left + frobeniusPower right -
        2 * (Matrix.trace (leftᴴ * right)).re := by
  simp only [frobeniusPower, Matrix.conjTranspose_sub, Matrix.sub_mul, Matrix.mul_sub,
    Matrix.trace_sub, Complex.sub_re]
  have hcross : (rightᴴ * left).trace.re = (leftᴴ * right).trace.re := by
    have h : (leftᴴ * right)ᴴ = rightᴴ * left := by simp
    rw [← h, Matrix.trace_conjTranspose]
    simp
  rw [hcross]
  ring

/--
Right multiplication by a unitary preserves squared Frobenius power.

Project Koios declaration ID: `MATH-MATRIX-PROCRUSTES-LEM-008`.
-/
lemma frobeniusPower_mul_unitary
    (matrix : Matrix m n ℂ) (gauge : Matrix.unitaryGroup n ℂ) :
    frobeniusPower (matrix * (gauge : Matrix n n ℂ)) = frobeniusPower matrix := by
  have hunitary : (gauge : Matrix n n ℂ) * (gauge : Matrix n n ℂ)ᴴ = 1 :=
    Matrix.mem_unitaryGroup_iff.mp gauge.property
  rw [frobeniusPower, Matrix.conjTranspose_mul]
  calc
    ((gauge : Matrix n n ℂ)ᴴ * matrixᴴ *
      (matrix * (gauge : Matrix n n ℂ))).trace.re =
        (((gauge : Matrix n n ℂ) * (gauge : Matrix n n ℂ)ᴴ) *
          (matrixᴴ * matrix)).trace.re := by
      simpa only [Matrix.mul_assoc] using congrArg Complex.re
        (Matrix.trace_mul_cycle
          (gauge : Matrix n n ℂ)ᴴ (matrixᴴ * matrix) (gauge : Matrix n n ℂ))
    _ = frobeniusPower matrix := by rw [hunitary, Matrix.one_mul]

/-! ## B. Polar endpoints and unitary approximation -/

/--
A positive-semidefinite polar factor gives both squared right-unitary Procrustes endpoints.

Project Koios declaration ID: `MATH-MATRIX-PROCRUSTES-THM-001`.

For the exact cross factorization `candidateᴴ * reference = minimizer * positive`, every unitary
`gauge` lies between the residual at the polar unitary and the additive residual formed with that
same polar unitary. No positive-definiteness or full-rank assumption is required.

## Source

`Higham1986`, eq. (2.4). Squared right-action adaptation; independent trace proof.
-/
theorem rightUnitary_frobeniusPower_polar_endpoints
    (candidate reference : Matrix m n ℂ)
    (minimizer gauge : Matrix.unitaryGroup n ℂ)
    (positive : Matrix n n ℂ) (hpositive : positive.PosSemidef)
    (hcross : candidateᴴ * reference = (minimizer : Matrix n n ℂ) * positive) :
    frobeniusPower (candidate * (minimizer : Matrix n n ℂ) - reference) ≤
        frobeniusPower (candidate * (gauge : Matrix n n ℂ) - reference) ∧
      frobeniusPower (candidate * (gauge : Matrix n n ℂ) - reference) ≤
        frobeniusPower (candidate * (minimizer : Matrix n n ℂ) + reference) := by
  have hminimizerUnitary : (minimizer : Matrix n n ℂ)ᴴ *
      (minimizer : Matrix n n ℂ) = 1 :=
    Matrix.mem_unitaryGroup_iff'.mp minimizer.property
  have hscoreMin :
      (Matrix.trace ((minimizer : Matrix n n ℂ)ᴴ *
        (candidateᴴ * reference))).re = (Matrix.trace positive).re := by
    rw [hcross, ← Matrix.mul_assoc, hminimizerUnitary, Matrix.one_mul]
  let relativeGauge : Matrix.unitaryGroup n ℂ := gauge⁻¹ * minimizer
  have hrelativeGauge : (relativeGauge : Matrix n n ℂ) =
      (gauge : Matrix n n ℂ)ᴴ * (minimizer : Matrix n n ℂ) := by
    simp [relativeGauge, Matrix.star_eq_conjTranspose]
  have hscoreGauge :
      (Matrix.trace ((gauge : Matrix n n ℂ)ᴴ *
        (candidateᴴ * reference))).re =
        (Matrix.trace ((relativeGauge : Matrix n n ℂ) * positive)).re := by
    rw [hcross, ← Matrix.mul_assoc, ← hrelativeGauge]
  have hscoreUpper :=
    re_trace_unitary_mul_posSemidef_le_trace relativeGauge positive hpositive
  have hscoreLower :=
    neg_trace_le_re_trace_unitary_mul_posSemidef relativeGauge positive hpositive
  have hexpand (z : Matrix.unitaryGroup n ℂ) :
      frobeniusPower (candidate * (z : Matrix n n ℂ) - reference) =
        frobeniusPower candidate + frobeniusPower reference -
          2 * (Matrix.trace ((z : Matrix n n ℂ)ᴴ *
            (candidateᴴ * reference))).re := by
    rw [frobeniusPower_sub, frobeniusPower_mul_unitary]
    congr 2
    rw [Matrix.conjTranspose_mul]
    simp only [Matrix.mul_assoc]
  have hnegativeEndpoint :
      frobeniusPower (candidate * (-(minimizer : Matrix n n ℂ)) - reference) =
        frobeniusPower (candidate * (minimizer : Matrix n n ℂ) + reference) := by
    calc
      frobeniusPower (candidate * (-(minimizer : Matrix n n ℂ)) - reference) =
          frobeniusPower (-(candidate * (minimizer : Matrix n n ℂ) + reference)) := by
        congr 1
        rw [Matrix.mul_neg]
        module
      _ = frobeniusPower (candidate * (minimizer : Matrix n n ℂ) + reference) := by
        rw [frobeniusPower_eq_norm_sq, frobeniusPower_eq_norm_sq, norm_neg]
  constructor
  · rw [hexpand minimizer, hexpand gauge, hscoreMin, hscoreGauge]
    linarith
  · calc
      frobeniusPower (candidate * (gauge : Matrix n n ℂ) - reference) ≤
          frobeniusPower (candidate * (-(minimizer : Matrix n n ℂ)) - reference) := by
        rw [hexpand gauge]
        have hexpandNeg := hexpand (-minimizer)
        change
          frobeniusPower (candidate * (-(minimizer : Matrix n n ℂ)) - reference) =
            frobeniusPower candidate + frobeniusPower reference -
              2 * (Matrix.trace ((-(minimizer : Matrix n n ℂ))ᴴ *
                (candidateᴴ * reference))).re at hexpandNeg
        rw [hexpandNeg, hscoreGauge]
        have hscoreNeg :
            (Matrix.trace ((-(minimizer : Matrix n n ℂ))ᴴ *
              (candidateᴴ * reference))).re = -(Matrix.trace positive).re := by
          rw [Matrix.conjTranspose_neg, neg_mul, Matrix.trace_neg, Complex.neg_re, hscoreMin]
        rw [hscoreNeg]
        linarith
      _ = frobeniusPower (candidate * (minimizer : Matrix n n ℂ) + reference) :=
        hnegativeEndpoint

/--
The two squared Procrustes endpoint residuals equal Higham's finite singular-value sums.

Project Koios declaration ID: `MATH-MATRIX-PROCRUSTES-LEM-009`.

## Conventions and scope

With `reference = A`, `candidate = B` and `minimizer = U`, this is the two-sign formula in
Higham 1986, Theorem 2.2, eq. (2.5), DOI `10.1137/0907079`, printed p. 1162 / PDF p. 4.
The subtractive residual is written `B * U - A`, the negative of the source's `A - B * U`;
its squared Frobenius power is unchanged. The additive residual agrees by commutativity.

Native singular values are zero-indexed. Summation uses the first column-dimension entries,
including genuine zero modes and multiplicities, not a set of spectral values. No nonsingularity
or nonempty-index assumption is required. The proof expands exact trace identities; it neither
computes a numerical SVD nor selects a floating rank. This is a local proof expansion rather
than a transcription of an adjacent printed proof.
-/
lemma rightUnitary_frobeniusPower_polar_values
    (candidate reference : Matrix m n ℂ) (minimizer : Matrix.unitaryGroup n ℂ)
    (positive : Matrix n n ℂ) (hpositive : positive.PosSemidef)
    (hcross : candidateᴴ * reference = (minimizer : Matrix n n ℂ) * positive) :
    frobeniusPower (candidate * (minimizer : Matrix n n ℂ) - reference) =
        ∑ i : Fin (Fintype.card n),
          (reference.toEuclideanLin.singularValues i ^ 2 -
            2 * (candidateᴴ * reference).toEuclideanLin.singularValues i +
            candidate.toEuclideanLin.singularValues i ^ 2) ∧
      frobeniusPower (candidate * (minimizer : Matrix n n ℂ) + reference) =
        ∑ i : Fin (Fintype.card n),
          (reference.toEuclideanLin.singularValues i ^ 2 +
            2 * (candidateᴴ * reference).toEuclideanLin.singularValues i +
            candidate.toEuclideanLin.singularValues i ^ 2) := by
  have hUnitary : (minimizer : Matrix n n ℂ)ᴴ * (minimizer : Matrix n n ℂ) = 1 :=
    Matrix.mem_unitaryGroup_iff'.mp minimizer.property
  let d : RectangularPolarDecomposition (candidateᴴ * reference) :=
    { isometryFactor := minimizer
      positiveFactor := positive
      isometryFactor_orthonormal := hUnitary
      positiveFactor_posSemidef := hpositive
      factorization := hcross }
  have hTrace : positive.trace.re =
      ∑ i : Fin (Fintype.card n), (candidateᴴ * reference).toEuclideanLin.singularValues i := by
    calc
      positive.trace.re = (CFC.sqrt ((candidateᴴ * reference)ᴴ * (candidateᴴ * reference))).trace.re :=
        congrArg (fun M : Matrix n n ℂ => M.trace.re) d.positiveFactor_eq_sqrt_gram
      _ = _ := trace_sqrt_gram_re_eq_sum_singularValues _
  have hScore : ((candidate * (minimizer : Matrix n n ℂ))ᴴ * reference).trace.re =
      positive.trace.re := by
    rw [Matrix.conjTranspose_mul, Matrix.mul_assoc, hcross, ← Matrix.mul_assoc,
      hUnitary, Matrix.one_mul]
  have hMinus := frobeniusPower_sub (candidate * (minimizer : Matrix n n ℂ)) reference
  rw [frobeniusPower_mul_unitary, hScore, hTrace] at hMinus
  have hNeg : frobeniusPower (-reference) = frobeniusPower reference := by
    rw [frobeniusPower_eq_norm_sq, frobeniusPower_eq_norm_sq, norm_neg]
  have hPlus := frobeniusPower_sub (candidate * (minimizer : Matrix n n ℂ)) (-reference)
  rw [sub_neg_eq_add, frobeniusPower_mul_unitary, hNeg, Matrix.mul_neg,
    Matrix.trace_neg, Complex.neg_re, hScore, hTrace] at hPlus
  have hCandidate : frobeniusPower candidate =
      ∑ i : Fin (Fintype.card n), candidate.toEuclideanLin.singularValues i ^ 2 :=
    trace_gram_re_eq_sum_sq_singularValues candidate
  have hReference : frobeniusPower reference =
      ∑ i : Fin (Fintype.card n), reference.toEuclideanLin.singularValues i ^ 2 :=
    trace_gram_re_eq_sum_sq_singularValues reference
  rw [hCandidate, hReference] at hMinus hPlus
  constructor
  · simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
    linarith
  · simp only [Finset.sum_add_distrib, ← Finset.mul_sum]
    linarith

/-- Specializing the exact endpoint values to the identity gives the two shifted-square sums. -/
private lemma polar_unitary_frobeniusPower_values (A : Matrix n n ℂ)
    (U : Matrix.unitaryGroup n ℂ) (H : Matrix n n ℂ) (hH : H.PosSemidef)
    (hA : A = (U : Matrix n n ℂ) * H) :
    frobeniusPower (A - (U : Matrix n n ℂ)) =
        ∑ i : Fin (Fintype.card n), (A.toEuclideanLin.singularValues i - 1) ^ 2 ∧
      frobeniusPower (A + (U : Matrix n n ℂ)) =
        ∑ i : Fin (Fintype.card n), (A.toEuclideanLin.singularValues i + 1) ^ 2 := by
  have hI : (∑ i : Fin (Fintype.card n),
      (1 : Matrix n n ℂ).toEuclideanLin.singularValues i ^ 2) =
      ∑ _ : Fin (Fintype.card n), (1 : ℝ) := by
    calc
      _ = ((1 : Matrix n n ℂ)ᴴ * 1).trace.re :=
        (trace_gram_re_eq_sum_sq_singularValues _).symm
      _ = _ := by simp
  have h := rightUnitary_frobeniusPower_polar_values (1 : Matrix n n ℂ) A U H hH
    (by simpa using hA)
  simp only [Matrix.conjTranspose_one, Matrix.one_mul] at h
  constructor
  · calc
      frobeniusPower (A - (U : Matrix n n ℂ)) =
          frobeniusPower ((U : Matrix n n ℂ) - A) := by
        rw [frobeniusPower_eq_norm_sq, frobeniusPower_eq_norm_sq, norm_sub_rev]
      _ = _ := h.1
      _ = _ := by
        simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
        rw [hI]
        simp only [sub_sq, mul_one, one_pow, Finset.sum_add_distrib,
          Finset.sum_sub_distrib, ← Finset.mul_sum]
  · calc
      frobeniusPower (A + (U : Matrix n n ℂ)) =
          frobeniusPower ((U : Matrix n n ℂ) + A) := by rw [add_comm]
      _ = _ := h.2
      _ = _ := by
        simp only [Finset.sum_add_distrib, ← Finset.mul_sum]
        rw [hI]
        simp only [add_sq, mul_one, one_pow, Finset.sum_add_distrib, ← Finset.mul_sum]

/--
The polar unitary is a nearest unitary in Frobenius norm, and its negative is a farthest one.

Project Koios declaration ID: `MATH-MATRIX-PROCRUSTES-THM-002`.

## Mathematical scope and conventions

The full chain includes the exact endpoint distances from the finite native singular-value sums
of `(sigma - 1)^2` and `(sigma + 1)^2`. The norm is Mathlib's scoped Frobenius norm, not its default
matrix norm. No nonsingularity or nonempty-index hypothesis is needed, and no uniqueness of an
extremizer is asserted. The input and competitors are square; rectangular isometries and other
unitarily invariant norms are not covered by this declaration.

## Source

`Higham1986`, Corollary 2.3, DOI `10.1137/0907079`, printed p. 1162 / inspected PDF p. 4.
This is the explicit `B = I` specialization of the already checked Theorem 2.2 bounds and values,
with nonnegative square roots recovering the source's unsquared Frobenius chain. Higham's separate
attribution to Fan and Hoffman and his following tall-matrix remark are not additional formal claims.
-/
theorem frobenius_polar_unitary_extrema (A : Matrix n n ℂ)
    (U Z : Matrix.unitaryGroup n ℂ) (H : Matrix n n ℂ) (hH : H.PosSemidef)
    (hA : A = (U : Matrix n n ℂ) * H) :
    Real.sqrt (∑ i : Fin (Fintype.card n), (A.toEuclideanLin.singularValues i - 1) ^ 2) =
        ‖A - (U : Matrix n n ℂ)‖ ∧
      ‖A - (U : Matrix n n ℂ)‖ ≤ ‖A - (Z : Matrix n n ℂ)‖ ∧
      ‖A - (Z : Matrix n n ℂ)‖ ≤ ‖A + (U : Matrix n n ℂ)‖ ∧
      ‖A + (U : Matrix n n ℂ)‖ =
        Real.sqrt (∑ i : Fin (Fintype.card n), (A.toEuclideanLin.singularValues i + 1) ^ 2) := by
  have hValues := polar_unitary_frobeniusPower_values A U H hH hA
  have hBounds := rightUnitary_frobeniusPower_polar_endpoints (1 : Matrix n n ℂ) A U Z H hH
    (by simpa using hA)
  simp only [Matrix.one_mul] at hBounds
  have hLower : ‖A - (U : Matrix n n ℂ)‖ ^ 2 ≤ ‖A - (Z : Matrix n n ℂ)‖ ^ 2 := by
    calc
      _ = frobeniusPower ((U : Matrix n n ℂ) - A) := by
        rw [frobeniusPower_eq_norm_sq, norm_sub_rev]
      _ ≤ _ := hBounds.1
      _ = _ := by rw [frobeniusPower_eq_norm_sq, norm_sub_rev]
  have hUpper : ‖A - (Z : Matrix n n ℂ)‖ ^ 2 ≤ ‖A + (U : Matrix n n ℂ)‖ ^ 2 := by
    calc
      _ = frobeniusPower ((Z : Matrix n n ℂ) - A) := by
        rw [frobeniusPower_eq_norm_sq, norm_sub_rev]
      _ ≤ _ := hBounds.2
      _ = _ := by rw [frobeniusPower_eq_norm_sq, add_comm (U : Matrix n n ℂ) A]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← hValues.1, frobeniusPower_eq_norm_sq, Real.sqrt_sq (norm_nonneg _)]
  · nlinarith [norm_nonneg (A - (U : Matrix n n ℂ)), norm_nonneg (A - (Z : Matrix n n ℂ))]
  · nlinarith [norm_nonneg (A - (Z : Matrix n n ℂ)), norm_nonneg (A + (U : Matrix n n ℂ))]
  · rw [← hValues.2, frobeniusPower_eq_norm_sq, Real.sqrt_sq (norm_nonneg _)]

/-!
## C. Proof schematic

```mermaid
flowchart TD
  Cross["Unitary minimizer and exact cross factorization<br/>candidateᴴ * reference = minimizer * positive"]
  Cross --> Relative[Relative unitary gauge⁻¹ * minimizer]
  Positive[positive is positive semidefinite] --> Trace[Two-sided real-trace bound]
  Relative --> Trace
  Trace --> Score[Bounds on the competing trace score]
  Frobenius[Squared Frobenius polarization] --> Endpoints[Lower and upper residual endpoints]
  Score --> Endpoints
  Gram["MATH-MATRIX-SINGULAR-LEM-002<br/>Gram trace = sum sigma squared"] --> Values["MATH-MATRIX-PROCRUSTES-LEM-009<br/>exact two-sign endpoint values, eq. 2.5"]
  Root["MATH-MATRIX-POLAR-LEM-005<br/>positive is the canonical Gram root"] --> Sum["MATH-MATRIX-SINGULAR-LEM-003<br/>trace positive = sum cross singular values"]
  Cross --> Root
  Positive --> Root
  Sum --> Values
  Cross --> Sum
  Frobenius --> Values
  Identity["Square specialization: candidate is I<br/>sum identity singular squares = card n"] --> Extrema["MATH-MATRIX-PROCRUSTES-THM-002<br/>nearest U and farthest -U in Frobenius norm<br/>explicit shifted-square distances"]
  Endpoints --> Extrema
  Values --> Extrema
  Roots["Nonnegative norms and real square roots<br/>recover the unsquared source chain"] --> Extrema
```
-/

end ProjectKoios.Matrix
