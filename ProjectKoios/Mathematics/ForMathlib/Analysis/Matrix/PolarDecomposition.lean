/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.InnerProductSpace.SingularValues
public import Mathlib.Analysis.Matrix.Order

import ProjectKoios.Mathematics.ForMathlib.Analysis.InnerProductSpace.PiL2
import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.SingularValues

/-!
# Thin rectangular polar decomposition over the complex numbers

A complex matrix with at least as many rows as columns factors as an isometric rectangular
matrix times a positive-semidefinite square matrix.

## i. Overview

For `A : Matrix m n ℂ`, the source-side condition $m \ge n$ is represented by
`Fintype.card n ≤ Fintype.card m`. A `RectangularPolarDecomposition A` consists of an `m × n`
factor `U` with orthonormal columns, a positive-semidefinite `n × n` factor `H`, and the exact
equation `A = U * H`.

The construction diagonalizes the Gram matrix `Aᴴ * A`. Its nonnegative eigenvalues are
square-rooted to form `H`. The nonzero transformed columns of `A` are normalized, extended to an
orthonormal family in the row space, and rotated back to form `U`. This proves existence even when
`A` is rank deficient, without assuming a pseudoinverse or polar-decomposition API.

This is the thin-SVD proof in expanded spectral form. In the later Golub–Van Loan fourth-edition
proof, a real thin SVD $A = U_A \Sigma_A V_A^{\mathsf T}$ gives polar factors
$U_A V_A^{\mathsf T}$ and $V_A \Sigma_A V_A^{\mathsf T}$. Here the eigenvector unitary `Q` of
`Aᴴ * A` plays the role of $V_A$, the square roots of the Gram eigenvalues form $\Sigma_A$, and
the normalized transformed columns, extended in the zero-singular-value directions, play the role
of $U_A$. Thus `isometryFactor` and `positiveFactor` have the same SVD-shaped construction over
$\mathbb C$, although Lean reconstructs the singular-vector data instead of invoking an SVD
theorem.

The positive factor is always unique because it is the unique nonnegative square root of `Aᴴ * A`.
Under the explicit hypothesis that `A.mulVec` is injective, the finite-dimensional full-column-rank
condition, the positive factor is positive definite and the isometric factor is unique.

For square matrices, the eigenvalue set of `H` equals the singular-value sets of `H` and `A`.
Singular values use Mathlib's native linear-map API on the Euclidean realization, restricted to
`Fin (Fintype.card n)` so that trailing zero padding does not introduce an extra spectral value.
This is a set equality, not an ordering or multiplicity assertion. For a nonempty square matrix
with injective `A.mulVec`, native singular-value ordering then identifies both extreme values and
proves the finite condition-number identity from Higham's ratio formula. Both smallest singular
values are proved positive; no singular or zero-dimensional condition-number convention is added.

For every square polar witness, normality of `A` is equivalent to commutation of `U` and `H`.
The square isometric factor is unitary. Its conjugate `U * H * Uᴴ` is nonnegative, and equality
of its square with `H * H` is equivalent to equality of the two nonnegative factors. This identifies
normality with conjugation invariance of `H`, hence with commutation, including singular and
empty-index matrices without cancellation of `H`.

The intended promotion target is Mathlib `Analysis/Matrix/PolarDecomposition.lean`, namespace
`Matrix`. The outside consumer is `ProjectKoios.BandGauge.Alignment.UnitaryProcrustes`, where the
square cross matrix receives a constructed polar witness. This module proves exact algebra only; it
does not select a numerical algorithm or validate computed factors.

## ii. Key results

- `RectangularPolarDecomposition`: data and exact laws for a thin complex polar decomposition.
- `RectangularPolarDecomposition.positiveFactor_unique`: unconditional positive-factor
  uniqueness.
- `RectangularPolarDecomposition.positiveFactor_eq_sqrt_gram`: identification with the canonical
  positive-semidefinite square root of the Gram matrix.
- `RectangularPolarDecomposition.positiveFactor_spectral_sets`: the square positive factor has
  the eigenvalue and singular-value sets in Higham's Lemma 2.1(ii).
- `RectangularPolarDecomposition.positiveFactor_conditionNumber_eq`: equality of the finite
  extreme-singular-value ratios, with both denominators positive in the nonsingular nonempty case.
- `RectangularPolarDecomposition.isStarNormal_iff_commute`: a square matrix is normal exactly
  when its polar factors commute, without a nonsingularity or nonempty-index hypothesis.
- `RectangularPolarDecomposition.positiveFactor_posDef_of_mulVec_injective`: positive
  definiteness under full column rank.
- `RectangularPolarDecomposition.isometryFactor_unique_of_mulVec_injective`: isometric-factor
  uniqueness under full column rank.
- `exists_rectangularPolarDecomposition`: existence and the combined Higham uniqueness clauses.

## iii. Table of contents

- A. Polar-decomposition data
- B. Existence and uniqueness
- C. Proof schematic

## iv. References

