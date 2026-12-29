/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.BandGauge.Foundations.HermitianEigenvaluePerturbation
public import ProjectKoios.BandGauge.Projection.OperatorModelComparison
public import ProjectKoios.Mathematics.Analysis.InnerProductSpace.Projection.Budget
import Mathlib.Topology.Algebra.Module.Star

/-!
# Ordered-spectrum optimization inside a fixed action budget

Compress the candidate operator in a prescribed frame, then compare every ordered
retained eigenvalue to its corresponding reference eigenvalue.

## i. Overview

This local BandGauge application combines Mathlib finite-dimensional projection and
ordered finite Hermitian eigenvalue perturbation. Finite real coefficients synthesize
Hermitian operators on a finite mesh. For fixed frames the training action budget uses the
unnormalized Euclidean distance to the stacked target. Orthonormal columns identify this
distance with the full intertwining residual; they are not needed for existence of a minimizer.
The spectral loss is the RMS over mesh points and all retained eigenvalues. It does not compare a selected subset of ambient eigenvalues.

## ii. Key results

- `continuous_orderedFieldSpectralRms`: no simple-spectrum or isolated-band condition is
  needed for continuity of the ordered RMS loss.
- `fixedFrameActionTarget_dist_sq`: the action budget measures the full intertwining
  residual, not just compressed mismatch.
- `exists_fixedFrame_orderedSpectrum_minimum`: at or above the least-action residual floor,
  an attained spectral threshold decides joint feasibility. Ties can be resolved by
  minimum action error; dependent coefficient columns are permitted.

## iii. Table of contents

- A. Loss and target conventions
- B. Action-budget specialization
- C. Proof schematic

## iv. References

`orderedHermitianEigenvalue_abs_sub_le_l2OperatorNorm` for ordered Weyl continuity and
`Submodule.exists_lexicographic_minimum_on_normBudget` for the compact prediction budget.

## C. Proof schematic

```mermaid
flowchart TD
    H[Real Hermitian model channels and fixed retained frames] --> A[Linear space of sampled actions]
    W[Reference Hermitian operators] --> Y[Embedded target action]
    A --> C[Retained compression determined by the action]
    C --> E[Ordered spectrum continuous by Weyl]
    E --> R[RMS over mesh and all retained levels]
    Y --> B[Compact action cap at or above least-squares floor]
    A --> B
    B --> M[Attained minimum and closest spectral tie]
    R --> M
    M --> P[Joint feasibility and Pareto-efficient model witness]
```
-/

@[expose] public section

open scoped Matrix Matrix.Norms.L2Operator

namespace ProjectKoios.BandGauge.Projection

open ProjectKoios.BandGauge.Alignment ProjectKoios.BandGauge.Foundations

variable {Mesh Ambient Retained Channel : Type*}
  [Fintype Mesh] [Fintype Ambient] [Fintype Retained] [DecidableEq Retained]

/-! ### A. Loss and target conventions -/

/-- Equal-weight spectral RMS on the supplied samples, counting all ordered levels
with multiplicity. Both Hermitian fields use the same energy origin and rank.

Project Koios declaration ID: `BG-SPECTRAL-BUDGET-DEF-001`.

The intended RMS convention is for nonempty sample and retained types. No band tracking,
occupation weights, energy alignment fit, or out-of-sample information is used. -/
noncomputable def orderedFieldSpectralRms
    (A B : Mesh → selfAdjoint (Matrix Retained Retained ℂ)) : ℝ :=
  Real.sqrt ((∑ k, ∑ j : Fin (Fintype.card Retained),
    (orderedHermitianEigenvalues (A k).property.isHermitian j -
      orderedHermitianEigenvalues (B k).property.isHermitian j) ^ 2) /
    (Fintype.card Mesh * Fintype.card Retained : ℝ))

/-- Perturbing the candidate field continuously changes its complete ordered RMS loss
relative to a fixed Hermitian reference. Repeated eigenvalues are allowed.

Project Koios declaration ID: `BG-SPECTRAL-BUDGET-LEM-001`. -/
lemma continuous_orderedFieldSpectralRms {X : Type*} [TopologicalSpace X]
    (A : X → Mesh → selfAdjoint (Matrix Retained Retained ℂ))
    (B : Mesh → selfAdjoint (Matrix Retained Retained ℂ))
    (hA : ∀ k, Continuous (A · k)) : Continuous (fun x => orderedFieldSpectralRms (A x) B) := by
  have he (j : Fin (Fintype.card Retained)) : Continuous
      (fun M : selfAdjoint (Matrix Retained Retained ℂ) =>
        orderedHermitianEigenvalues M.property.isHermitian j) := by
    apply (LipschitzWith.of_dist_le_mul (K := 1) ?_).continuous
    intro M N
    simp only [NNReal.coe_one, one_mul, dist_eq_norm]
    exact orderedHermitianEigenvalue_abs_sub_le_l2OperatorNorm
      M.property.isHermitian N.property.isHermitian j
  unfold orderedFieldSpectralRms
  apply Real.continuous_sqrt.comp
  exact (continuous_finsetSum _ fun k _ => continuous_finsetSum _ fun j _ =>
    (((he j).comp (hA k)).sub continuous_const).pow 2).div_const _

