/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
Formal proof completed: 2026-12-07
-/
module

public import Mathlib.Analysis.Matrix.Hermitian
public import Mathlib.Analysis.Matrix.Order
public import ProjectKoios.Mathematics.ForMathlib.Analysis.InnerProductSpace.KyFan

import Mathlib.Analysis.InnerProductSpace.GramMatrix

/-!
# Matrix Ky Fan maximum principle

## i. Overview

This module specializes the finite complex Ky Fan maximum principle to rectangular orthonormal
column frames and Hermitian matrices. It constructs the leading eigenframe from Mathlib's decreasing
orthonormal eigenbasis and proves that this frame maximizes the real trace of the compressed matrix.
For a prescribed outer isometry, it also maximizes the ambient quadratic trace among orthonormal
frames whose native linear-map range lies in the outer range. Compression is performed on the
operator, not by assuming separately compressed neighboring frames remain orthonormal.

The intended Mathlib destination is `Analysis/Matrix/KyFan.lean` in namespace `Matrix`. The staging
namespace is `ProjectKoios.Matrix`. The module imports Mathlib and the same-staging inner-product
Ky Fan theorem only; it imports no BandGauge, paper, audit, or application module. The final section
also gives a dual trace upper bound from a supplied difference of Gram matrices. It does not need
a numerical spectrum, a cutoff gap, or unique eigenvectors. A logical-word selector certificate is
its concrete consumer outside mathematical staging.

## ii. Key results

- `leadingEigenframe`: the first `rank` decreasing Hermitian eigenvectors as matrix columns.
- `leadingEigenframe_isOrthonormal`: exact column orthonormality.
- `leadingEigenframe_score`: exact leading-eigenvalue trace value.
- `re_trace_compression_le_leadingEigenframe`: matrix Ky Fan maximum theorem.
- `range_mulVecLin_le_iff_projector_mul_eq`: range containment is equivalent to projector fixation.
- `gram_conjTranspose_mul_of_range_le`: extracting outer coordinates preserves the Gram matrix.
- `re_trace_compression_le_lifted_leadingEigenframe`: the range-constrained ambient maximum.
- `re_trace_mul_le_of_gram_decomposition`: a dual upper bound for any orthogonal projector.

## iii. Table of contents

- A. Proof schematic
- B. Frame-column realization
- C. Leading eigenframe
- D. Matrix Ky Fan theorem
- E. Optimization inside an outer range
- F. Projector dual trace bounds

## iv. References

- K. Fan, *On a theorem of Weyl concerning eigenvalues of linear transformations I*, Proceedings
  of the National Academy of Sciences **35** (1949), 652--655, Theorem 1, p. 653,
  and footnote 3, p. 655, for the equivalent projector-trace form of the unrestricted problem.
- I. Souza, N. Marzari and D. Vanderbilt, *Maximally Localized Wannier Functions for Entangled
  Energy Bands*, Physical Review B **65** (2001), 035109,
  `[SouzaMarzariVanderbilt2001, Eqn. (17)]` and
  `[SouzaMarzariVanderbilt2001, Eqn. (18)]`, as application context.

## A. Proof schematic

```mermaid
%%{init: {"themeVariables": {"fontSize": "20px"}, "flowchart": {
  "padding": 8, "nodeSpacing": 18, "rankSpacing": 28, "wrappingWidth": 230
}}}%%
flowchart TD
  Data["Compatible finite<br/>complex matrix data"]
  Data --> Spectral["Hermitian; rank fits;<br/>orthonormal columns<br/>Native variational bound"]
  Spectral --> Maximum["Leading eigenframe<br/>attains the maximum"]
  Data --> Outer["Outer isometry; rank fits;<br/>contained competitor<br/>Factorization preserves Gram"]
  Maximum --> Constrained["MATH-MATRIX-SPECTRAL-<br/>THM-002<br/>Outer-range maximum"]
  Outer --> Constrained
  Data --> Dual["Orthogonal projector;<br/>checked Gram decomposition<br/>Positive trace pairings"]
  Dual --> Upper["MATH-MATRIX-TRACE-<br/>LEM-003<br/>Dual score upper bound"]
```
-/

@[expose] public section

open scoped BigOperators ComplexConjugate InnerProductSpace Matrix
open Matrix

namespace ProjectKoios.Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

private noncomputable def frameColumn {rank : ℕ}
    (frame : Matrix n (Fin rank) ℂ) (j : Fin rank) : EuclideanSpace ℂ n :=
  WithLp.toLp 2 (frameᵀ j)