- `Higham1986`, Theorem 1.1, p. 1160; Lemma 2.1(i)–(iv), p. 1161.
- Gene H. Golub and Charles F. Van Loan, *Matrix Computations*, 4th ed., 2013, §9.4.3,
  Theorem 9.4.1, printed p. 540. This later edition gives real rectangular existence by a thin-SVD
  proof; it does not verify the first-edition pages cited by Higham.
- Pinned Mathlib: Hermitian spectral decomposition, positive-semidefinite Gram matrices,
  continuous-functional-calculus square-root uniqueness, and orthonormal-basis extension.

## A. Polar-decomposition data
-/

public section
noncomputable section

open scoped ComplexConjugate ComplexOrder Matrix MatrixOrder
open Matrix

namespace ProjectKoios.Matrix

variable {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n]

/--
An exact thin polar decomposition of a complex rectangular matrix.

Project Koios declaration ID: `MATH-MATRIX-POLAR-DEF-001`.

The `isometryFactor` has the same dimensions as `A`; the equation `Uᴴ * U = 1` says that its
columns are orthonormal. The `positiveFactor` is square on the column index and positive
semidefinite. The structure records exact algebraic data, not a numerical computation.
-/
structure RectangularPolarDecomposition (A : Matrix m n ℂ) where
  /-- The rectangular factor `U`, whose columns are orthonormal. -/
  isometryFactor : Matrix m n ℂ
  /-- The square nonnegative factor `H` acting on the column index. -/
  positiveFactor : Matrix n n ℂ
  /-- The column-orthonormality equation `UᴴU = I`. -/
  isometryFactor_orthonormal : isometryFactorᴴ * isometryFactor = 1
  /-- Positivity of the square factor `H`. -/
  positiveFactor_posSemidef : positiveFactor.PosSemidef
  /-- The exact polar factorization `A = UH`. -/
  factorization : A = isometryFactor * positiveFactor

namespace RectangularPolarDecomposition

/--
The Gram matrix of a rectangular polar decomposition is the square of its positive factor.

Project Koios declaration ID: `MATH-MATRIX-POLAR-LEM-001`.

This identity supplies the bridge from an arbitrary polar witness to the canonical
positive-semidefinite square root of `Aᴴ * A`.
-/
lemma gram_eq_positiveFactor_sq {A : Matrix m n ℂ}
    (decomposition : RectangularPolarDecomposition A) :
    Aᴴ * A = decomposition.positiveFactor * decomposition.positiveFactor := by
  calc
    Aᴴ * A = (decomposition.isometryFactor * decomposition.positiveFactor)ᴴ *
        (decomposition.isometryFactor * decomposition.positiveFactor) :=
      congrArg (fun X : Matrix m n ℂ => Xᴴ * X) decomposition.factorization
    _ = decomposition.positiveFactor * decomposition.positiveFactor := by
      rw [Matrix.conjTranspose_mul,
        decomposition.positiveFactor_posSemidef.isHermitian.eq]
      simp only [Matrix.mul_assoc]
      rw [← Matrix.mul_assoc decomposition.isometryFactorᴴ decomposition.isometryFactor
          decomposition.positiveFactor,
        decomposition.isometryFactor_orthonormal]
      simp

/--
Two rectangular polar decompositions of the same matrix have the same positive factor.

Project Koios declaration ID: `MATH-MATRIX-POLAR-LEM-002`.

No rank hypothesis is needed: both positive factors are nonnegative square roots of the same Gram
matrix.
-/
lemma positiveFactor_unique {A : Matrix m n ℂ}
    (left right : RectangularPolarDecomposition A) :
    left.positiveFactor = right.positiveFactor := by
  apply (CFC.mul_self_eq_mul_self_iff left.positiveFactor right.positiveFactor
    left.positiveFactor_posSemidef.nonneg right.positiveFactor_posSemidef.nonneg).mp
  rw [← left.gram_eq_positiveFactor_sq, ← right.gram_eq_positiveFactor_sq]

/--
Full column rank makes the positive factor of a rectangular polar decomposition positive definite.

Project Koios declaration ID: `MATH-MATRIX-POLAR-LEM-003`.

The hypothesis that `A.mulVec` is injective is the finite-dimensional full-column-rank condition.
-/
lemma positiveFactor_posDef_of_mulVec_injective {A : Matrix m n ℂ}
    (decomposition : RectangularPolarDecomposition A)
    (hA : Function.Injective A.mulVec) :
    decomposition.positiveFactor.PosDef := by
  have hGram : (Aᴴ * A).PosDef := Matrix.PosDef.conjTranspose_mul_self A hA
  have hSquareUnit :
      IsUnit (decomposition.positiveFactor * decomposition.positiveFactor) := by
    rw [← decomposition.gram_eq_positiveFactor_sq]
    exact hGram.isUnit
  have hFactorUnit : IsUnit decomposition.positiveFactor :=
    (IsUnit.mul_iff.mp hSquareUnit).1
  exact decomposition.positiveFactor_posSemidef.posDef_iff_isUnit.mpr hFactorUnit

/--
Full column rank makes the isometric factors of two rectangular polar decompositions equal.

Project Koios declaration ID: `MATH-MATRIX-POLAR-LEM-004`.