/-- The reference in action coordinates, obtained by lifting the retained reference
through the supplied orthonormal frames. Its observed action is `F k * B k`.

Project Koios declaration ID: `BG-SPECTRAL-BUDGET-DEF-002`. -/
noncomputable def fixedFrameActionTarget (F : Mesh → ComplexFrame Ambient Retained)
    (B : Mesh → selfAdjoint (Matrix Retained Retained ℂ)) :
    EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool) :=
  frameActionColumn F (fun k => F k * (B k : Matrix Retained Retained ℂ) * (F k)ᴴ)

/-- The squared unnormalized observation distance is the sum of squared Frobenius
norms of the full action discrepancies at the supplied orthonormal frames.

Project Koios declaration ID: `BG-SPECTRAL-BUDGET-LEM-002`.

Leakage is not dropped. Divide the squared distance by the number of supplied
samples times the retained rank for a per-sample, per-retained-column squared RMS. -/
lemma fixedFrameActionTarget_dist_sq (F : Mesh → ComplexFrame Ambient Retained)
    (hF : ∀ k, IsOrthonormalFrame (F k))
    (B : Mesh → selfAdjoint (Matrix Retained Retained ℂ))
    (H : Mesh → Matrix Ambient Ambient ℂ) :
    dist (fixedFrameActionTarget F B) (frameActionColumn F H) ^ 2 =
      ∑ k, ∑ i, ∑ j, ‖(H k * F k - F k * (B k : Matrix Retained Retained ℂ)) i j‖ ^ 2 := by
  let L : Mesh → Matrix Ambient Ambient ℂ :=
    fun k => F k * (B k : Matrix Retained Retained ℂ) * (F k)ᴴ
  have hL (k : Mesh) : L k * F k = F k * (B k : Matrix Retained Retained ℂ) := by
    change (F k * (B k : Matrix Retained Retained ℂ) * (F k)ᴴ) * F k = _
    rw [Matrix.mul_assoc, hF k, Matrix.mul_one]
  rw [dist_comm, dist_eq_norm]
  have hd : frameActionColumn F H - fixedFrameActionTarget F B =
      frameActionColumn F (fun k => H k - L k) := by
    apply WithLp.ofLp_injective 2
    funext q
    rcases q with ⟨k, i, j, part⟩
    cases part <;>
      simp [fixedFrameActionTarget, frameActionColumn, Matrix.sub_mul, L]
  rw [hd, norm_frameActionColumn_sq]
  simp only [Matrix.sub_mul, hL]

/-! ### B. Action-budget specialization -/

/-- Unstack the real and imaginary parts of a sampled action, in the same coordinates
as `frameActionColumn`. This decodes a rectangular observation, not an ambient operator.

Project Koios declaration ID: `BG-SPECTRAL-BUDGET-DEF-003`. -/
noncomputable def actionMatrix
    (x : EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool)) (k : Mesh) :
    Matrix Ambient Retained ℂ :=
  Matrix.of fun i j => ⟨x (k, i, j, false), x (k, i, j, true)⟩

omit [Fintype Mesh] [Fintype Ambient] [Fintype Retained] [DecidableEq Retained] in
private lemma continuous_actionMatrix (k : Mesh) : Continuous
    (fun x : EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool) => actionMatrix x k) := by
  apply continuous_matrix
  intro i j
  change Continuous (fun x : EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool) =>
    Complex.mk (x (k, i, j, false)) (x (k, i, j, true)))
  have hp := (PiLp.continuous_apply 2 (fun _ : Mesh × Ambient × Retained × Bool => ℝ)
    (k, i, j, false)).prodMk (PiLp.continuous_apply 2 _ (k, i, j, true))
  change Continuous (Complex.equivRealProdCLM.symm ∘
    (fun x : EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool) =>
      (x (k, i, j, false), x (k, i, j, true))))
  exact Complex.equivRealProdCLM.symm.continuous.comp hp

omit [Fintype Mesh] [Fintype Retained] [DecidableEq Retained] in
private lemma actionMatrix_frameActionColumn (F : Mesh → ComplexFrame Ambient Retained)
    (H : Mesh → Matrix Ambient Ambient ℂ) (k : Mesh) :
    actionMatrix (frameActionColumn F H) k = H k * F k := by
  ext i j; rfl

/-- Decode the retained compression from an action observation by multiplying on the
left by the frame adjoint. Taking the self-adjoint part extends this construction to
arbitrary observations and is redundant for actions of a Hermitian model.

Project Koios declaration ID: `BG-SPECTRAL-BUDGET-DEF-004`. -/
noncomputable def spectralCompression (F : Mesh → ComplexFrame Ambient Retained)
    (x : EuclideanSpace ℝ (Mesh × Ambient × Retained × Bool)) (k : Mesh) :
    selfAdjoint (Matrix Retained Retained ℂ) := selfAdjointPart ℝ ((F k)ᴴ * actionMatrix x k)

