/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.BandGauge.Decision.FinitePareto
public import ProjectKoios.BandGauge.Projection.OrderedSpectralBudget
public import Mathlib.Data.Matrix.ColumnRowPartitioned

/-!
# An exact rank-$N$ Frobenius–spectrum Pareto example

One real coefficient sets both the retained spectrum and the coupling out of the
retained subspace. Even though the frame stays fixed, the two objectives disagree.

## i. Overview

This is a local BandGauge example using Mathlib block matrices and the exact ordered-spectrum
and full-action losses of `OrderedSpectralBudget`. The one-sample reference is the retained
identity and the ambient dimension is twice the nonzero retained rank. There is no material
input, sampled optimizer, or claim about unrestricted Hermitian model families.

## ii. Key results

- `actionLossSq_eq`: the squared action loss includes both the retained mismatch and leakage.
- `spectralLoss_eq`: all ordered compressed eigenvalues produce the loss `|θ - 1|`.
- `actionAdmissibleAmplitudes_eq_Icc`: completing the square identifies the action interval
  and its radius at a feasible cap.
- `paretoEfficient_iff`: the entire nondominated set is the closed interval `[1/2, 1]`.
- `exists_spectral_minimum_of_action_cap`: the cap-constrained optimum has a closed formula.
- `jointly_feasible_iff`: the closed formula decides both budgets for a single amplitude.

## iii. Table of contents

- A. Hermitian model and objective formulas
- B. Geometry of the action cap
- C. Exact tradeoff
- D. Proof schematic

## iv. References

`fixedFrameActionTarget_dist_sq` for the full-action Frobenius identity and
`Matrix.IsHermitian.eigenvalues_eq` for evaluating the ordered spectrum.

## D. Proof schematic

```mermaid
flowchart TD
    H[One parameter ties retained block to leakage block] --> F[Fixed-frame target mismatch has two blocks]
    H --> E[Scalar retained compression has repeated eigenvalues]
    F --> Q[Sum of two normalized squares]
    E --> S[Absolute spectral error]
    Q --> B[Action floor and budget radius give a closed interval]
    S --> M[Closest point in the interval to the spectral center]
    B --> M
    Q --> P[Action increases between the two endpoints]
    S --> R[Spectral error decreases between the endpoints]
    P --> A[Exact Pareto interval]
    R --> A
```
-/

@[expose] public section

open scoped Matrix
open ProjectKoios.BandGauge.Alignment ProjectKoios.BandGauge.Decision
open ProjectKoios.BandGauge.Foundations

namespace ProjectKoios.BandGauge.Projection.ParetoLeakageExample

variable (N : ℕ)

/-! ### A. Hermitian model and objective formulas -/

/-- Inclusion into the first of two equal-size ambient blocks; the second block is discarded.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-DEF-001`. -/
def frame : ComplexFrame (Fin N ⊕ Fin N) (Fin N) := Matrix.fromRows 1 0

/-- The same real amplitude multiplies the retained identity and both coupling blocks.
The discarded diagonal is zero. The tied coupling, not a moving gauge, causes the tradeoff.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-DEF-002`. -/
noncomputable def model (θ : ℝ) : selfAdjoint (Matrix (Fin N ⊕ Fin N) (Fin N ⊕ Fin N) ℂ) :=
  ⟨Matrix.fromBlocks (θ • 1) (θ • 1) (θ • 1) 0, by
    apply Matrix.IsHermitian.isSelfAdjoint
    change (Matrix.fromBlocks (θ • (1 : Matrix (Fin N) (Fin N) ℂ))
      (θ • 1) (θ • 1) 0)ᴴ = _
    simp [Matrix.fromBlocks_conjTranspose, Matrix.conjTranspose_smul]⟩

private lemma orthonormal_frame : IsOrthonormalFrame (frame N) := by
  unfold frame IsOrthonormalFrame
  rw [Matrix.conjTranspose_fromRows_eq_fromCols_conjTranspose,
    Matrix.fromCols_mul_fromRows]
  simp

private lemma model_mul_frame (θ : ℝ) : (model N θ).val * frame N =
    Matrix.fromRows (θ • 1) (θ • 1) := by
  simp [model, frame, Matrix.fromBlocks_mul_fromRows]

