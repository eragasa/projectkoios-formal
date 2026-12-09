/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.InnerProductSpace.SingularValues
public import Mathlib.Analysis.Matrix.Order

/-!
# Finite singular-value sums for complex matrices

Gram traces and their nonnegative square roots recover multiplicity-sensitive singular-value sums.

## i. Overview

For a complex rectangular matrix `A : Matrix m n ℂ`, use Mathlib's native singular values on
`A.toEuclideanLin`. The first `Fintype.card n` entries are the square roots of the eigenvalues of
`Aᴴ * A`, including genuine zero modes and their multiplicities. All subsequent entries are native
zero padding; no second singular-value carrier is introduced.

The real trace of `Aᴴ * A` is the sum of those squared singular values, and the real trace of
`CFC.sqrt (Aᴴ * A)` is their sum. These identities use finite spectral lists, not equality of
spectral sets, which would lose multiplicity. They also cover empty row or column index types.

The intended promotion target is Mathlib `Analysis/Matrix/SingularValues.lean`, namespace `Matrix`.
The concrete outside consumer is the BandGauge Procrustes layer through the reusable polar and
Procrustes modules: Higham's exact endpoint-value formula needs both trace identities. The work
uses native matrix spectral theory and continuous functional calculus; it does not compute a
numerical SVD, select a numerical rank or authenticate input arrays.

## ii. Key results

- `singularValues_eq_sqrt_gram_eigenvalues₀`: the matrix/Euclidean Gram spectral bridge.
- `trace_gram_re_eq_sum_sq_singularValues`: the real Gram trace is the sum of squared singular values.
- `trace_sqrt_gram_re_eq_sum_singularValues`: the real Gram-square-root trace is their sum.

## iii. Table of contents

- A. Native matrix singular values
- B. Trace identities
- C. Proof schematic

## iv. References

- `Higham1986`, Theorem 2.2, eq. (2.5), printed p. 1162 / inspected PDF p. 4. The trace identities
  are expanded supporting mathematics for the displayed endpoint formula, not separately numbered
  source claims or a transcription of a printed proof.
- Pinned Mathlib: finite-dimensional singular values, Hermitian trace/spectral theory, finite
  reindexing and Hermitian continuous functional calculus.

## A. Native matrix singular values
-/

public section
noncomputable section

open Matrix
open scoped ComplexOrder MatrixOrder

namespace ProjectKoios.Matrix

variable {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n]

/--
A native matrix singular value is the square root of the corresponding sorted Gram eigenvalue.

Project Koios declaration ID: `MATH-MATRIX-SINGULAR-LEM-001`.

The Euclidean realization respects products and adjoints. The finite index is on the column
space, so it retains every matrix singular-value position, including true zeros for a wide or
rank-deficient matrix, while excluding the infinitely padded tail. This generalizes the previously
private square-matrix bridge for the rectangular inputs needed by Higham's equation (2.5).
-/
lemma singularValues_eq_sqrt_gram_eigenvalues₀ (A : Matrix m n ℂ)
    (i : Fin (Fintype.card n)) :
    A.toEuclideanLin.singularValues i =
      Real.sqrt ((Matrix.isHermitian_conjTranspose_mul_self A).eigenvalues₀ i) := by
  classical
  rw [A.toEuclideanLin.singularValues_fin finrank_euclideanSpace i]
  apply congrArg Real.sqrt
  have hGram : (Aᴴ * A).toEuclideanLin =
      A.toEuclideanLin.adjoint ∘ₗ A.toEuclideanLin := by
    rw [Matrix.toLpLin_mul_same, Matrix.toEuclideanLin_conjTranspose_eq_adjoint]
  exact congrFun ((LinearMap.IsSymmetric.eigenvalues_eq_eigenvalues_iff
    A.toEuclideanLin.isSymmetric_adjoint_comp_self finrank_euclideanSpace
    (Matrix.isSymmetric_toEuclideanLin_iff.mpr
      (Matrix.isHermitian_conjTranspose_mul_self A)) finrank_euclideanSpace).mpr
    (congrArg LinearMap.charpoly hGram.symm)) i

/-! ## B. Trace identities -/

/--
The real Gram trace is the finite sum of squared native matrix singular values.

Project Koios declaration ID: `MATH-MATRIX-SINGULAR-LEM-002`.