omit [Fintype Mesh] [Fintype Retained] [DecidableEq Retained] in
/-- On a Hermitian model action, decoding returns the original frame compression
without changing it by self-adjoint projection. The identity requires fixed frames,
not an exact invariant subspace or frame orthonormality.

Project Koios declaration ID: `BG-SPECTRAL-BUDGET-LEM-003`. -/
lemma spectralCompression_frameActionColumn (F : Mesh → ComplexFrame Ambient Retained)
    (H : Mesh → Matrix Ambient Ambient ℂ) (hH : ∀ k, (H k).IsHermitian) (k : Mesh) :
    spectralCompression F (frameActionColumn F H) k =
      ⟨compressOperator (F k) (H k),
        (Matrix.isHermitian_conjTranspose_mul_mul (F k) (hH k)).isSelfAdjoint⟩ := by
  unfold spectralCompression
  rw [actionMatrix_frameActionColumn, ← Matrix.mul_assoc]
  exact (Matrix.isHermitian_conjTranspose_mul_mul (F k) (hH k)).isSelfAdjoint.selfAdjointPart_apply ℝ

/-- For a fixed finite real Hermitian model and sampled frames, an
operator cap at or above the least-action residual floor admits a model attaining
minimum ordered spectral RMS over all retained levels. Among ties, one attains
minimum action distance. The same model witnesses feasibility whenever the second
budget is at least the attained spectral loss.

Project Koios declaration ID: `BG-SPECTRAL-BUDGET-THM-001`.

The two losses concern the same reference and the same fitted coefficient vector.
The predictor may have a kernel: compression and its spectrum factor through the
observed action. For orthonormal embeddings the action distance is the full physical
intertwining residual by `fixedFrameActionTarget_dist_sq`. The result does not require
simple eigenvalues or claim convexity, a closed spectral formula, or numerical attainment. -/
theorem exists_fixedFrame_orderedSpectrum_minimum
    (F : Mesh → ComplexFrame Ambient Retained)
    (H : Channel → Mesh → selfAdjoint (Matrix Ambient Ambient ℂ)) (S : Finset Channel)
    (B : Mesh → selfAdjoint (Matrix Retained Retained ℂ)) (b : ℝ)
    (hcap : let y := fixedFrameActionTarget F B
            let U := LinearMap.range (fixedFrameActionDesign F (fun c k => (H c k).val) S)
            dist y (U.starProjection y) ≤ b) :
    let D := fixedFrameActionDesign F (fun c k => (H c k).val) S
    let actionError := fun θ => dist (fixedFrameActionTarget F B) (D θ)
    let model := fun (θ : S → ℝ) k => ∑ c : S, θ c • H c k
    let A := fun θ k => (⟨compressOperator (F k) (model θ k).val,
        (Matrix.isHermitian_conjTranspose_mul_mul (F k)
          (model θ k).property.isHermitian).isSelfAdjoint⟩ :
            selfAdjoint (Matrix Retained Retained ℂ))
    let loss := fun θ => orderedFieldSpectralRms (A θ) B
    ∃ θ, actionError θ ≤ b ∧
      (∀ c : ℝ, (∃ η, actionError η ≤ b ∧ loss η ≤ c) ↔ loss θ ≤ c) ∧
      (∀ η, actionError η ≤ actionError θ → loss η ≤ loss θ →
        actionError η = actionError θ ∧ loss η = loss θ) := by
  intro D actionError model A loss
  let y := fixedFrameActionTarget F B
  let s := fun x => orderedFieldSpectralRms (spectralCompression F x) B
  have hc : Continuous s := continuous_orderedFieldSpectralRms _ _ fun k =>
    (continuous_selfAdjointPart ℝ _).comp (continuous_const.matrix_mul (continuous_actionMatrix k))
  have hA (η : S → ℝ) (k : Mesh) : spectralCompression F (D η) k = A η k := by
    have hD : D η = frameActionColumn F (fun q => (model η q).val) := by
      dsimp only [D, model]
      rw [fixedFrameActionDesign_apply]
      congr 1
      funext q
      simp
    rw [hD]
    exact spectralCompression_frameActionColumn F _ (fun q => (model η q).property.isHermitian) k
  have hfactor (η : S → ℝ) : loss η = s (D η) := by
    change orderedFieldSpectralRms (A η) B = orderedFieldSpectralRms (spectralCompression F (D η)) B
    rw [show A η = spectralCompression F (D η) from funext fun k => (hA η k).symm]
  obtain ⟨_, ⟨θ, rfl⟩, hθ, hcrit, heff⟩ :=
    (LinearMap.range D).exists_lexicographic_minimum_on_normBudget y b s hcap hc.continuousOn
  simp only [hfactor]
  refine ⟨θ, hθ, fun c => ?_, fun η => heff (D η) ⟨η, rfl⟩⟩
  rw [← hcrit c]
  constructor
  · rintro ⟨η, hb, hl⟩
    exact ⟨D η, ⟨η, rfl⟩, hb, hl⟩
  · rintro ⟨_, ⟨η, rfl⟩, hb, hl⟩
    exact ⟨η, hb, hl⟩

end ProjectKoios.BandGauge.Projection