The proof first identifies the positive factors and then cancels the resulting positive-definite
factor on the right.
-/
lemma isometryFactor_unique_of_mulVec_injective {A : Matrix m n ℂ}
    (left right : RectangularPolarDecomposition A)
    (hA : Function.Injective A.mulVec) :
    left.isometryFactor = right.isometryFactor := by
  have hPositive := left.positiveFactor_posDef_of_mulVec_injective hA
  have hH : right.positiveFactor = left.positiveFactor := right.positiveFactor_unique left
  let _ := hPositive.isUnit.invertible
  apply Matrix.mul_left_injective_of_invertible left.positiveFactor
  change left.isometryFactor * left.positiveFactor =
    right.isometryFactor * left.positiveFactor
  calc
    left.isometryFactor * left.positiveFactor = A := left.factorization.symm
    _ = right.isometryFactor * right.positiveFactor := right.factorization
    _ = right.isometryFactor * left.positiveFactor := by rw [hH]

/--
The positive polar factor is the canonical positive-semidefinite square root of the Gram matrix.

Project Koios declaration ID: `MATH-MATRIX-POLAR-LEM-005`.

## Source

`Higham1986`, Lemma 2.1(1), p. 1161. Higham states the square case; this lemma records the same
identity for a supplied thin rectangular polar decomposition. It uses the exact Gram-square identity
and Mathlib's continuous-functional-calculus square-root uniqueness.
-/
lemma positiveFactor_eq_sqrt_gram {A : Matrix m n ℂ}
    (decomposition : RectangularPolarDecomposition A) :
    decomposition.positiveFactor = CFC.sqrt (Aᴴ * A) := by
  symm
  apply (CFC.sqrt_eq_iff (Aᴴ * A) decomposition.positiveFactor
    (Matrix.posSemidef_conjTranspose_mul_self A).nonneg
    decomposition.positiveFactor_posSemidef.nonneg).2
  exact decomposition.gram_eq_positiveFactor_sq.symm

/-- The Gram square root has exactly the singular-value set before native trailing zero padding. -/
private lemma spectrum_sqrt_gram_eq_range_singularValues (A : Matrix n n ℂ) :
    spectrum ℝ (CFC.sqrt (Aᴴ * A)) =
      Set.range (fun i : Fin (Fintype.card n) => A.toEuclideanLin.singularValues i) := by
  have hGram := Matrix.posSemidef_conjTranspose_mul_self A
  have hRange : Set.range hGram.isHermitian.eigenvalues =
      Set.range hGram.isHermitian.eigenvalues₀ :=
    (Fintype.equivOfCardEq (Fintype.card_fin _)).symm.surjective.range_comp _
  calc
    spectrum ℝ (CFC.sqrt (Aᴴ * A)) = Real.sqrt '' spectrum ℝ (Aᴴ * A) := by
      rw [CFC.sqrt_eq_real_sqrt _ hGram.nonneg, cfcₙ_eq_cfc (hf0 := Real.sqrt_zero)]
      exact cfc_map_spectrum _ _ hGram.isHermitian.isSelfAdjoint
    _ = Real.sqrt '' Set.range hGram.isHermitian.eigenvalues₀ := by
      rw [hGram.isHermitian.spectrum_real_eq_range_eigenvalues, hRange]
    _ = Set.range (fun i => Real.sqrt (hGram.isHermitian.eigenvalues₀ i)) :=
      (Set.range_comp _ _).symm
    _ = Set.range (fun i : Fin (Fintype.card n) => A.toEuclideanLin.singularValues i) := by
      congr 1
      funext i
      exact (singularValues_eq_sqrt_gram_eigenvalues₀ A i).symm

/--
The eigenvalue set of a square positive polar factor equals its and the input's singular-value sets.

Project Koios declaration ID: `MATH-MATRIX-POLAR-LEM-006`.

## Conventions

The source uses sets. The first range therefore forgets eigenvalue ordering and multiplicity.
The singular-value ranges use the first `Fintype.card n` entries of Mathlib's native sequence:
zeros belonging to a singular matrix are retained, but padding beyond the matrix dimension is not.
No nonsingularity or nonempty-index hypothesis is imposed, and no eigenvalue identity for `A` is
asserted.

## Source

