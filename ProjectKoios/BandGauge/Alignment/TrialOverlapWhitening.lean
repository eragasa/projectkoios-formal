/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.BandGauge.Alignment.FiniteFrame
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.Orthonormalization

/-!
# Whitening and enlargement of finite trial overlaps

Changing trial coordinates preserves the unseen directions; adding trial directions need not.

## i. Overview

This local BandGauge application reuses the Mathlib-targeted finite matrix inverse-square-root
construction. The raw trial columns and a fixed reference frame are supplied in common
orthonormal ambient coordinates. Any physical metric (including an ultrasoft overlap metric)
must be represented in those coordinates before applying the statements. The trial Gram is
formed in that common space, not from projection onto the retained reference alone.

Whitening is a change within the same trial span. Enlarging the span instead changes its
orthogonal projector. The results compare exact matrix kernels and Gram differences, not a
rank threshold, numerical singular-value budget, choice of trial orbitals, or Wannier gauge.

## ii. Key results

- `whitenedTrial_overlap_mulVec_eq_zero_iff`: exact whitening preserves unseen reference directions.
- `whitenedTrialProjector_eq_of_mutual_factor`: independent coordinate systems for the same
  span give the same normalized trial projector.
- `trialOverlap_gram_sub_eq_addedAction_gram`: enlargement adds the Gram of its orthogonal
  extra action.

## iii. Table of contents

- A. Whitening and invariance of the trial space
- B. Enlargement at fixed reference frame
- C. Proof schematic

## iv. References

`ProjectKoios.Matrix.inverseSqrtOrthonormalization_isOrthonormal` and
`ProjectKoios.Matrix.inverseSqrtOrthonormalization_mul_sqrt_gram` for the established
inverse-square-root and reconstruction identities. Mathlib `Matrix.posSemidef_conjTranspose_mul_self`
for positivity of a finite Gram matrix.

## C. Proof schematic

```mermaid
flowchart TD
    G[Positive definite trial Gram] --> W[Orthonormal trial columns and inverse factorization]
    W --> K[Same kernel of the reference overlap before and after whitening]
    W --> P[Equality of whitened projectors]
    F[Mutual column factorizations] --> P
    A[Two orthonormal frames and a larger projector fixing the smaller frame] --> N[Nested projectors]
    N --> E[Difference is the projector onto added orthogonal directions]
    E --> D[Overlap Gram gains the extra projected action Gram]
    R[One common reference] --> D
    D --> S[Each reference direction gains a nonnegative squared overlap]
```
-/

@[expose] public section

open scoped ComplexOrder Matrix

namespace ProjectKoios.BandGauge.Alignment

open ProjectKoios.Matrix (inverseSqrtOrthonormalization
  inverseSqrtOrthonormalization_isOrthonormal inverseSqrtOrthonormalization_mul_sqrt_gram)

variable {Ambient Trial Small Large Ref : Type*} [Fintype Ambient]

/-! ### A. Whitening and invariance of the trial space -/

/-- Whitening preserves exactly the reference-coordinate directions with no trial overlap.

Project Koios declaration ID: `BG-TRIAL-THM-001`.

Strict positivity is required of the Gram of the trial columns, not of their rectangular
cross overlap with the reference. The reference itself need not be an orthonormal frame
for this algebraic kernel statement. No statement about numerical rank thresholds follows. -/
theorem whitenedTrial_overlap_mulVec_eq_zero_iff [Fintype Trial] [DecidableEq Trial] [Fintype Ref]
    (T : ComplexFrame Ambient Trial) (W : ComplexFrame Ambient Ref)
    (hT : (Tᴴ * T).PosDef) (x : Ref → ℂ) :
    (((inverseSqrtOrthonormalization T)ᴴ * W) *ᵥ x = 0) ↔
      ((Tᴴ * W) *ᵥ x = 0) := by
  constructor
  · intro hx
    have hr := congrArg Matrix.conjTranspose
      (inverseSqrtOrthonormalization_mul_sqrt_gram T hT)
    rw [Matrix.conjTranspose_mul] at hr
    rw [← hr, Matrix.mul_assoc, ← Matrix.mulVec_mulVec, hx, Matrix.mulVec_zero]
  · intro hx
    rw [inverseSqrtOrthonormalization, Matrix.conjTranspose_mul, Matrix.mul_assoc,
      ← Matrix.mulVec_mulVec, hx, Matrix.mulVec_zero]

/-- A column factorization into a full-rank trial set puts the whitened smaller columns in
its orthogonal projector's fixed subspace.

Project Koios declaration ID: `BG-TRIAL-LEM-001`.

Only the larger frame needs a positive definite trial Gram for this projector equation;
if the smaller Gram is also positive definite its whitened columns are orthonormal. -/
lemma whitenedTrialProjector_mul_of_factor [Fintype Small] [Fintype Large]
    [DecidableEq Small] [DecidableEq Large]
    (T : ComplexFrame Ambient Small) (U : ComplexFrame Ambient Large)
    (C : Matrix Large Small ℂ) (hC : U * C = T) (hU : (Uᴴ * U).PosDef) :
    frameProjector (inverseSqrtOrthonormalization U) * inverseSqrtOrthonormalization T =
      inverseSqrtOrthonormalization T := by
  have hQU : IsOrthonormalFrame (inverseSqrtOrthonormalization U) :=
    inverseSqrtOrthonormalization_isOrthonormal U hU
  have hfix := frameProjector_mul_frame (inverseSqrtOrthonormalization U) hQU
  have hUfix : frameProjector (inverseSqrtOrthonormalization U) * U = U := by
    conv_lhs =>
      enter [2]
      rw [← inverseSqrtOrthonormalization_mul_sqrt_gram U hU]
    rw [← Matrix.mul_assoc, hfix, inverseSqrtOrthonormalization_mul_sqrt_gram U hU]
  have hTfix : frameProjector (inverseSqrtOrthonormalization U) * T = T := by
    rw [← hC, ← Matrix.mul_assoc, hUfix]
  change frameProjector (inverseSqrtOrthonormalization U) * (T * _) = T * _
  rw [← Matrix.mul_assoc, hTfix]