omit [DecidableEq n] in
private lemma gram_frameColumn {rank : ℕ} (frame : Matrix n (Fin rank) ℂ) :
    Matrix.gram ℂ (frameColumn frame) = frameᴴ * frame := by
  ext j k
  simpa only [frameColumn, Matrix.gram_apply] using
    inner_matrix_col_col (𝕜 := ℂ) frame frame j k

omit [DecidableEq n] in
private lemma frameColumn_orthonormal {rank : ℕ}
    (frame : Matrix n (Fin rank) ℂ) (hframe : frameᴴ * frame = 1) :
    Orthonormal ℂ (frameColumn frame) := by
  rw [← Matrix.gram_eq_one_iff_orthonormal, gram_frameColumn]
  exact hframe

private lemma toEuclideanLin_frameColumn {rank : ℕ}
    (matrix : Matrix n n ℂ) (frame : Matrix n (Fin rank) ℂ) (j : Fin rank) :
    Matrix.toEuclideanLin matrix (frameColumn frame j) =
      frameColumn (matrix * frame) j := by
  apply PiLp.ext fun i => ?_
  rfl

private lemma re_trace_compression_eq_sum_re_inner {rank : ℕ}
    (matrix : Matrix n n ℂ) (frame : Matrix n (Fin rank) ℂ) :
    Complex.re (Matrix.trace (frameᴴ * matrix * frame)) =
      ∑ j : Fin rank, Complex.re
        ⟪Matrix.toEuclideanLin matrix (frameColumn frame j), frameColumn frame j⟫_ℂ := by
  rw [Matrix.trace]
  change Complex.reCLM (∑ j, (frameᴴ * matrix * frame).diag j) = _
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [toEuclideanLin_frameColumn]
  calc
    Complex.re ((frameᴴ * matrix * frame) j j) =
        Complex.re ⟪frameColumn frame j, frameColumn (matrix * frame) j⟫_ℂ := by
      simpa only [frameColumn, Matrix.mul_assoc] using (congrArg Complex.re
        (inner_matrix_col_col (𝕜 := ℂ) frame (matrix * frame) j j)).symm
    _ = Complex.re ⟪frameColumn (matrix * frame) j, frameColumn frame j⟫_ℂ := by
      calc
        Complex.re ⟪frameColumn frame j, frameColumn (matrix * frame) j⟫_ℂ =
            Complex.re (starRingEnd ℂ
              ⟪frameColumn frame j, frameColumn (matrix * frame) j⟫_ℂ) :=
          (Complex.conj_re _).symm
        _ = Complex.re ⟪frameColumn (matrix * frame) j, frameColumn frame j⟫_ℂ :=
          congrArg (fun z : ℂ => z.re)
            (inner_conj_symm (frameColumn (matrix * frame) j) (frameColumn frame j))

/--
The leading Hermitian eigenvectors, ordered decreasingly, as a rectangular complex matrix frame.

Project Koios declaration ID: `MATH-MATRIX-SPECTRAL-DEF-001`.

The frame has `rank` columns and requires explicit evidence that `rank` does not exceed the ambient
cardinality. The construction is noncomputable spectral data, not a numerical eigensolver or an
ordering certificate for runtime arrays.
-/
noncomputable def leadingEigenframe {rank : ℕ}
    (matrix : Matrix n n ℂ) (hmatrix : matrix.IsHermitian)
    (hrank : rank ≤ Fintype.card n) : Matrix n (Fin rank) ℂ :=
  fun i j => ProjectKoios.LinearMap.leadingEigenvectorFamily
    (Matrix.toEuclideanLin matrix) (Matrix.isSymmetric_toEuclideanLin_iff.mpr hmatrix)
    (Fintype.card n) finrank_euclideanSpace rank hrank j i

/--
The leading Hermitian eigenframe has exactly orthonormal columns.

Project Koios declaration ID: `MATH-MATRIX-SPECTRAL-LEM-001`.

The explicit rank bound selects distinct columns of the native orthonormal eigenbasis. This is the
feasibility property needed by spectral optimization; it is not a numerical orthogonality check.
-/
lemma leadingEigenframe_isOrthonormal {rank : ℕ}
    (matrix : Matrix n n ℂ) (hmatrix : matrix.IsHermitian)
    (hrank : rank ≤ Fintype.card n) :
    (leadingEigenframe matrix hmatrix hrank)ᴴ * leadingEigenframe matrix hmatrix hrank = 1 := by
  rw [← gram_frameColumn, Matrix.gram_eq_one_iff_orthonormal]
  change Orthonormal ℂ (ProjectKoios.LinearMap.leadingEigenvectorFamily
    (Matrix.toEuclideanLin matrix) (Matrix.isSymmetric_toEuclideanLin_iff.mpr hmatrix)
    (Fintype.card n) finrank_euclideanSpace rank hrank)
  exact ProjectKoios.LinearMap.leadingEigenvectorFamily_orthonormal
    (Matrix.toEuclideanLin matrix) (Matrix.isSymmetric_toEuclideanLin_iff.mpr hmatrix)
    (Fintype.card n) finrank_euclideanSpace rank hrank

