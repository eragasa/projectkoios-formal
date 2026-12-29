/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.BandGauge.Projection.OrderedSpectralBudget
public import ProjectKoios.BandGauge.Projection.OrderedSpectralRmsCompression

/-!
# Lipschitz control in fixed-frame action and coefficient coordinates

Ordered eigenvalues remain stable through crossings. The normalized loss changes
by at most the normalized full-action displacement at the same fixed frames.

## i. Overview

This local BandGauge estimate uses Mathlib Euclidean and Frobenius norms and the
existing ordered Hoffman–Wielandt inequality. The Hermitian-part extension of the
compression lets the constant apply even at centers outside the space of model
predictions. Both left multiplication by the adjoint of an orthonormal frame and
taking the Hermitian part are nonexpansive in Frobenius norm. Real active coefficients
carry a Euclidean metric; their additional factor is the induced norm of the sampled
action design. This does not bound a floating-point eigenvalue calculation, recover
coefficients, or certify a material fit.

## ii. Key results

- `orderedActionSpectralRms_abs_sub_le`: the Lipschitz bound in action coordinates
  with the same per-sample, per-retained-level normalization as the spectral loss.
- `lipschitzWith_fixedFrameCoefficientSpectralRms`: composing with a coefficient
  design multiplies the constant by its Euclidean operator norm.

## iii. Table of contents

- A. Ordered loss as a Euclidean distance
- B. Action observations and the contraction bound
- C. Coefficient-space specialization
- D. Proof schematic

## iv. References

`orderedHermitianEigenvalue_sqSum_le_entrywiseFrobenius` (Hoffman–Wielandt),
`frob_mul_le_op_mul_frob`, and Mathlib `abs_norm_sub_norm_le`.

## D. Proof schematic

```mermaid
flowchart TD
    X[Stacked action difference] --> A[Unstacking preserves Frobenius power]
    F[Left frame adjoint and Hermitian part] --> C[Contraction of compression differences]
    A --> C
    C --> H[Hoffman–Wielandt bounds every ordered spectrum difference together]
    H --> R[Reverse triangle inequality relative to one reference]
    R --> N[Divide by square root of sample count times retained rank]
    D[Euclidean coefficient design] --> S[Multiply the action-space constant by the design norm]
    N --> S
```
-/

@[expose] public section

open scoped Matrix Matrix.Norms.Frobenius

namespace ProjectKoios.BandGauge.Projection

open ProjectKoios.BandGauge.Alignment ProjectKoios.BandGauge.Foundations

variable {Mesh Ambient Retained Channel : Type*}
  [Fintype Mesh] [Fintype Ambient] [Fintype Retained] [DecidableEq Retained]

/-! ### A. Ordered loss as a Euclidean distance -/

private noncomputable def orderedSpectrumVector (A : Mesh → selfAdjoint (Matrix Retained Retained ℂ)) :
    EuclideanSpace ℝ (Mesh × Fin (Fintype.card Retained)) :=
  WithLp.toLp 2 fun q => orderedHermitianEigenvalues (A q.1).property.isHermitian q.2

private lemma orderedSpectrumVector_norm_sub_sq
    (A B : Mesh → selfAdjoint (Matrix Retained Retained ℂ)) :
    ‖orderedSpectrumVector A - orderedSpectrumVector B‖ ^ 2 = ∑ k,
      ∑ j : Fin (Fintype.card Retained),
        (orderedHermitianEigenvalues (A k).property.isHermitian j -
          orderedHermitianEigenvalues (B k).property.isHermitian j) ^ 2 := by
  rw [EuclideanSpace.real_norm_sq_eq, Fintype.sum_prod_type]
  rfl

private lemma orderedFieldSpectralRms_eq_norm
    (A B : Mesh → selfAdjoint (Matrix Retained Retained ℂ)) :
    orderedFieldSpectralRms A B = ‖orderedSpectrumVector A - orderedSpectrumVector B‖ /
      Real.sqrt (Fintype.card Mesh * Fintype.card Retained : ℝ) := by
  unfold orderedFieldSpectralRms
  rw [← orderedSpectrumVector_norm_sub_sq, Real.sqrt_div (sq_nonneg _),
    Real.sqrt_sq_eq_abs, abs_of_nonneg (norm_nonneg _)]

private lemma orderedSpectrumVector_norm_sub_sq_le
    (A B : Mesh → selfAdjoint (Matrix Retained Retained ℂ)) :
    ‖orderedSpectrumVector A - orderedSpectrumVector B‖ ^ 2 ≤
      ∑ k, matrixFrobeniusNorm ((A k).val - (B k).val) ^ 2 := by
  rw [orderedSpectrumVector_norm_sub_sq]
  refine Finset.sum_le_sum fun k _ => ?_
  rw [matrixFrobeniusNorm_sq_eq_sum_entry]
  exact orderedHermitianEigenvalue_sqSum_le_entrywiseFrobenius
    (A k).property.isHermitian (B k).property.isHermitian

/-! ### B. Action observations and the contraction bound -/