`Higham1986`, Lemma 2.1(ii), printed p. 1161 / inspected PDF p. 3. This keeps the printed square
matrix and set-equality scope, using continuous-functional-calculus spectral mapping and the
existing exact Gram identities rather than introducing a separate singular-value definition.
-/
lemma positiveFactor_spectral_sets {A : Matrix n n ℂ}
    (decomposition : RectangularPolarDecomposition A) :
    Set.range decomposition.positiveFactor_posSemidef.isHermitian.eigenvalues =
      Set.range (fun i : Fin (Fintype.card n) =>
        decomposition.positiveFactor.toEuclideanLin.singularValues i) ∧
    Set.range (fun i : Fin (Fintype.card n) =>
        decomposition.positiveFactor.toEuclideanLin.singularValues i) =
      Set.range (fun i : Fin (Fintype.card n) => A.toEuclideanLin.singularValues i) := by
  have hGram : decomposition.positiveFactorᴴ * decomposition.positiveFactor = Aᴴ * A := by
    rw [decomposition.positiveFactor_posSemidef.isHermitian.eq,
      decomposition.gram_eq_positiveFactor_sq]
  have hSingular :
      Set.range (fun i : Fin (Fintype.card n) =>
          decomposition.positiveFactor.toEuclideanLin.singularValues i) =
        Set.range (fun i : Fin (Fintype.card n) => A.toEuclideanLin.singularValues i) := by
    rw [← spectrum_sqrt_gram_eq_range_singularValues decomposition.positiveFactor, hGram,
      spectrum_sqrt_gram_eq_range_singularValues A]
  refine ⟨?_, hSingular⟩
  rw [← decomposition.positiveFactor_posSemidef.isHermitian.spectrum_real_eq_range_eigenvalues]
  calc
    spectrum ℝ decomposition.positiveFactor = spectrum ℝ (CFC.sqrt (Aᴴ * A)) :=
      congrArg (spectrum ℝ) decomposition.positiveFactor_eq_sqrt_gram
    _ = _ := (spectrum_sqrt_gram_eq_range_singularValues A).trans hSingular.symm

/-- Equal finite ranges of decreasing sequences have the same largest and smallest entries. -/
private lemma antitone_endpoints_eq_of_range_eq {r : ℕ} (hr : 0 < r)
    (f g : ℕ → ℝ) (hf : Antitone f) (hg : Antitone g)
    (hRange : Set.range (fun i : Fin r => f i) = Set.range (fun i : Fin r => g i)) :
    f 0 = g 0 ∧ f (r - 1) = g (r - 1) := by
  have hMaxF : IsGreatest (Set.range (fun i : Fin r => f i)) (f 0) := by
    refine ⟨⟨⟨0, hr⟩, rfl⟩, ?_⟩
    rintro _ ⟨i, rfl⟩
    exact hf (Nat.zero_le i.val)
  have hMaxG : IsGreatest (Set.range (fun i : Fin r => g i)) (g 0) := by
    refine ⟨⟨⟨0, hr⟩, rfl⟩, ?_⟩
    rintro _ ⟨i, rfl⟩
    exact hg (Nat.zero_le i.val)
  have hMinF : IsLeast (Set.range (fun i : Fin r => f i)) (f (r - 1)) := by
    refine ⟨⟨⟨r - 1, Nat.sub_lt hr Nat.zero_lt_one⟩, rfl⟩, ?_⟩
    rintro _ ⟨i, rfl⟩
    exact hf (Nat.le_pred_of_lt i.isLt)
  have hMinG : IsLeast (Set.range (fun i : Fin r => g i)) (g (r - 1)) := by
    refine ⟨⟨⟨r - 1, Nat.sub_lt hr Nat.zero_lt_one⟩, rfl⟩, ?_⟩
    rintro _ ⟨i, rfl⟩
    exact hg (Nat.le_pred_of_lt i.isLt)
  exact ⟨(hRange ▸ hMaxF).unique hMaxG, (hRange ▸ hMinF).unique hMinG⟩

/--
The positive polar factor preserves the finite 2-norm condition number of a nonsingular square matrix.

Project Koios declaration ID: `MATH-MATRIX-POLAR-LEM-007`.

## Assumptions and conventions

Nonempty `n` makes the largest and smallest matrix singular values exist. Injectivity of `A.mulVec`
is the finite-dimensional nonsingularity hypothesis. The conclusion proves that both smallest
singular values are positive before identifying the extreme-value ratios. Native singular values
are decreasing and zero-indexed, so the two matrix endpoints occur at `0` and `Fintype.card n - 1`,
not at the end of their infinite zero padding.

## Source

`Higham1986`, Lemma 2.1(iii), printed p. 1161 / inspected PDF p. 3. This covers the finite,
nonsingular, positive-dimensional regime of Higham's displayed singular-value definition of
`κ₂`. It does not give an extended-infinite value for singular matrices, an empty-dimensional
convention, an inverse/operator-norm characterization, or a quantitative bound on conditioning.
-/
lemma positiveFactor_conditionNumber_eq [Nonempty n] {A : Matrix n n ℂ}
    (decomposition : RectangularPolarDecomposition A) (hA : Function.Injective A.mulVec) :
    0 < A.toEuclideanLin.singularValues (Fintype.card n - 1) ∧
    0 < decomposition.positiveFactor.toEuclideanLin.singularValues (Fintype.card n - 1) ∧
    decomposition.positiveFactor.toEuclideanLin.singularValues 0 /
        decomposition.positiveFactor.toEuclideanLin.singularValues (Fintype.card n - 1) =
      A.toEuclideanLin.singularValues 0 /
        A.toEuclideanLin.singularValues (Fintype.card n - 1) := by
  have hCard : 0 < Fintype.card n := Fintype.card_pos
  have hInjective : Function.Injective A.toEuclideanLin := by
    intro x y hxy
    apply WithLp.ofLp_injective
    apply hA
    simpa only [Matrix.toLpLin_apply, WithLp.ofLp_toLp] using congrArg WithLp.ofLp hxy
  have hPositive := (LinearMap.injective_iff_forall_lt_finrank_singularValues_pos _).mp
    hInjective (Fintype.card n - 1) (by simpa using Nat.sub_lt hCard Nat.zero_lt_one)
  have hEnds := antitone_endpoints_eq_of_range_eq hCard
    decomposition.positiveFactor.toEuclideanLin.singularValues A.toEuclideanLin.singularValues
    decomposition.positiveFactor.toEuclideanLin.singularValues_antitone
    A.toEuclideanLin.singularValues_antitone decomposition.positiveFactor_spectral_sets.2
  refine ⟨hPositive, ?_, ?_⟩
  · rwa [hEnds.2]
  · rw [hEnds.1, hEnds.2]