private lemma compress_model (θ : ℝ) : compressOperator (frame N) (model N θ).val = θ • 1 := by
  rw [compressOperator, Matrix.mul_assoc, model_mul_frame, frame,
    Matrix.conjTranspose_fromRows_eq_fromCols_conjTranspose, Matrix.fromCols_mul_fromRows]
  simp

/-- Full-action Frobenius power per retained level for one sample and retained reference `I`.
In particular the second ambient block contributes to the norm.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-DEF-003`. -/
noncomputable def actionLossSq (θ : ℝ) : ℝ :=
  dist (fixedFrameActionTarget (fun _ : Unit => frame N) (fun _ => 1))
    (frameActionColumn (fun _ : Unit => frame N) (fun _ => (model N θ).val)) ^ 2 / N

/-- Ordered RMS error after compressing in the fixed frame, using every retained level and
comparing to the identity without shifting the energy origin.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-DEF-004`. -/
noncomputable def spectralLoss (θ : ℝ) : ℝ :=
  orderedFieldSpectralRms (fun _ : Unit =>
    ⟨compressOperator (frame N) (model N θ).val,
      (Matrix.isHermitian_conjTranspose_mul_mul (frame N)
        (model N θ).property.isHermitian).isSelfAdjoint⟩) (fun _ => 1)

/-- The normalized action error is the squared spectral displacement plus the squared
leakage. Positive rank makes the per-mode normalization meaningful.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-LEM-001`. -/
lemma actionLossSq_eq (hN : 0 < N) (θ : ℝ) :
    actionLossSq N θ = (θ - 1) ^ 2 + θ ^ 2 := by
  unfold actionLossSq
  rw [fixedFrameActionTarget_dist_sq _ (fun _ => orthonormal_frame N)]
  simp only [Finset.univ_unique, Finset.sum_singleton, PUnit.default_eq_unit,
    model_mul_frame, selfAdjoint.val_one, Matrix.mul_one]
  rw [Fintype.sum_sum_type]
  let M : Matrix (Fin N ⊕ Fin N) (Fin N) ℂ := Matrix.fromRows (θ • 1) (θ • 1) - frame N
  change ((∑ i, ∑ j, ‖M (Sum.inl i) j‖ ^ 2) + (∑ i, ∑ j, ‖M (Sum.inr i) j‖ ^ 2)) / _ = _
  have h₁ (i : Fin N) : (∑ j : Fin N, ‖M (Sum.inl i) j‖ ^ 2) = (θ - 1) ^ 2 := by
    rw [Finset.sum_eq_single i]
    · simp [M, frame]
      rw [← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs, sq_abs]
    · intro j _ hj
      simp [M, frame, Ne.symm hj]
    · simp
  have h₂ (i : Fin N) : (∑ j : Fin N, ‖M (Sum.inr i) j‖ ^ 2) = θ ^ 2 := by
    rw [Finset.sum_eq_single i]
    · simp [M, frame, sq_abs]
    · intro j _ hj
      simp [M, frame, Ne.symm hj]
    · simp
  simp only [h₁, h₂, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  have hn : (N : ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hN)
  field_simp [hn]

private lemma eigenvalue_scalar_one {θ : ℝ} {M : Matrix (Fin N) (Fin N) ℂ} (hM : M.IsHermitian)
    (h : M = θ • 1) (j : Fin (Fintype.card (Fin N))) : orderedHermitianEigenvalues hM j = θ := by
  let i := Fintype.equivOfCardEq (Fintype.card_fin (Fintype.card (Fin N))) j
  have he := hM.eigenvalues_eq i
  rw [show M *ᵥ ⇑(hM.eigenvectorBasis i) = θ • ⇑(hM.eigenvectorBasis i) by
    simp [h, Matrix.smul_mulVec]] at he
  rw [dotProduct_comm] at he
  simp only [smul_dotProduct, ← EuclideanSpace.inner_eq_star_dotProduct,
    inner_self_eq_norm_sq_to_K, RCLike.smul_re, hM.eigenvectorBasis.orthonormal.1 i,
    mul_one, algebraMap.coe_one, one_pow, RCLike.one_re] at he
  simpa only [Matrix.IsHermitian.eigenvalues, i, Equiv.symm_apply_apply,
    orderedHermitianEigenvalues] using he

/-- Every compressed eigenvalue equals the same fitted scalar. Their complete ordered
RMS is therefore the absolute error of that scalar for every positive retained rank.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-LEM-002`. -/
lemma spectralLoss_eq (hN : 0 < N) (θ : ℝ) : spectralLoss N θ = |θ - 1| := by
  have hn : (N : ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hN)
  unfold spectralLoss orderedFieldSpectralRms
  have hI : (1 : Matrix (Fin N) (Fin N) ℂ) = (1 : ℝ) • 1 := by simp
  simp only [eigenvalue_scalar_one N _ (compress_model N θ),
    eigenvalue_scalar_one N _ hI, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    Fintype.card_unit, Nat.cast_one, one_mul, nsmul_eq_mul]
  rw [mul_div_cancel_left₀ _ hn, Real.sqrt_sq_eq_abs]

