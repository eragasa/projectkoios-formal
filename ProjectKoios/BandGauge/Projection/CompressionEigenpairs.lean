/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.BandGauge.Projection.ApproximateCompression
public import Mathlib.LinearAlgebra.Matrix.PosDef

/-!
# Eigenpairs and leakage of a finite compression

Lifted eigenvalue equations and the Hermitian square defect separate retained action from leakage.

## i. Overview

For a retained orthonormal frame `F`, diagonalize the compression `Fᴴ H F`, not the
parent on a presumed subset of spectral labels. The parent residual of a lifted vector
splits into a retained residual and the action into the discarded directions. For a
Hermitian parent, the same leakage measures the failure of compression to preserve squares.

This is local BandGauge composition over Mathlib finite matrix algebra; it reuses the
existing frame and leakage vocabulary. It does not select an occupied subspace, assume
an eigensolver, or apply a finite-temperature occupation law.

## ii. Key results

- `lifted_eigenvector_eq_iff_compressed_and_leakage_eq_zero`: exact lift criterion.
- `compressOperator_sq_sub_sq_eq_leakage_gram`: the square defect is the leakage Gram matrix.

## iii. Table of contents

- A. Proof schematic

## iv. References

Mathlib `Mathlib/Data/Matrix/Mul.lean`, for matrix-vector action and composition.
The complete local explanation is
`proofs/BandGauge/Projection/BG-PROJECTION-THM-028-square-defect-invariance.tex`.

## A. Proof schematic

```mermaid
flowchart TD
    C[Adjoint compression] --> R[Retained and discarded residuals]
    G[Exact frame Gram identity] --> O[Leakage annihilated by adjoint frame]
    R --> L[Criterion for an exact parent eigenpair]
    O --> L
    O --> S[Square defect as Gram of discarded action]
    H[Hermitian parent] --> S
    S --> I[Square preservation exactly when discarded action vanishes]
```
-/

@[expose] public section

open scoped Matrix ComplexOrder

namespace ProjectKoios.BandGauge.Projection

open ProjectKoios.BandGauge.Alignment

variable {Ambient Retained : Type*} [Fintype Ambient] [Fintype Retained]

/-! ### A. Lifted eigenpair equations -/

/--
the parent residual on a lifted coordinate vector is the
lift of the compressed residual plus the discarded action.

The algebraic identity itself
does not require an orthonormal frame.

Project Koios declaration ID: `BG-PROJECTION-LEM-019`.
-/
lemma lifted_eigenpair_residual_eq
    (F : ComplexFrame Ambient Retained) (H : Matrix Ambient Ambient ℂ)
    (e : ℂ) (x : Retained → ℂ) :
    H *ᵥ (F *ᵥ x) - e • (F *ᵥ x) =
      F *ᵥ (compressOperator F H *ᵥ x - e • x) + frameCompressionLeakage F H *ᵥ x := by
  simp only [frameCompressionLeakage, Matrix.sub_mulVec, Matrix.mulVec_sub, Matrix.mulVec_smul,
    Matrix.mulVec_mulVec]
  abel

/--
for an orthonormal retained frame, its adjoint annihilates
all discarded action.

This distinguishes an ambient residual from its compression.

Project Koios declaration ID: `BG-PROJECTION-LEM-020`.
-/
lemma conjTranspose_mul_frameCompressionLeakage_eq_zero [DecidableEq Retained]
    (F : ComplexFrame Ambient Retained) (H : Matrix Ambient Ambient ℂ)
    (hF : IsOrthonormalFrame F) : Fᴴ * frameCompressionLeakage F H = 0 := by
  rw [frameCompressionLeakage, Matrix.mul_sub, ← Matrix.mul_assoc, ← Matrix.mul_assoc, hF,
    Matrix.one_mul, compressOperator, sub_self]

/--
the lift of a retained coordinate vector obeys a parent
eigenvalue equation exactly when its compressed equation holds and its discarded action
vanishes.

For a nonzero coordinate vector the orthonormal lift is nonzero. The theorem
assumes neither global invariance nor Hermiticity.