/--
A square matrix is normal exactly when its positive and unitary polar factors commute.

Project Koios declaration ID: `MATH-MATRIX-POLAR-LEM-008`.

## Assumptions and scope

The supplied square polar witness makes the isometric factor unitary. No injectivity, positive
lower singular-value bound or nonempty-index hypothesis is needed. In particular, the positive
factor need not be invertible and is not cancelled in the proof. Normality uses Mathlib's native
`IsStarNormal`, meaning `Aᴴ * A = A * Aᴴ`; `Commute` means `U * H = H * U`.

## Source

`Higham1986`, Lemma 2.1(iv), DOI `10.1137/0907079`, printed p. 1161 / inspected PDF p. 3.
Higham refers the proof to reference [13], p. 276; that referenced proof is not inspected here.
This is a locally derived proof of the printed square-complex proposition, using uniqueness of
nonnegative square roots and native unitary conjugation. The complete argument is in the existing
`MATH-MATRIX-POLAR-THM-001-rectangular-polar-decomposition.tex` companion.
-/
lemma isStarNormal_iff_commute {A : Matrix n n ℂ}
    (decomposition : RectangularPolarDecomposition A) :
    IsStarNormal A ↔ Commute decomposition.isometryFactor decomposition.positiveFactor := by
  let U := decomposition.isometryFactor
  let H := decomposition.positiveFactor
  have hU : Uᴴ * U = 1 := decomposition.isometryFactor_orthonormal
  have hUnitary : U ∈ Matrix.unitaryGroup n ℂ := Matrix.mem_unitaryGroup_iff'.mpr hU
  have hHermitian : Hᴴ = H := decomposition.positiveFactor_posSemidef.isHermitian.eq
  have hConj : (U * H * Uᴴ).PosSemidef :=
    decomposition.positiveFactor_posSemidef.mul_mul_conjTranspose_same U
  have hSquare : (U * H * Uᴴ) * (U * H * Uᴴ) = U * (H * H) * Uᴴ := by
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc Uᴴ U (H * Uᴴ), hU, Matrix.one_mul]
  have hRightGram : A * Aᴴ = U * (H * H) * Uᴴ := by
    rw [decomposition.factorization, Matrix.conjTranspose_mul, hHermitian]
    simp only [U, H, Matrix.mul_assoc]
  rw [isStarNormal_iff, commute_iff_eq]
  change Aᴴ * A = A * Aᴴ ↔ Commute U H
  rw [decomposition.gram_eq_positiveFactor_sq, hRightGram, ← hSquare]
  rw [CFC.mul_self_eq_mul_self_iff H (U * H * Uᴴ)
    decomposition.positiveFactor_posSemidef.nonneg hConj.nonneg]
  exact eq_comm.trans (commute_unitary_iff_star_right_conjugate hUnitary).symm

end RectangularPolarDecomposition

/-! ## B. Existence and uniqueness -/