/-! ### B. Geometry of the action cap -/

/-- Names the two channels of the same model: squared action RMS (`false`) and
ordered spectral RMS (`true`). Squaring the former preserves its minimization order.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-DEF-005`. -/
noncomputable def objectives (θ : ℝ) (channel : Bool) : ℝ :=
  if channel then spectralLoss N θ else actionLossSq N θ

/-- The center of the action-loss sublevel intervals, in amplitude coordinates.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-DEF-006`. -/
noncomputable def actionCenter : ℝ := 1 / 2

/-- The minimum squared action RMS. This is a loss value, not an amplitude.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-DEF-007`. -/
noncomputable def actionFloorSq : ℝ := 1 / 2

/-- The amplitude reproducing the complete retained reference spectrum.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-DEF-008`. -/
noncomputable def spectralCenter : ℝ := 1

/-- How far the amplitude may move from `actionCenter` at a cap on squared action RMS.
This is a radius only at or above the action floor; below it the cap is empty.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-DEF-009`. -/
noncomputable def actionCapRadius (B : ℝ) : ℝ := Real.sqrt ((B - actionFloorSq) / 2)

/-- The candidate amplitudes satisfying the squared action RMS cap.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-DEF-010`. -/
noncomputable def actionAdmissibleAmplitudes (B : ℝ) : Set ℝ :=
  {θ | actionLossSq N θ ≤ B}

/-- At a feasible cap, the spectral center clipped to the upper end of the action interval.
No lower clipping is needed because the spectral center is to the right of the action center.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-DEF-011`. -/
noncomputable def budgetOptimalAmplitude (B : ℝ) : ℝ :=
  min spectralCenter (actionCenter + actionCapRadius B)

/-- Completing the square separates the irreducible action loss from the displacement
of a candidate from the least-action amplitude.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-LEM-003`. -/
lemma actionLossSq_eq_floor_add_sq (hN : 0 < N) (θ : ℝ) :
    actionLossSq N θ = actionFloorSq + 2 * (θ - actionCenter) ^ 2 := by
  rw [actionLossSq_eq N hN]
  unfold actionFloorSq actionCenter
  ring