Project Koios declaration ID: `BG-PROJECTION-THM-026`.
-/
theorem lifted_eigenvector_eq_iff_compressed_and_leakage_eq_zero [DecidableEq Retained]
    (F : ComplexFrame Ambient Retained) (H : Matrix Ambient Ambient ℂ)
    (hF : IsOrthonormalFrame F) (e : ℂ) (x : Retained → ℂ) :
    H *ᵥ (F *ᵥ x) = e • (F *ᵥ x) ↔
      compressOperator F H *ᵥ x = e • x ∧ frameCompressionLeakage F H *ᵥ x = 0 := by
  have hcancel (y : Retained → ℂ) : Fᴴ *ᵥ (F *ᵥ y) = y := by
    rw [Matrix.mulVec_mulVec, hF, Matrix.one_mulVec]
  rw [← sub_eq_zero, lifted_eigenpair_residual_eq]
  constructor
  · intro h
    have hret := congrArg (fun v => Fᴴ *ᵥ v) h
    rw [Matrix.mulVec_add, hcancel, Matrix.mulVec_mulVec,
      conjTranspose_mul_frameCompressionLeakage_eq_zero F H hF, Matrix.zero_mulVec,
      add_zero, Matrix.mulVec_zero] at hret
    exact ⟨sub_eq_zero.mp hret, by simpa only [hret, Matrix.mulVec_zero, zero_add] using h⟩
  · rintro ⟨hret, hleak⟩
    rw [hret, sub_self, Matrix.mulVec_zero, hleak, add_zero]

/-! ### B. Square defect -/

/--
for a Hermitian parent and orthonormal frame, compressing
the parent square minus squaring the compression equals the Gram matrix of the discarded
action.

This is an exact polynomial diagnostic, not a bound for an occupation function.

Project Koios declaration ID: `BG-PROJECTION-THM-027`.
-/
theorem compressOperator_sq_sub_sq_eq_leakage_gram [DecidableEq Retained]
    (F : ComplexFrame Ambient Retained) (H : Matrix Ambient Ambient ℂ)
    (hF : IsOrthonormalFrame F) (hH : H.IsHermitian) :
    compressOperator F (H * H) - compressOperator F H * compressOperator F H =
      (frameCompressionLeakage F H)ᴴ * frameCompressionLeakage F H := by
  have hzero := conjTranspose_mul_frameCompressionLeakage_eq_zero F H hF
  have hA := (compressOperator_isHermitian F H hH).eq
  conv_rhs => enter [1]; rw [frameCompressionLeakage, Matrix.conjTranspose_sub,
    Matrix.conjTranspose_mul, Matrix.conjTranspose_mul, hH.eq, hA]
  rw [Matrix.sub_mul, Matrix.mul_assoc (compressOperator F H) Fᴴ,
    hzero, Matrix.mul_zero, sub_zero, frameCompressionLeakage, Matrix.mul_sub]
  simp only [compressOperator, Matrix.mul_assoc]

/--
a Hermitian finite compression preserves the square exactly
when the parent has no action from the retained space into the discarded complement.

Zero square defect detects exact invariance, not small leakage or a sampled rank test.

Project Koios declaration ID: `BG-PROJECTION-THM-028`.
-/
theorem compressOperator_sq_eq_sq_iff_leakage_eq_zero [DecidableEq Retained]
    (F : ComplexFrame Ambient Retained) (H : Matrix Ambient Ambient ℂ)
    (hF : IsOrthonormalFrame F) (hH : H.IsHermitian) :
    compressOperator F (H * H) = compressOperator F H * compressOperator F H ↔
      frameCompressionLeakage F H = 0 := by
  rw [← sub_eq_zero, compressOperator_sq_sub_sq_eq_leakage_gram F H hF hH]
  constructor
  · intro h
    apply Matrix.trace_conjTranspose_mul_self_eq_zero_iff.mp
    rw [h, Matrix.trace_zero]
  · rintro h
    rw [h, Matrix.mul_zero]

end ProjectKoios.BandGauge.Projection