omit [Fintype Mesh] [Fintype Ambient] [Fintype Retained] [DecidableEq Retained] in
private lemma actionMatrix_sub (x y : EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool)) (k : Mesh) :
    actionMatrix (x - y) k = actionMatrix x k - actionMatrix y k := by
  ext i j; rfl

omit [DecidableEq Retained] in
private lemma sum_frob_actionMatrix_sq (x : EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool)) :
    (∑ k, matrixFrobeniusNorm (actionMatrix x k) ^ 2) = ‖x‖ ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq]
  simp_rw [matrixFrobeniusNorm_sq_eq_sum_entry]
  simp [actionMatrix, Fintype.sum_prod_type, pow_two,
    Complex.norm_mul_self_eq_normSq, Complex.normSq_apply, Real.norm_eq_abs, abs_mul_abs_self,
    add_comm]

private lemma frob_selfAdjointPart_le (M : Matrix Retained Retained ℂ) :
    matrixFrobeniusNorm (selfAdjointPart ℝ M).val ≤ matrixFrobeniusNorm M := by
  have h : (selfAdjointPart ℝ M).val = (1 / 2 : ℝ) • (M + Mᴴ) := by
    simp [selfAdjointPart_apply_coe, invOf_eq_inv, one_div, Matrix.star_eq_conjTranspose]
  rw [h]
  change ‖(1 / 2 : ℝ) • (M + Mᴴ)‖ ≤ ‖M‖
  rw [norm_smul, Real.norm_of_nonneg (by norm_num)]
  have hsum := frob_add_le M Mᴴ
  rw [frob_conjTranspose] at hsum
  change ‖M + Mᴴ‖ ≤ ‖M‖ + ‖M‖ at hsum
  linarith

omit [Fintype Mesh] in
private lemma frob_decoded_sub_le [DecidableEq Ambient] [Nonempty Retained]
    (F : Mesh → ComplexFrame Ambient Retained) (hF : ∀ k, IsOrthonormalFrame (F k))
    (x y : EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool)) (k : Mesh) :
    matrixFrobeniusNorm ((spectralCompression F x k).val - (spectralCompression F y k).val) ≤
      matrixFrobeniusNorm (actionMatrix (x - y) k) := by
  have hd : (spectralCompression F x k).val - (spectralCompression F y k).val =
      (selfAdjointPart ℝ ((F k)ᴴ * actionMatrix (x - y) k)).val := by
    unfold spectralCompression
    rw [actionMatrix_sub, Matrix.mul_sub, map_sub]
    rfl
  rw [hd]
  have hnorm := frame_opn_le_one (F k) (hF k)
  calc
    _ ≤ matrixFrobeniusNorm ((F k)ᴴ * actionMatrix (x - y) k) := frob_selfAdjointPart_le _
    _ ≤ matrixL2OperatorNorm (F k) * matrixFrobeniusNorm (actionMatrix (x - y) k) := by
      rw [← opn_conjTranspose (F k)]
      exact frob_mul_le_op_mul_frob _ _
    _ ≤ _ := by
      simpa only [one_mul] using mul_le_mul_of_nonneg_right hnorm (frob_nonneg _)

/-- The ordered spectral RMS relative to a fixed reference, evaluated in sampled
full-action coordinates. On an actual Hermitian action this is the loss after frame
compression; on arbitrary action vectors the compression is extended by taking its
self-adjoint part.

Project Koios declaration ID: `BG-SPECTRAL-LIP-DEF-001`. -/
noncomputable def orderedActionSpectralRms (F : Mesh → ComplexFrame Ambient Retained)
    (B : Mesh → selfAdjoint (Matrix Retained Retained ℂ))
    (x : EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool)) : ℝ :=
  orderedFieldSpectralRms (spectralCompression F x) B

/-- On a sampled Hermitian model action, the action-space loss is exactly the ordered
RMS of the model compression against the same retained reference.

Project Koios declaration ID: `BG-SPECTRAL-LIP-LEM-002`. -/
lemma orderedActionSpectralRms_frameActionColumn (F : Mesh → ComplexFrame Ambient Retained)
    (B : Mesh → selfAdjoint (Matrix Retained Retained ℂ))
    (H : Mesh → selfAdjoint (Matrix Ambient Ambient ℂ)) :
    orderedActionSpectralRms F B (frameActionColumn F (fun k => (H k).val)) =
      orderedFieldSpectralRms (fun k => ⟨compressOperator (F k) (H k).val,
        (compressOperator_isHermitian (F k) (H k).val (H k).property.isHermitian).isSelfAdjoint⟩) B := by
  unfold orderedActionSpectralRms
  congr 1
  funext k
  exact spectralCompression_frameActionColumn F _ (fun q => (H q).property.isHermitian) k

/-- With orthonormal frames, the difference in spectral RMS is at most the Euclidean
full-action displacement divided by the square root of the sample count times rank.
This includes repeated ordered eigenvalues and does not require coefficient injectivity.

Project Koios declaration ID: `BG-SPECTRAL-LIP-THM-001`.