/--
The compressed trace of the leading eigenframe is the sum of the leading eigenvalues.

Project Koios declaration ID: `MATH-MATRIX-SPECTRAL-LEM-002`.

The eigenvalues are those of the Euclidean linear-map realization in Mathlib's decreasing order.
No simple-spectrum or cutoff-gap assumption is required.
-/
lemma leadingEigenframe_score {rank : ℕ}
    (matrix : Matrix n n ℂ) (hmatrix : matrix.IsHermitian)
    (hrank : rank ≤ Fintype.card n) :
    Complex.re (Matrix.trace ((leadingEigenframe matrix hmatrix hrank)ᴴ * matrix *
      leadingEigenframe matrix hmatrix hrank)) =
      ∑ j : Fin rank,
        (Matrix.isSymmetric_toEuclideanLin_iff.mpr hmatrix).eigenvalues
          finrank_euclideanSpace (Fin.castLE hrank j) := by
  rw [re_trace_compression_eq_sum_re_inner]
  exact ProjectKoios.LinearMap.leadingEigenvectorFamily_score
    (Matrix.toEuclideanLin matrix) (Matrix.isSymmetric_toEuclideanLin_iff.mpr hmatrix)
    (Fintype.card n) finrank_euclideanSpace rank hrank

/--
The leading Hermitian eigenframe maximizes the real compressed trace over orthonormal frames.

Project Koios declaration ID: `MATH-MATRIX-SPECTRAL-THM-001`.

For any `rank`-column frame with exact Gram identity, the real trace of its compression of a
Hermitian matrix is at most the value attained by `leadingEigenframe`. Together with
`leadingEigenframe_score`, this is the finite matrix Ky Fan maximum principle and supplies the
spectral optimization used by the Souza--Marzari--Vanderbilt local subspace update.

The result does not classify all equality cases or prove uniqueness under a spectral gap. It also
does not authenticate numerical eigensolvers, eigenvalue ordering, ranks, or tolerances.
-/
theorem re_trace_compression_le_leadingEigenframe {rank : ℕ}
    (matrix : Matrix n n ℂ) (hmatrix : matrix.IsHermitian)
    (hrank : rank ≤ Fintype.card n) (frame : Matrix n (Fin rank) ℂ)
    (hframe : frameᴴ * frame = 1) :
    Complex.re (Matrix.trace (frameᴴ * matrix * frame)) ≤
      Complex.re (Matrix.trace ((leadingEigenframe matrix hmatrix hrank)ᴴ * matrix *
        leadingEigenframe matrix hmatrix hrank)) := by
  rw [re_trace_compression_eq_sum_re_inner, leadingEigenframe_score]
  exact ProjectKoios.LinearMap.sum_re_inner_le_sum_leading_eigenvalues
    (Matrix.toEuclideanLin matrix) (Matrix.isSymmetric_toEuclideanLin_iff.mpr hmatrix)
    (Fintype.card n) finrank_euclideanSpace rank hrank (frameColumn frame)
    (frameColumn_orthonormal frame hframe)

/-! ## E. Optimization inside an outer range -/

section OuterRange

variable {m p : Type*} [Fintype m] [Fintype p]

/--
A frame is contained in an isometric outer range exactly when the outer projector fixes it.

Project Koios declaration ID: `MATH-MATRIX-SPECTRAL-LEM-003`.

