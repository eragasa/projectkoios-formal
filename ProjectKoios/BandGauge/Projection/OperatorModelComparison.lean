/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
public import ProjectKoios.BandGauge.Projection.CompressionEigenpairs
public import ProjectKoios.Mathematics.Analysis.InnerProductSpace.Projection.NestedResidual

/-!
# Comparison of nested operator models through fixed frames

The observed column of a parameter is its operator action on a supplied retained frame.

## i. Overview

This is a local BandGauge application of Mathlib finite real linear combinations and
Euclidean orthogonal projection. Each active parameter multiplies a fixed matrix field.
At each mesh point the ambient model acts on the supplied embedding of the reference
coordinates. Fit targets are stacked in the same real coordinates; any common fixed
background or fixed energy shift is subtracted before fitting. The mesh, frames, weights
(here unit weights), and background stay fixed between rungs. The subspace estimates a
represented operator action, not the spectrum of a parameter-dependent eigenspace.

## ii. Key results

- `intertwiningResidual_gram_eq`: coordinate mismatch and discarded action split exactly.
- `exists_isHermitian_compressOperator_eq_zero_mul_eq`: a discarded direction is invisible
  to compression but is detected by the full action.
- `fixedFrameActionDesign_injective_iff`: exact identifiability means independent columns.
- `fixedFrameActionDesign_nested_residual_sq`: the squared training improvement is the
  squared change of the closest action prediction.

## iii. Table of contents

- A. Operator-action comparison
- B. Fixed-frame model ladder
- C. Proof schematic

## iv. References

Mathlib `Fintype.linearCombination`, for a finite real design, and
`Submodule.dist_starProjection_eq_infDist`, for least squares in the prediction space.
The companion `BG-MODEL-DESIGN-THM-002-fixed-embedding-model-ladder.tex` explains the fixed-frame
assumption and the difference between training gain and generalization.

## C. Proof schematic

```mermaid
flowchart TD
    F[Fixed retained embedding] --> D[Retained action and discarded leakage]
    G[Frame Gram is identity] --> D
    D --> Q[Orthogonal Gram decomposition of the target mismatch]
    G --> H[Hermitian off-block witness invisible to compression]
    K[Nonzero discarded action orthogonal to frame columns] --> H
    M[Real parameter fields on one finite mesh] --> C[Stacked action columns]
    F --> C
    C --> I[Independent columns exactly when parameters are identifiable]
    C --> N[Nested active sets give nested prediction spaces]
    N --> P[Squared training gain equals squared prediction displacement]
```
-/

@[expose] public section

open scoped Matrix

namespace ProjectKoios.BandGauge.Projection

open ProjectKoios.BandGauge.Alignment

variable {Ambient Retained : Type*} [Fintype Ambient]

/-! ### A. Operator-action comparison -/

/-- The squared operator-action mismatch separates into compressed mismatch and leakage.

Project Koios declaration ID: `BG-PROJECTION-THM-030`.