The Hermitian-part extension gives the same constant off the model prediction space.
A nonempty mesh makes the RMS normalization meaningful. -/
theorem orderedActionSpectralRms_abs_sub_le [DecidableEq Ambient] [Nonempty Retained]
    (F : Mesh → ComplexFrame Ambient Retained) (hF : ∀ k, IsOrthonormalFrame (F k))
    (B : Mesh → selfAdjoint (Matrix Retained Retained ℂ))
    (x y : EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool)) :
    |orderedActionSpectralRms F B x - orderedActionSpectralRms F B y| ≤
      ‖x - y‖ / Real.sqrt (Fintype.card Mesh * Fintype.card Retained : ℝ) := by
  have hvec : ‖orderedSpectrumVector (spectralCompression F x) -
      orderedSpectrumVector (spectralCompression F y)‖ ≤ ‖x - y‖ := by
    rw [← sq_le_sq₀ (norm_nonneg _) (norm_nonneg _), ← sum_frob_actionMatrix_sq]
    refine (orderedSpectrumVector_norm_sub_sq_le _ _).trans (Finset.sum_le_sum fun k _ => ?_)
    exact (sq_le_sq₀ (frob_nonneg _) (frob_nonneg _)).2 (frob_decoded_sub_le F hF x y k)
  unfold orderedActionSpectralRms
  rw [orderedFieldSpectralRms_eq_norm, orderedFieldSpectralRms_eq_norm, ← sub_div, abs_div,
    abs_of_nonneg (Real.sqrt_nonneg _)]
  apply div_le_div_of_nonneg_right _ (Real.sqrt_nonneg _)
  refine (abs_norm_sub_norm_le _ _).trans ?_
  convert hvec using 2
  abel

/-- Reciprocal square root of the number of compared levels (all retained levels at
all samples). This converts unnormalized Euclidean action displacement to RMS units.

Project Koios declaration ID: `BG-SPECTRAL-LIP-DEF-002`. -/
noncomputable def actionSpectralLipschitzConstant (mesh rank : ℕ) : NNReal :=
  (NNReal.sqrt (mesh * rank))⁻¹

/-- Package the action estimate in Mathlib's Lipschitz interface for use by a regional
bound. For positive mesh size and rank the constant is the reciprocal RMS scale.

Project Koios declaration ID: `BG-SPECTRAL-LIP-LEM-001`. -/
lemma lipschitzWith_orderedActionSpectralRms [DecidableEq Ambient] [Nonempty Retained]
    (F : Mesh → ComplexFrame Ambient Retained) (hF : ∀ k, IsOrthonormalFrame (F k))
    (B : Mesh → selfAdjoint (Matrix Retained Retained ℂ)) :
    LipschitzWith (actionSpectralLipschitzConstant (Fintype.card Mesh) (Fintype.card Retained))
      (orderedActionSpectralRms F B) := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  rw [Real.dist_eq, dist_eq_norm]
  simpa [actionSpectralLipschitzConstant, div_eq_mul_inv, mul_comm] using
    orderedActionSpectralRms_abs_sub_le F hF B x y

/-! ### C. Coefficient-space specialization -/

/-- The fixed-frame action design acting on Euclidean active coefficients, rather
than the default product norm on coefficient functions. It leaves the sampled
coordinates and channel synthesis unchanged.

Project Koios declaration ID: `BG-SPECTRAL-LIP-DEF-003`. -/
noncomputable def euclideanFixedFrameActionDesign (F : Mesh → ComplexFrame Ambient Retained)
    (H : Channel → Mesh → Matrix Ambient Ambient ℂ) (S : Finset Channel) :
    EuclideanSpace ℝ S →L[ℝ] EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool) :=
  ((fixedFrameActionDesign F H S).comp
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : S => ℝ)).toLinearMap).toContinuousLinearMap

/-- The coefficient-space loss has the action-space Lipschitz constant times the
Euclidean operator norm of the fixed action design. Hermitian channel fields give
the actual compressed spectral loss; for other fields the action extension is used.

Project Koios declaration ID: `BG-SPECTRAL-LIP-THM-002`.

No injectivity or condition-number assumption is needed. This is not a certified
numerical estimate of the design norm. -/
theorem lipschitzWith_fixedFrameCoefficientSpectralRms [DecidableEq Ambient] [Nonempty Retained]
    (F : Mesh → ComplexFrame Ambient Retained) (hF : ∀ k, IsOrthonormalFrame (F k))
    (H : Channel → Mesh → Matrix Ambient Ambient ℂ) (S : Finset Channel)
    (B : Mesh → selfAdjoint (Matrix Retained Retained ℂ)) :
    let D := euclideanFixedFrameActionDesign F H S
    LipschitzWith (actionSpectralLipschitzConstant (Fintype.card Mesh) (Fintype.card Retained) * ‖D‖₊)
      (fun θ => orderedActionSpectralRms F B (D θ)) := by
  intro D
  exact (lipschitzWith_orderedActionSpectralRms F hF B).comp
    (LipschitzWith.of_dist_le_mul fun x y => D.dist_le_opNorm x y)

end ProjectKoios.BandGauge.Projection