/-- Two full-rank trial matrices spanning the same columns have the same whitened projector.

Project Koios declaration ID: `BG-TRIAL-THM-002`.

Equality of trial spans is supplied as mutual column factorizations. Hence the normalized
overlap Gram against any fixed reference depends only on the trial span, not its coordinates. -/
theorem whitenedTrialProjector_eq_of_mutual_factor [Fintype Small] [Fintype Large]
    [DecidableEq Small] [DecidableEq Large]
    (T : ComplexFrame Ambient Small) (U : ComplexFrame Ambient Large)
    (C : Matrix Large Small ℂ) (D : Matrix Small Large ℂ)
    (hC : U * C = T) (hD : T * D = U) (hT : (Tᴴ * T).PosDef) (hU : (Uᴴ * U).PosDef) :
    frameProjector (inverseSqrtOrthonormalization T) =
      frameProjector (inverseSqrtOrthonormalization U) := by
  let P := frameProjector (inverseSqrtOrthonormalization T)
  let Q := frameProjector (inverseSqrtOrthonormalization U)
  have hQP : Q * P = P := by
    change Q * (inverseSqrtOrthonormalization T * (inverseSqrtOrthonormalization T)ᴴ) = _
    rw [← Matrix.mul_assoc, whitenedTrialProjector_mul_of_factor T U C hC hU]
    rfl
  have hPQ : P * Q = Q := by
    change P * (inverseSqrtOrthonormalization U * (inverseSqrtOrthonormalization U)ᴴ) = _
    rw [← Matrix.mul_assoc, whitenedTrialProjector_mul_of_factor U T D hD hT]
    rfl
  have hQPs := congrArg Matrix.conjTranspose hQP
  rw [Matrix.conjTranspose_mul, (frameProjector_isHermitian _).eq,
    (frameProjector_isHermitian _).eq] at hQPs
  exact hQPs.symm.trans hPQ

/-! ### B. Enlargement at fixed reference frame -/

/-- Enlarging an orthonormal trial span adds the Gram of the action of the added projector.

Project Koios declaration ID: `BG-TRIAL-THM-003`.

The larger projector must fix all columns of the smaller frame. The reference is held
fixed. This identity tracks the contribution of new orthogonal directions, not duplicate
or rescaled copies of old columns. -/
theorem trialOverlap_gram_sub_eq_addedAction_gram [Fintype Small] [Fintype Large]
    [DecidableEq Small] [DecidableEq Large]
    (T : ComplexFrame Ambient Small) (U : ComplexFrame Ambient Large)
    (W : ComplexFrame Ambient Ref)
    (hT : IsOrthonormalFrame T) (hU : IsOrthonormalFrame U)
    (hfix : frameProjector U * T = T) :
    (Uᴴ * W)ᴴ * (Uᴴ * W) - (Tᴴ * W)ᴴ * (Tᴴ * W) =
      ((frameProjector U - frameProjector T) * W)ᴴ *
        ((frameProjector U - frameProjector T) * W) := by
  let P := frameProjector T
  let Q := frameProjector U
  have hQP : Q * P = P := by
    change Q * (T * Tᴴ) = T * Tᴴ
    rw [← Matrix.mul_assoc, hfix]
  have hPQ := congrArg Matrix.conjTranspose hQP
  rw [Matrix.conjTranspose_mul, (frameProjector_isHermitian T).eq,
    (frameProjector_isHermitian U).eq] at hPQ
  have hE : (Q - P)ᴴ * (Q - P) = Q - P := by
    rw [Matrix.conjTranspose_sub, (frameProjector_isHermitian U).eq,
      (frameProjector_isHermitian T).eq]
    rw [Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_sub, hQP, hPQ,
      frameProjector_mul_self U hU, frameProjector_mul_self T hT, sub_self, sub_zero]
  have hRight : ((Q - P) * W)ᴴ * ((Q - P) * W) = Wᴴ * ((Q - P) * W) := by
    rw [Matrix.conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc (Q - P)ᴴ (Q - P) W,
      hE]
  change _ = ((Q - P) * W)ᴴ * ((Q - P) * W)
  rw [hRight, Matrix.sub_mul, Matrix.mul_sub]
  simp only [P, Q, frameProjector, Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
    Matrix.mul_assoc]

/-- The exact overlap Gram cannot decrease when only the orthonormal trial span grows.

Project Koios declaration ID: `BG-TRIAL-LEM-002`.

Positivity means the squared overlap of every fixed reference direction is nondecreasing.
It does not imply strict increase, any particular spectral gap, or finite-precision rank. -/
lemma trialOverlap_gram_sub_posSemidef_of_nested [Fintype Small] [Fintype Large]
    [DecidableEq Small] [DecidableEq Large]
    (T : ComplexFrame Ambient Small) (U : ComplexFrame Ambient Large)
    (W : ComplexFrame Ambient Ref)
    (hT : IsOrthonormalFrame T) (hU : IsOrthonormalFrame U)
    (hfix : frameProjector U * T = T) :
    ((Uᴴ * W)ᴴ * (Uᴴ * W) - (Tᴴ * W)ᴴ * (Tᴴ * W)).PosSemidef := by
  rw [trialOverlap_gram_sub_eq_addedAction_gram T U W hT hU hfix]
  exact Matrix.posSemidef_conjTranspose_mul_self _

end ProjectKoios.BandGauge.Alignment