The identity holds at the level of Gram matrices for an orthonormal embedding, so its trace
also gives the squared Frobenius decomposition. Neither operator needs to be Hermitian. -/
theorem intertwiningResidual_gram_eq [Fintype Retained] [DecidableEq Retained]
    (F : ComplexFrame Ambient Retained) (H : Matrix Ambient Ambient ℂ)
    (B : Matrix Retained Retained ℂ) (hF : IsOrthonormalFrame F) :
    (H * F - F * B)ᴴ * (H * F - F * B) =
      (compressOperator F H - B)ᴴ * (compressOperator F H - B) +
        (frameCompressionLeakage F H)ᴴ * frameCompressionLeakage F H := by
  let D := compressOperator F H - B
  let L := frameCompressionLeakage F H
  have hR : H * F - F * B = F * D + L := by
    dsimp only [D, L, frameCompressionLeakage]
    rw [Matrix.mul_sub]
    abel
  have hL : Fᴴ * L = 0 := conjTranspose_mul_frameCompressionLeakage_eq_zero F H hF
  have hL' : Lᴴ * F = 0 := by
    simpa only [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
      Matrix.conjTranspose_zero] using congrArg Matrix.conjTranspose hL
  rw [hR, Matrix.conjTranspose_add, Matrix.conjTranspose_mul, Matrix.mul_add,
    Matrix.add_mul, Matrix.add_mul]
  rw [Matrix.mul_assoc Dᴴ Fᴴ (F * D), ← Matrix.mul_assoc Fᴴ F D, hF, Matrix.one_mul,
    Matrix.mul_assoc Dᴴ Fᴴ L, hL, Matrix.mul_zero, ← Matrix.mul_assoc Lᴴ F D,
    hL', Matrix.zero_mul, zero_add, add_zero]

/-- Taking the trace of the residual Gram gives the squared Frobenius decomposition.

Project Koios declaration ID: `BG-PROJECTION-LEM-022`.

The equality uses the unnormalized Gram trace at one frame; there is no averaging over
samples, normalization by the retained rank, or assumption of zero leakage. -/
lemma intertwiningResidual_trace_eq [Fintype Retained] [DecidableEq Retained]
    (F : ComplexFrame Ambient Retained) (H : Matrix Ambient Ambient ℂ)
    (B : Matrix Retained Retained ℂ) (hF : IsOrthonormalFrame F) :
    Matrix.trace ((H * F - F * B)ᴴ * (H * F - F * B)) =
      Matrix.trace ((compressOperator F H - B)ᴴ * (compressOperator F H - B)) +
        Matrix.trace ((frameCompressionLeakage F H)ᴴ * frameCompressionLeakage F H) := by
  rw [intertwiningResidual_gram_eq F H B hF, Matrix.trace_add]

/-- A nonzero action into the discarded subspace can be invisible in compressed coordinates.

Project Koios declaration ID: `BG-PROJECTION-THM-031`.

The supplied discarded action is realized by a Hermitian off-block operator. Its compression
is zero but the operator acting on the retained frame is nonzero. This does not assert that
any particular restricted family contains the off-block witness. -/
theorem exists_isHermitian_compressOperator_eq_zero_mul_eq [Fintype Retained] [DecidableEq Retained]
    (F : ComplexFrame Ambient Retained) (K : Matrix Ambient Retained ℂ)
    (hF : IsOrthonormalFrame F) (hK : Fᴴ * K = 0) (hne : K ≠ 0) :
    ∃ H : Matrix Ambient Ambient ℂ, H.IsHermitian ∧ compressOperator F H = 0 ∧
      H * F = K ∧ H * F ≠ 0 := by
  let H := F * Kᴴ + K * Fᴴ
  have hK' : Kᴴ * F = 0 := by
    simpa only [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
      Matrix.conjTranspose_zero] using congrArg Matrix.conjTranspose hK
  have hHF : H * F = K := by
    rw [show H = F * Kᴴ + K * Fᴴ from rfl, Matrix.add_mul, Matrix.mul_assoc F,
      Matrix.mul_assoc K, hK', hF, Matrix.mul_zero, Matrix.mul_one, zero_add]
  refine ⟨H, ?_, ?_, hHF, hHF.symm ▸ hne⟩
  · change Hᴴ = H
    simp [H, add_comm]
  · rw [compressOperator, Matrix.mul_assoc, hHF, hK]

/-! ### B. Fixed-frame model ladder -/

variable {Mesh Channel : Type*}

/-- A real observation vector for a sampled ambient operator acting on fixed embeddings.

Project Koios declaration ID: `BG-MODEL-DESIGN-DEF-001`.

The last Boolean indexes the real (`false`) and imaginary (`true`) parts of each entry.
Unit observation weights give the Euclidean metric on this finite list, with no division
by mesh size. Frames need not be orthonormal for the coordinate construction. -/
noncomputable def frameActionColumn (F : Mesh → ComplexFrame Ambient Retained)
    (H : Mesh → Matrix Ambient Ambient ℂ) :
    EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool) :=
  WithLp.toLp 2 fun q =>
    let a := (H q.1 * F q.1) q.2.1 q.2.2.1
    if q.2.2.2 then a.im else a.re

/-- Stacking real and imaginary parts preserves the sum of squared Frobenius actions.

Project Koios declaration ID: `BG-MODEL-DESIGN-LEM-002`.

Each sampled matrix entry contributes once, with no normalization by the number of points. -/
lemma norm_frameActionColumn_sq [Fintype Mesh] [Fintype Retained]
    (F : Mesh → ComplexFrame Ambient Retained)
    (H : Mesh → Matrix Ambient Ambient ℂ) :
    ‖frameActionColumn F H‖ ^ 2 = ∑ k, ∑ i, ∑ j, ‖(H k * F k) i j‖ ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq]
  simp [frameActionColumn, Fintype.sum_prod_type, pow_two, Complex.norm_mul_self_eq_normSq,
    Complex.normSq_apply, add_comm]

/-- Synthesize the unit-weight action prediction from the real active coefficients.

Project Koios declaration ID: `BG-MODEL-DESIGN-DEF-002`.