/-- Above or at its floor, the action-only cap is the closed interval about the
least-action amplitude, including both boundary amplitudes.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-LEM-004`. -/
lemma actionAdmissibleAmplitudes_eq_Icc (hN : 0 < N) {B : ℝ} (hB : actionFloorSq ≤ B) :
    actionAdmissibleAmplitudes N B =
      Set.Icc (actionCenter - actionCapRadius B) (actionCenter + actionCapRadius B) := by
  have hr : 0 ≤ actionCapRadius B := Real.sqrt_nonneg _
  have hr₂ : actionCapRadius B ^ 2 = (B - actionFloorSq) / 2 :=
    Real.sq_sqrt (by linarith)
  ext θ
  change actionLossSq N θ ≤ B ↔
    actionCenter - actionCapRadius B ≤ θ ∧ θ ≤ actionCenter + actionCapRadius B
  rw [actionLossSq_eq_floor_add_sq N hN]
  calc
    _ ↔ (θ - actionCenter) ^ 2 ≤ actionCapRadius B ^ 2 := by
      rw [hr₂]
      constructor <;> intro h <;> linarith
    _ ↔ |θ - actionCenter| ≤ actionCapRadius B := by
      rw [← sq_abs (θ - actionCenter), sq_le_sq₀ (abs_nonneg _) hr]
    _ ↔ _ := by
      rw [abs_le]
      exact ⟨fun h => ⟨by linarith [h.1], by linarith [h.2]⟩,
        fun h => ⟨by linarith [h.1], by linarith [h.2]⟩⟩

/-! ### C. Exact tradeoff -/

private lemma action_center_le_spectral_center : actionCenter ≤ spectralCenter := by
  norm_num [actionCenter, spectralCenter]

private lemma action_center_strict (hN : 0 < N) {θ : ℝ} (hne : θ ≠ actionCenter) :
    actionLossSq N actionCenter < actionLossSq N θ := by
  rw [actionLossSq_eq_floor_add_sq N hN, actionLossSq_eq_floor_add_sq N hN]
  nlinarith [sq_pos_of_ne_zero (sub_ne_zero.mpr hne)]

private lemma action_strict_mono (hN : 0 < N) {x y : ℝ} (hx : actionCenter ≤ x) (hxy : x < y) :
    actionLossSq N x < actionLossSq N y := by
  rw [actionLossSq_eq_floor_add_sq N hN, actionLossSq_eq_floor_add_sq N hN]
  have h : (x - actionCenter) ^ 2 < (y - actionCenter) ^ 2 :=
    pow_lt_pow_left₀ (sub_lt_sub_right hxy _) (sub_nonneg.mpr hx) (by decide)
  linarith

private lemma spectral_strict_anti (hN : 0 < N) {x y : ℝ} (hy : y ≤ spectralCenter) (hxy : x < y) :
    spectralLoss N y < spectralLoss N x := by
  rw [spectralLoss_eq N hN, spectralLoss_eq N hN]
  change |y - spectralCenter| < |x - spectralCenter|
  rw [abs_of_nonpos (sub_nonpos.mpr hy), abs_of_nonpos (sub_nonpos.mpr (hxy.le.trans hy))]
  linarith

private lemma dominates_of_action_lt {x y : ℝ} (ha : actionLossSq N x < actionLossSq N y)
    (hs : spectralLoss N x ≤ spectralLoss N y) : Dominates (objectives N) x y :=
  ⟨fun b => by cases b; exact ha.le; exact hs, ⟨false, ha⟩⟩

/-- For the complete compressed spectrum versus the full-action Frobenius norm, exactly
`[1/2, 1]` is Pareto efficient among all real amplitudes. The operator channel uses
squared RMS, which preserves the ordering of the nonnegative Frobenius RMS.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-THM-001`. -/
theorem paretoEfficient_iff (hN : 0 < N) (θ : ℝ) :
    ParetoEfficient (fun x (channel : Bool) =>
      if channel then spectralLoss N x else actionLossSq N x) θ ↔ 1 / 2 ≤ θ ∧ θ ≤ 1 := by
  change ParetoEfficient (objectives N) θ ↔ actionCenter ≤ θ ∧ θ ≤ spectralCenter
  constructor
  · intro hp
    constructor
    · refine le_of_not_gt fun h => hp actionCenter ?_
      exact dominates_of_action_lt N (action_center_strict N hN h.ne)
        (spectral_strict_anti N hN action_center_le_spectral_center h).le
    · refine le_of_not_gt fun h => hp spectralCenter ?_
      refine dominates_of_action_lt N (action_strict_mono N hN action_center_le_spectral_center h) ?_
      simp [spectralLoss_eq N hN, spectralCenter]
  · rintro ⟨h₀, h₁⟩ y ⟨hw, b, hb⟩
    have hle : y ≤ θ := le_of_not_gt fun h =>
      (not_le_of_gt (action_strict_mono N hN h₀ h)) (hw false)
    have hge : θ ≤ y := le_of_not_gt fun h =>
      (not_le_of_gt (spectral_strict_anti N hN h₁ h)) (hw true)
    rw [le_antisymm hle hge] at hb
    exact lt_irrefl _ hb