Containment uses the ranges of Mathlib's matrix-induced linear maps on coordinate vectors. The
outer Gram identity makes `outer * outerᴴ` the exact orthogonal projector; no orthonormality of the
contained frame, rank bound or nonempty-index assumption is needed. This identifies the admissible
subspace without introducing a separate projector or frame carrier.
-/
lemma range_mulVecLin_le_iff_projector_mul_eq
    (outer : Matrix m n ℂ) (houter : outerᴴ * outer = 1) (frame : Matrix m p ℂ) :
    LinearMap.range frame.mulVecLin ≤ LinearMap.range outer.mulVecLin ↔
      (outer * outerᴴ) * frame = frame := by
  classical
  constructor
  · intro hrange
    apply Matrix.ext
    intro i j
    have hj : frame.col j ∈ LinearMap.range frame.mulVecLin :=
      ⟨Pi.single j 1, by simp⟩
    obtain ⟨v, hv⟩ := hrange hj
    have hv' : outer *ᵥ v = frame.col j := hv
    have hcol : outer *ᵥ (outerᴴ *ᵥ frame.col j) = frame.col j := by
      rw [← hv', Matrix.mulVec_mulVec v outerᴴ outer, houter, Matrix.one_mulVec]
    change (((outer * outerᴴ) * frame).col j) i = frame.col j i
    rw [Matrix.col_mul_eq_mulVec_col]
    simpa only [Matrix.mulVec_mulVec] using congrFun hcol i
  · intro hprojector
    rw [← hprojector, Matrix.mul_assoc, Matrix.mulVecLin_mul]
    exact LinearMap.range_comp_le_range _ _

/--
Adjoint outer coordinates preserve the Gram matrix of every contained frame.

Project Koios declaration ID: `MATH-MATRIX-SPECTRAL-LEM-004`.

For an isometric outer frame `B` and a frame `F` with range contained in that of `B`, the canonical
coefficient matrix `Bᴴ * F` has Gram matrix `Fᴴ * F`. In particular, orthonormal admissible frames
produce orthonormal coefficient frames. Without containment, adjoint compression may lose rank.
-/
lemma gram_conjTranspose_mul_of_range_le
    (outer : Matrix m n ℂ) (houter : outerᴴ * outer = 1) (frame : Matrix m p ℂ)
    (hrange : LinearMap.range frame.mulVecLin ≤ LinearMap.range outer.mulVecLin) :
    (outerᴴ * frame)ᴴ * (outerᴴ * frame) = frameᴴ * frame := by
  have hprojector := (range_mulVecLin_le_iff_projector_mul_eq outer houter frame).mp hrange
  calc
    (outerᴴ * frame)ᴴ * (outerᴴ * frame) = frameᴴ * ((outer * outerᴴ) * frame) := by
      simp only [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose, Matrix.mul_assoc]
    _ = frameᴴ * frame := by rw [hprojector]

/--
The lifted leading eigenframe maximizes the Hermitian trace within a prescribed outer range.

Project Koios declaration ID: `MATH-MATRIX-SPECTRAL-THM-002`.

Compress the supplied ambient Hermitian matrix `A` by an exact outer isometry `B`, take the leading
`rank` eigenvectors of `Bᴴ * A * B`, and lift by `B`. Its ambient quadratic trace is at least that of
every orthonormal `rank`-column frame whose native matrix-linear-map range lies in the range of `B`.
The rank bound is against the outer dimension, not the ambient dimension. Ties and empty indices are
allowed; positivity, invariance of the outer range under `A`, and an ambient eigenvector equation
are not assumed or concluded. The complete proof companion is
`MATH-MATRIX-SPECTRAL-THM-002-outer-range-ky-fan.tex`.
-/
theorem re_trace_compression_le_lifted_leadingEigenframe {rank : ℕ}
    (matrix : Matrix m m ℂ) (hmatrix : matrix.IsHermitian)
    (outer : Matrix m n ℂ) (houter : outerᴴ * outer = 1)
    (hrank : rank ≤ Fintype.card n) (frame : Matrix m (Fin rank) ℂ)
    (hframe : frameᴴ * frame = 1)
    (hrange : LinearMap.range frame.mulVecLin ≤ LinearMap.range outer.mulVecLin) :
    Complex.re (Matrix.trace (frameᴴ * matrix * frame)) ≤
      Complex.re (Matrix.trace
        ((outer * leadingEigenframe (outerᴴ * matrix * outer)
          (Matrix.isHermitian_conjTranspose_mul_mul outer hmatrix) hrank)ᴴ * matrix *
        (outer * leadingEigenframe (outerᴴ * matrix * outer)
          (Matrix.isHermitian_conjTranspose_mul_mul outer hmatrix) hrank))) := by
  have hprojector := (range_mulVecLin_le_iff_projector_mul_eq outer houter frame).mp hrange
  have hfactor : outer * (outerᴴ * frame) = frame := by
    simpa only [Matrix.mul_assoc] using hprojector
  have hcoeff : (outerᴴ * frame)ᴴ * (outerᴴ * frame) = 1 :=
    (gram_conjTranspose_mul_of_range_le outer houter frame hrange).trans hframe
  have hleft : (outerᴴ * frame)ᴴ * (outerᴴ * matrix * outer) * (outerᴴ * frame) =
      frameᴴ * matrix * frame := by
    calc
      _ = (outer * (outerᴴ * frame))ᴴ * matrix * (outer * (outerᴴ * frame)) := by
        simp only [Matrix.conjTranspose_mul, Matrix.mul_assoc]
      _ = _ := by rw [hfactor]
  have hmax := re_trace_compression_le_leadingEigenframe (outerᴴ * matrix * outer)
    (Matrix.isHermitian_conjTranspose_mul_mul outer hmatrix) hrank (outerᴴ * frame) hcoeff
  rw [hleft] at hmax
  simpa only [Matrix.conjTranspose_mul, Matrix.mul_assoc] using hmax

end OuterRange

/-! ## F. Projector dual trace bounds -/

open scoped ComplexOrder MatrixOrder

/-- The real trace pairing of two positive semidefinite matrices is nonnegative.

Project Koios declaration ID: `MATH-MATRIX-TRACE-LEM-001`.

The product need not be Hermitian. A native star-square factorization and cyclic trace reduce the
claim to the nonnegative trace of a positive congruence; no commutation is assumed. -/
lemma re_trace_mul_nonneg_of_posSemidef {A B : Matrix n n ℂ}
    (hA : A.PosSemidef) (hB : B.PosSemidef) : 0 ≤ (trace (A * B)).re := by
  obtain ⟨D, hD⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hA.nonneg
  rw [hD, star_eq_conjTranspose, Matrix.mul_assoc, trace_mul_comm]
  exact (RCLike.nonneg_iff.mp (hB.mul_mul_conjTranspose_same D).trace_nonneg).1

/-- An orthogonal projector and its complement are positive semidefinite.

Project Koios declaration ID: `MATH-MATRIX-TRACE-LEM-002`.

Hermiticity and idempotence are separate exact hypotheses. Each matrix is its own column Gram;
there is no supplied eigenbasis, rank or nonempty-label premise. -/
lemma posSemidef_and_complement_of_isHermitian_idempotent {P : Matrix n n ℂ}
    (hP : P.IsHermitian) (hPP : P * P = P) : P.PosSemidef ∧ (1 - P).PosSemidef := by
  constructor
  · have h : Pᴴ * P = P := by rw [hP.eq, hPP]
    rw [← h]
    exact posSemidef_conjTranspose_mul_self P
  · have h : (1 - P)ᴴ * (1 - P) = 1 - P := by
      simp [conjTranspose_sub, hP.eq, sub_mul, mul_sub, hPP]
    rw [← h]
    exact posSemidef_conjTranspose_mul_self (1 - P)

/-- A supplied difference-of-Grams decomposition bounds the score of every orthogonal projector.

Project Koios declaration ID: `MATH-MATRIX-TRACE-LEM-003`.

For `Z = t I + RᴴR - SᴴS`, positivity of `(I-P)` paired with `RᴴR` and of `P` paired with
`SᴴS` bounds `Re tr(PZ)` by `t Re tr(P) + Re tr(RᴴR)`. At fixed projector trace this is a
common dual upper bound. The shift may have either sign; witnesses are arbitrary rectangular
matrices. Tightness, a numerical decomposition and uniqueness at a spectral cutoff are not assumed. -/
lemma re_trace_mul_le_of_gram_decomposition {Z P : Matrix n n ℂ}
    {a b : Type*} [Fintype a] [Fintype b]
    (R : Matrix a n ℂ) (S : Matrix b n ℂ) (t : ℝ)
    (hP : P.IsHermitian) (hPP : P * P = P)
    (hZ : Z = t • (1 : Matrix n n ℂ) + Rᴴ * R - Sᴴ * S) :
    (trace (P * Z)).re ≤ t * (trace P).re + (trace (Rᴴ * R)).re := by
  obtain ⟨hp, hc⟩ := posSemidef_and_complement_of_isHermitian_idempotent hP hPP
  have hn := re_trace_mul_nonneg_of_posSemidef hp (posSemidef_conjTranspose_mul_self S)
  have hu := re_trace_mul_nonneg_of_posSemidef hc (posSemidef_conjTranspose_mul_self R)
  rw [sub_mul, one_mul, trace_sub, Complex.sub_re] at hu
  rw [hZ, Matrix.mul_sub, Matrix.mul_add, Matrix.mul_smul, Matrix.mul_one,
    trace_sub, trace_add, trace_smul, Complex.sub_re, Complex.add_re,
    Complex.smul_re, smul_eq_mul]
  linarith

end ProjectKoios.Matrix