The Hermitian trace formula and finite reindexing preserve multiplicities. No rank or nonempty
hypothesis is needed; zero modes contribute zero and empty column spaces give an empty sum. This is
the squared-Frobenius term used in Higham 1986, Theorem 2.2, eq. (2.5), printed p. 1162 / PDF p. 4.
-/
lemma trace_gram_re_eq_sum_sq_singularValues (A : Matrix m n ℂ) :
    (Aᴴ * A).trace.re = ∑ i : Fin (Fintype.card n), A.toEuclideanLin.singularValues i ^ 2 := by
  have hGram := Matrix.posSemidef_conjTranspose_mul_self A
  rw [hGram.isHermitian.trace_eq_sum_eigenvalues, Complex.re_sum]
  have hReindex := (Fintype.equivOfCardEq (Fintype.card_fin _)).sum_comp
    hGram.isHermitian.eigenvalues
  calc
    ∑ i, hGram.isHermitian.eigenvalues i =
        ∑ i : Fin (Fintype.card n), hGram.isHermitian.eigenvalues₀ i := by
      simpa only [Matrix.IsHermitian.eigenvalues, Equiv.symm_apply_apply] using hReindex.symm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro i _
      rw [singularValues_eq_sqrt_gram_eigenvalues₀, Real.sq_sqrt]
      simpa only [Matrix.IsHermitian.eigenvalues, Equiv.symm_apply_apply] using
        hGram.eigenvalues_nonneg ((Fintype.equivOfCardEq (Fintype.card_fin _)) i)

/--
The real trace of the nonnegative Gram square root is the finite sum of native singular values.

Project Koios declaration ID: `MATH-MATRIX-SINGULAR-LEM-003`.

Hermitian functional calculus applies the real square root to every Gram eigenvalue, with
multiplicity, and unitary conjugation preserves the trace. This supplies the cross term in
Higham 1986, Theorem 2.2, eq. (2.5), printed p. 1162 / PDF p. 4. It does not define a new matrix
norm or assert a numerical computation of the sum.
-/
lemma trace_sqrt_gram_re_eq_sum_singularValues (A : Matrix m n ℂ) :
    (CFC.sqrt (Aᴴ * A)).trace.re =
      ∑ i : Fin (Fintype.card n), A.toEuclideanLin.singularValues i := by
  have hGram := Matrix.posSemidef_conjTranspose_mul_self A
  rw [CFC.sqrt_eq_real_sqrt _ hGram.nonneg, cfcₙ_eq_cfc (hf0 := Real.sqrt_zero),
    hGram.isHermitian.cfc_eq, Matrix.IsHermitian.cfc, Unitary.conjStarAlgAut_apply]
  have hCycle := Matrix.trace_mul_cycle
    (hGram.isHermitian.eigenvectorUnitary : Matrix n n ℂ)
    (Matrix.diagonal (fun i => (Real.sqrt (hGram.isHermitian.eigenvalues i) : ℂ)))
    (hGram.isHermitian.eigenvectorUnitary : Matrix n n ℂ)ᴴ
  change ((hGram.isHermitian.eigenvectorUnitary : Matrix n n ℂ) *
    Matrix.diagonal (fun i => (Real.sqrt (hGram.isHermitian.eigenvalues i) : ℂ)) *
    (hGram.isHermitian.eigenvectorUnitary : Matrix n n ℂ)ᴴ).trace.re = _
  have hUnitary : (hGram.isHermitian.eigenvectorUnitary : Matrix n n ℂ)ᴴ *
      (hGram.isHermitian.eigenvectorUnitary : Matrix n n ℂ) = 1 :=
    Matrix.mem_unitaryGroup_iff'.mp hGram.isHermitian.eigenvectorUnitary.property
  rw [hCycle, hUnitary, Matrix.one_mul, Matrix.trace_diagonal, Complex.re_sum]
  have hReindex := (Fintype.equivOfCardEq (Fintype.card_fin _)).sum_comp
    (fun i => Real.sqrt (hGram.isHermitian.eigenvalues i))
  calc
    ∑ i, Real.sqrt (hGram.isHermitian.eigenvalues i) =
        ∑ i : Fin (Fintype.card n), Real.sqrt (hGram.isHermitian.eigenvalues₀ i) := by
      simpa only [Matrix.IsHermitian.eigenvalues, Equiv.symm_apply_apply] using hReindex.symm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro i _
      exact (singularValues_eq_sqrt_gram_eigenvalues₀ A i).symm

/-!
## C. Proof schematic

```mermaid
flowchart TD
    gram["Gram operator A-star A<br/>nonnegative, with multiplicity"]
    native["MATH-MATRIX-SINGULAR-LEM-001<br/>native singular values = sqrt Gram eigenvalues<br/>first card n positions"]
    trace["Hermitian trace and finite reindexing<br/>sum every eigenvalue, not its set"]
    cfc["Hermitian functional calculus<br/>sqrt each eigenvalue; unitary trace invariance"]
    squares["MATH-MATRIX-SINGULAR-LEM-002<br/>real Gram trace = sum sigma squared"]
    roots["MATH-MATRIX-SINGULAR-LEM-003<br/>real Gram-root trace = sum sigma"]
    gram --> native
    gram --> trace
    gram --> cfc
    native --> squares
    trace --> squares
    native --> roots
    cfc --> roots
```
-/

end ProjectKoios.Matrix