/-- The Euclidean inner product of two matrix columns is the corresponding Gram entry. -/
private lemma inner_toLp_col_eq_conjTranspose_mul
    {row column : Type*} [Fintype row] (A : Matrix row column ℂ) (i j : column) :
    inner ℂ (WithLp.toLp 2 (A.col i) : EuclideanSpace ℂ row)
      (WithLp.toLp 2 (A.col j) : EuclideanSpace ℂ row) = (Aᴴ * A) i j := by
  rw [PiLp.inner_apply]
  simp only [Matrix.mul_apply, Matrix.conjTranspose_apply, Matrix.col_apply,
    RCLike.inner_apply', RCLike.star_def]

/--
Every thin complex matrix has a polar decomposition, with the Higham uniqueness clauses.

Project Koios declaration ID: `MATH-MATRIX-POLAR-THM-001`.

Complete proof dossier: `MATH-MATRIX-POLAR-THM-001-rectangular-polar-decomposition.tex` under
`proofs/Mathematics/ForMathlib/Analysis/Matrix/`.

This is a direct formal counterpart of Higham (1986), Theorem 1.1. Higham writes `A = UH` for an
$m \times n$ matrix with $m \ge n$, requires `U* U = I`, and states that `H` is the unique
positive-semidefinite factor. If `rank A = n`, then `H` is positive definite and `U` is unique. Lean
represents $m \ge n$ by the finite-cardinality inequality and full column rank by injectivity of
`A.mulVec`.

Higham does not print a proof beside Theorem 1.1. The spectral construction below is an independent
reader/Lean derivation consistent with the SVD formulas later printed in §2.1; it is not attributed
to Higham as a printed proof. It is also constructionally equivalent to the real thin-SVD proof in
Golub and Van Loan's fourth edition. The unitary `Q` supplies the right singular vectors,
`singularValueDiagonal` supplies the singular values, and `eigenbasisIsometry` supplies the left
singular vectors, including an explicit orthonormal extension for zero singular values. Thus the
factors have the forms $U_A V_A^\dagger$ and $V_A \Sigma_A V_A^\dagger$ without assuming a matrix
SVD theorem.

The returned conjunction separates unconditional source content from the full-rank clause. It does
not identify the construction with Higham's numerical algorithm or attach floating-point error
bounds to the exact factors.
-/
theorem exists_rectangularPolarDecomposition [DecidableEq m] (A : Matrix m n ℂ)
    (hcard : Fintype.card n ≤ Fintype.card m) :
    ∃ decomposition : RectangularPolarDecomposition A,
      (∀ other : RectangularPolarDecomposition A,
        other.positiveFactor = decomposition.positiveFactor) ∧
      (Function.Injective A.mulVec →
        decomposition.positiveFactor.PosDef ∧
        ∀ other : RectangularPolarDecomposition A,
          other.isometryFactor = decomposition.isometryFactor) := by
  -- `G = AᴴA` is the positive-semidefinite Gram matrix on the column index.
  let G : Matrix n n ℂ := Aᴴ * A
  have hG : G.PosSemidef := Matrix.posSemidef_conjTranspose_mul_self A
  -- Diagonalize `G = Q diag(λ) Qᴴ`. Positivity of `G` supplies `0 ≤ λᵢ`.
  let Q : Matrix.unitaryGroup n ℂ := hG.isHermitian.eigenvectorUnitary
  let eigenvalue : n → ℝ := hG.isHermitian.eigenvalues
  let singularValue : n → ℝ := fun i => Real.sqrt (eigenvalue i)
  let eigenvalueDiagonal : Matrix n n ℂ :=
    Matrix.diagonal (fun i => (eigenvalue i : ℂ))
  let singularValueDiagonal : Matrix n n ℂ :=
    Matrix.diagonal (fun i => (singularValue i : ℂ))
  let positiveFactor : Matrix n n ℂ :=
    (Q : Matrix n n ℂ) * singularValueDiagonal * (Q : Matrix n n ℂ)ᴴ
  let transformed : Matrix m n ℂ := A * (Q : Matrix n n ℂ)
  have heigenvalue : ∀ i, 0 ≤ eigenvalue i := fun i => hG.eigenvalues_nonneg i
  have hQunit : (Q : Matrix n n ℂ)ᴴ * (Q : Matrix n n ℂ) = 1 :=
    Matrix.mem_unitaryGroup_iff'.mp Q.property
  have hQunit' : (Q : Matrix n n ℂ) * (Q : Matrix n n ℂ)ᴴ = 1 :=
    Matrix.mem_unitaryGroup_iff.mp Q.property
  have hspectral :
      G = (Q : Matrix n n ℂ) * eigenvalueDiagonal * (Q : Matrix n n ℂ)ᴴ := by
    rw [hG.isHermitian.spectral_theorem, Unitary.conjStarAlgAut_apply]
    rfl
  -- In the eigenbasis, the transformed columns have diagonal Gram matrix `diag(λ)`.
  have hconjugatedGram :
      (Q : Matrix n n ℂ)ᴴ * G * (Q : Matrix n n ℂ) = eigenvalueDiagonal := by
    calc
      (Q : Matrix n n ℂ)ᴴ * G * (Q : Matrix n n ℂ) =
          ((Q : Matrix n n ℂ)ᴴ * (Q : Matrix n n ℂ)) * eigenvalueDiagonal *
            ((Q : Matrix n n ℂ)ᴴ * (Q : Matrix n n ℂ)) := by
              rw [hspectral]
              noncomm_ring
      _ = eigenvalueDiagonal := by rw [hQunit]; simp
  have htransformedGram : transformedᴴ * transformed = eigenvalueDiagonal := by
    calc
      transformedᴴ * transformed =
          (Q : Matrix n n ℂ)ᴴ * G * (Q : Matrix n n ℂ) := by
        change (A * (Q : Matrix n n ℂ))ᴴ * (A * (Q : Matrix n n ℂ)) = _
        rw [Matrix.conjTranspose_mul]
        simp only [G, Matrix.mul_assoc]
      _ = eigenvalueDiagonal := hconjugatedGram
  -- A transformed column with positive singular value is normalized by division by that value.
  let column : n → EuclideanSpace ℂ m := fun i =>
    WithLp.toLp 2 (transformed.col i)
  have hcolumn_inner (i j : n) :
      inner ℂ (column i) (column j) = eigenvalueDiagonal i j := by
    rw [inner_toLp_col_eq_conjTranspose_mul]
    exact congrFun (congrFun htransformedGram i) j
  let normalizedColumn : n → EuclideanSpace ℂ m := fun i =>
    ((singularValue i : ℂ)⁻¹) • column i
  let support : Set n := {i | singularValue i ≠ 0}
  have hnormalized : Orthonormal ℂ (support.domRestrict normalizedColumn) := by
    rw [orthonormal_iff_ite]
    intro i j
    simp only [Set.domRestrict_apply]
    rw [inner_smul_left, inner_smul_right, hcolumn_inner]
    by_cases hij : i = j
    · subst j
      have hsingularValueNe : singularValue (i : n) ≠ 0 := i.property
      have heigenvalueSquare :
          eigenvalue (i : n) = singularValue (i : n) ^ 2 := by
        simp [singularValue, Real.sq_sqrt (heigenvalue (i : n))]
      simp only [eigenvalueDiagonal, Matrix.diagonal_apply_eq]
      rw [heigenvalueSquare]
      simp only [ite_true]
      rw [map_inv₀, Complex.conj_ofReal]
      have hcastNe : (singularValue (i : n) : ℂ) ≠ 0 := by
        exact_mod_cast hsingularValueNe
      field_simp
      norm_cast
    · have hvalueNe : (i : n) ≠ (j : n) := fun h => hij (Subtype.ext h)
      simp [eigenvalueDiagonal, hvalueNe, hij]
  -- Embed the column index in the row index. The cardinality hypothesis is used only here.
  let embedding : n ↪ m :=
    Classical.choice (Function.Embedding.nonempty_of_card_le hcard)
  let supportEmbedding : support ↪ m :=
    (Function.Embedding.subtype fun i => i ∈ support).trans embedding
  -- Extend the normalized nonzero columns at their prescribed row-index positions to a full
  -- orthonormal basis of the ambient Euclidean row space.
  obtain ⟨basis, hbasis⟩ :=
    ProjectKoios.Orthonormal.exists_orthonormalBasis_extension_of_embedding
      hnormalized supportEmbedding (by simp [finrank_euclideanSpace])
  -- Select the basis columns indexed by the embedded column index. These columns remain
  -- orthonormal, including the freely chosen columns over the zero singular-value subspace.
  let eigenbasisIsometry : Matrix m n ℂ := fun k i => basis (embedding i) k
  have heigenbasisIsometry : eigenbasisIsometryᴴ * eigenbasisIsometry = 1 := by
    ext i j
    rw [← inner_toLp_col_eq_conjTranspose_mul]
    have hbasisInner := orthonormal_iff_ite.mp basis.orthonormal
      (embedding i) (embedding j)
    change inner ℂ (basis (embedding i)) (basis (embedding j)) = _
    rw [hbasisInner]
    simp [Matrix.one_apply, embedding.injective.eq_iff]
  have hsingularValue_sq (i : n) : singularValue i ^ 2 = eigenvalue i := by
    exact Real.sq_sqrt (heigenvalue i)
  -- If a singular value vanishes, the corresponding transformed column vanishes. This follows
  -- from `CᴴC eᵢ = 0` and the proper-star identity `CᴴC eᵢ = 0 ↔ C eᵢ = 0`.
  have htransformedColumn_zero (j : n) (hj : singularValue j = 0) :
      ∀ i, transformed i j = 0 := by
    have heigenvalueZero : eigenvalue j = 0 := by
      rw [← hsingularValue_sq j, hj]
      simp
    have hgramVec : (transformedᴴ * transformed) *ᵥ Pi.single j 1 = 0 := by
      rw [htransformedGram]
      ext i
      simp [eigenvalueDiagonal, heigenvalueZero]
    have hcolumnVec : transformed *ᵥ Pi.single j 1 = 0 :=
      (Matrix.conjTranspose_mul_self_mulVec_eq_zero transformed (Pi.single j 1)).mp hgramVec
    intro i
    have hi := congrFun hcolumnVec i
    simpa only [Matrix.mulVec_single_one, Matrix.col_apply, Pi.zero_apply] using hi
  -- The transformed matrix is the selected isometry times the singular-value diagonal. On the
  -- support this is normalization followed by rescaling; off the support both sides vanish.
  have htransformedFactorization :
      transformed = eigenbasisIsometry * singularValueDiagonal := by
    ext i j
    rw [Matrix.mul_apply]
    simp only [singularValueDiagonal, Matrix.diagonal_apply, mul_ite, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    by_cases hj : singularValue j = 0
    · rw [hj, Complex.ofReal_zero, mul_zero, htransformedColumn_zero j hj i]
    · let js : support := ⟨j, hj⟩
      have hbasisVector : basis (embedding j) = normalizedColumn j := by
        change basis (supportEmbedding js) = normalizedColumn j
        exact hbasis js
      have hbasisCoordinate :=
        congrArg (fun x : EuclideanSpace ℂ m => x i) hbasisVector
      change transformed i j = basis (embedding j) i * (singularValue j : ℂ)
      rw [hbasisCoordinate]
      change transformed i j =
        ((singularValue j : ℂ)⁻¹ * transformed i j) * (singularValue j : ℂ)
      have hcastNe : (singularValue j : ℂ) ≠ 0 := by exact_mod_cast hj
      field_simp
  -- `H = Q diag(σ) Qᴴ` is positive semidefinite because every `σᵢ` is nonnegative.
  have hsingularValueDiagonal : singularValueDiagonal.PosSemidef := by
    apply Matrix.PosSemidef.diagonal
    change ∀ i, 0 ≤ (singularValue i : ℂ)
    intro i
    exact_mod_cast Real.sqrt_nonneg (eigenvalue i)
  have hpositiveFactor : positiveFactor.PosSemidef := by
    simpa [positiveFactor] using
      hsingularValueDiagonal.conjTranspose_mul_mul_same (Q : Matrix n n ℂ)ᴴ
  -- Rotate the eigenbasis isometry back to the original column coordinates.
  let isometryFactor : Matrix m n ℂ :=
    eigenbasisIsometry * (Q : Matrix n n ℂ)ᴴ
  have hisometryFactor : isometryFactorᴴ * isometryFactor = 1 := by
    dsimp only [isometryFactor]
    rw [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc eigenbasisIsometryᴴ eigenbasisIsometry
        (Q : Matrix n n ℂ)ᴴ,
      heigenbasisIsometry]
    simpa using hQunit'
  have hAfromTransformed : transformed * (Q : Matrix n n ℂ)ᴴ = A := by
    calc
      transformed * (Q : Matrix n n ℂ)ᴴ =
          A * ((Q : Matrix n n ℂ) * (Q : Matrix n n ℂ)ᴴ) := by
            dsimp only [transformed]
            rw [Matrix.mul_assoc]
      _ = A := by rw [hQunit']; simp
  have hfactorization : A = isometryFactor * positiveFactor := by
    symm
    calc
      isometryFactor * positiveFactor =
          eigenbasisIsometry * singularValueDiagonal * (Q : Matrix n n ℂ)ᴴ := by
        dsimp only [isometryFactor, positiveFactor]
        simp only [Matrix.mul_assoc]
        rw [← Matrix.mul_assoc (Q : Matrix n n ℂ)ᴴ (Q : Matrix n n ℂ)
          (singularValueDiagonal * (Q : Matrix n n ℂ)ᴴ), hQunit]
        simp
      _ = transformed * (Q : Matrix n n ℂ)ᴴ := by
        rw [← htransformedFactorization]
      _ = A := hAfromTransformed
  let decomposition : RectangularPolarDecomposition A :=
    { isometryFactor := isometryFactor
      positiveFactor := positiveFactor
      isometryFactor_orthonormal := hisometryFactor
      positiveFactor_posSemidef := hpositiveFactor
      factorization := hfactorization }
  refine ⟨decomposition, ?_, ?_⟩
  · intro other
    exact other.positiveFactor_unique decomposition
  · intro hA
    refine ⟨decomposition.positiveFactor_posDef_of_mulVec_injective hA, ?_⟩
    intro other
    exact other.isometryFactor_unique_of_mulVec_injective decomposition hA

/-!
## C. Proof schematic

```mermaid
flowchart TD
    gram["Gram matrix G = A-star A<br/>positive semidefinite"]
    spectral["Hermitian spectral theorem<br/>G = Q diag(lambda) Q-star"]
    roots["sigma = sqrt(lambda)<br/>H = Q diag(sigma) Q-star"]
    columns["Transformed columns C = A Q<br/>C-star C = diag(lambda)"]
    normalize["Normalize columns with sigma nonzero<br/>zero sigma forces zero column"]
    extend["Extend to an ambient orthonormal basis<br/>using card n at most card m"]
    rotate["U = V Q-star<br/>U-star U = I and A = U H"]
    uniqueH["Nonnegative square-root uniqueness<br/>H is unique"]
    fullrank["Injective A.mulVec<br/>H positive definite and U unique"]
    canonical["MATH-MATRIX-POLAR-LEM-005<br/>H is the canonical Gram square root"]
    singular["MATH-MATRIX-SINGULAR-LEM-001<br/>native Gram singular-value bridge and spectral mapping<br/>first n entries, no trailing padding"]
    sets["MATH-MATRIX-POLAR-LEM-006<br/>lambda(H) = sigma(H) = sigma(A)<br/>square matrices; equality of sets"]
    extremes["Antitone native singular values<br/>same finite sets give the same endpoints"]
    finite["Nonempty dimension and injective A.mulVec<br/>smallest singular values positive"]
    condition["MATH-MATRIX-POLAR-LEM-007<br/>finite kappa2(H) = kappa2(A)"]
    conjugate["Square polar data: U is unitary<br/>K = U H U-star is nonnegative"]
    normalGrams["A-star A = H squared<br/>A A-star = K squared"]
    normal["MATH-MATRIX-POLAR-LEM-008<br/>A normal iff U H = H U<br/>singular and empty cases included"]
    gram --> spectral
    spectral --> roots
    spectral --> columns
    columns --> normalize
    normalize --> extend
    extend --> rotate
    roots --> rotate
    gram --> uniqueH
    rotate --> uniqueH
    uniqueH --> fullrank
    gram --> canonical
    rotate --> canonical
    canonical --> sets
    singular --> sets
    sets --> extremes
    extremes --> condition
    finite --> condition
    rotate --> conjugate
    conjugate --> normalGrams
    rotate --> normalGrams
    normalGrams --> normal
    uniqueH --> normal
    conjugate --> normal
```
-/

end ProjectKoios.Matrix