/-- The clipped spectral center lies in the action interval and minimizes spectral RMS
there. Its residual is the distance from the spectral center to the interval.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-LEM-005`.

Requires a cap at or above the squared action floor. -/
lemma budgetOptimalAmplitude_spec (hN : 0 < N) {B : ℝ} (hB : actionFloorSq ≤ B) :
    budgetOptimalAmplitude B ∈ actionAdmissibleAmplitudes N B ∧
      spectralLoss N (budgetOptimalAmplitude B) =
        max 0 (spectralCenter - (actionCenter + actionCapRadius B)) ∧
      IsMinOn (spectralLoss N) (actionAdmissibleAmplitudes N B) (budgetOptimalAmplitude B) := by
  let upper := actionCenter + actionCapRadius B
  have hr : 0 ≤ actionCapRadius B := Real.sqrt_nonneg _
  have hlo : actionCenter ≤ budgetOptimalAmplitude B :=
    le_min action_center_le_spectral_center (le_add_of_nonneg_right hr)
  have hhi : budgetOptimalAmplitude B ≤ upper := min_le_right ..
  have hc : budgetOptimalAmplitude B ≤ spectralCenter := min_le_left ..
  have hmem : budgetOptimalAmplitude B ∈ actionAdmissibleAmplitudes N B := by
    rw [actionAdmissibleAmplitudes_eq_Icc N hN hB]
    exact ⟨by linarith, hhi⟩
  have hval : spectralLoss N (budgetOptimalAmplitude B) = max 0 (spectralCenter - upper) := by
    rw [spectralLoss_eq N hN]
    change |budgetOptimalAmplitude B - spectralCenter| = _
    rw [abs_of_nonpos (sub_nonpos.mpr hc)]
    change -(min spectralCenter upper - spectralCenter) = _
    by_cases h : upper ≤ spectralCenter
    · rw [min_eq_right h, max_eq_right (sub_nonneg.mpr h)]
      ring
    · rw [min_eq_left (le_of_not_ge h), max_eq_left (sub_nonpos.mpr (le_of_not_ge h)), sub_self, neg_zero]
  refine ⟨hmem, hval, fun η hη => ?_⟩
  rw [actionAdmissibleAmplitudes_eq_Icc N hN hB] at hη
  have hηhi : η ≤ upper := hη.2
  change spectralLoss N (budgetOptimalAmplitude B) ≤ spectralLoss N η
  rw [hval, spectralLoss_eq N hN]
  change max 0 (spectralCenter - upper) ≤ |η - spectralCenter|
  exact max_le (abs_nonneg _) ((by linarith : spectralCenter - upper ≤ -(η - spectralCenter)).trans
    (neg_le_abs _))

/-- At or above the squared-Frobenius floor one half, the globally least spectral RMS
is the distance from `1` to the admissible amplitude interval. The witness is explicit;
no sampling of candidate amplitudes is needed.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-THM-002`. -/
theorem exists_spectral_minimum_of_action_cap (hN : 0 < N) (B : ℝ) (hB : 1 / 2 ≤ B) :
    ∃ θ, actionLossSq N θ ≤ B ∧
      spectralLoss N θ = max 0 (1 / 2 - Real.sqrt ((B - 1 / 2) / 2)) ∧
      ∀ η, actionLossSq N η ≤ B → spectralLoss N θ ≤ spectralLoss N η := by
  obtain ⟨hmem, hval, hmin⟩ := budgetOptimalAmplitude_spec N hN hB
  refine ⟨budgetOptimalAmplitude B, hmem, ?_, fun _ hη => hmin hη⟩
  rw [hval]
  change max 0 (1 - (1 / 2 + actionCapRadius B)) = max 0 (1 / 2 - actionCapRadius B)
  congr 1
  ring

/-- A single amplitude meets both budgets exactly when the squared operator cap reaches
its floor and the spectral cap reaches the explicit constrained minimum.

Project Koios declaration ID: `BG-PARETO-EXAMPLE-THM-003`.

The first budget is a cap on squared action RMS, not a cap on its square root. -/
theorem jointly_feasible_iff (hN : 0 < N) (B S : ℝ) :
    (∃ θ, actionLossSq N θ ≤ B ∧ spectralLoss N θ ≤ S) ↔
      1 / 2 ≤ B ∧ max 0 (1 / 2 - Real.sqrt ((B - 1 / 2) / 2)) ≤ S := by
  constructor
  · rintro ⟨θ, hθ, hS⟩
    have hB : actionFloorSq ≤ B := by
      rw [actionLossSq_eq_floor_add_sq N hN] at hθ
      linarith [sq_nonneg (θ - actionCenter)]
    obtain ⟨x, _, hx, hmin⟩ := exists_spectral_minimum_of_action_cap N hN B hB
    exact ⟨hB, hx ▸ (hmin θ hθ).trans hS⟩
  · rintro ⟨hB, hS⟩
    obtain ⟨x, hBx, hx, _⟩ := exists_spectral_minimum_of_action_cap N hN B hB
    exact ⟨x, hBx, hx ▸ hS⟩

end ProjectKoios.BandGauge.Projection.ParetoLeakageExample