An inactive channel is absent rather than estimated. All active columns are generated
from the same supplied frame field. The map acts on deviations from any fixed background. -/
noncomputable def fixedFrameActionDesign (F : Mesh → ComplexFrame Ambient Retained)
    (H : Channel → Mesh → Matrix Ambient Ambient ℂ) (S : Finset Channel) :
    (S → ℝ) →ₗ[ℝ] EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool) :=
  Fintype.linearCombination ℝ fun c : S => frameActionColumn F (H c)

/-- The design prediction is exactly the sampled action of the synthesized operator field.

Project Koios declaration ID: `BG-MODEL-DESIGN-LEM-003`.

The embedding does not depend on the fitted coefficients; the identity need not hold
if the frame is reselected after each coefficient update. -/
lemma fixedFrameActionDesign_apply (F : Mesh → ComplexFrame Ambient Retained)
    (H : Channel → Mesh → Matrix Ambient Ambient ℂ) (S : Finset Channel) (θ : S → ℝ) :
    fixedFrameActionDesign F H S θ = frameActionColumn F (fun k => ∑ c : S, θ c • H c k) := by
  apply WithLp.ofLp_injective 2
  funext q
  rcases q with ⟨k, i, j, part⟩
  cases part <;>
    simp [fixedFrameActionDesign, Fintype.linearCombination_apply, frameActionColumn,
      WithLp.ofLp_sum, Matrix.sum_mul]

/-- The finite observed action determines every active real coefficient exactly when the
selected action columns are linearly independent over the reals.

Project Koios declaration ID: `BG-MODEL-DESIGN-THM-001`.

This is an exact identifiability statement for the fixed sample representation. It gives
neither a smallest-singular-value bound nor identifiability from energies alone. -/
theorem fixedFrameActionDesign_injective_iff
    (F : Mesh → ComplexFrame Ambient Retained)
    (H : Channel → Mesh → Matrix Ambient Ambient ℂ) (S : Finset Channel) :
    Function.Injective (fixedFrameActionDesign F H S) ↔
      LinearIndependent ℝ (fun c : S => frameActionColumn F (H c)) :=
  linearIndependent_iff_injective_fintypeLinearCombination.symm

/-- The range of a smaller active set is included in that of a larger active set.

Project Koios declaration ID: `BG-MODEL-DESIGN-LEM-001`.

Shared channels have identical columns; a changed frame, constraint, or channel
normalization is not modeled by active-set inclusion alone. -/
lemma fixedFrameActionDesign_range_mono (F : Mesh → ComplexFrame Ambient Retained)
    (H : Channel → Mesh → Matrix Ambient Ambient ℂ) {S T : Finset Channel} (hST : S ⊆ T) :
    LinearMap.range (fixedFrameActionDesign F H S) ≤
      LinearMap.range (fixedFrameActionDesign F H T) := by
  rw [fixedFrameActionDesign, fixedFrameActionDesign, Fintype.range_linearCombination,
    Fintype.range_linearCombination]
  apply Submodule.span_mono
  rintro _ ⟨c, rfl⟩
  exact ⟨⟨c, hST c.property⟩, rfl⟩

/-- On nested model rungs, the best squared training residual saves exactly the squared
shift in the predicted action vector.

Project Koios declaration ID: `BG-MODEL-DESIGN-THM-002`.

The closest predictions lie in the two finite-dimensional ranges. The target, sampled
frame and Euclidean training metric are the same for both. The saving can be zero even
with more parameters; the result makes no claim on a different test set. -/
theorem fixedFrameActionDesign_nested_residual_sq [Fintype Mesh] [Fintype Retained]
    (F : Mesh → ComplexFrame Ambient Retained)
    (H : Channel → Mesh → Matrix Ambient Ambient ℂ) {S T : Finset Channel} (hST : S ⊆ T)
    (y : EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool)) :
    let U := LinearMap.range (fixedFrameActionDesign F H S)
    let V := LinearMap.range (fixedFrameActionDesign F H T)
    Metric.infDist y U ^ 2 = Metric.infDist y V ^ 2 +
      ‖V.starProjection y - U.starProjection y‖ ^ 2 := by
  dsimp only
  rw [← Submodule.dist_starProjection_eq_infDist, ← Submodule.dist_starProjection_eq_infDist]
  simp only [dist_eq_norm]
  exact Submodule.norm_sub_starProjection_sq_eq_of_le _ _
    (fixedFrameActionDesign_range_mono F H hST) y

end ProjectKoios.BandGauge.Projection
