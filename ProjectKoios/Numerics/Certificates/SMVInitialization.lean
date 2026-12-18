/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Numerics.Certificates.ComplexBinary64
public import ProjectKoios.Papers.SouzaMarzariVanderbilt2001.InitializationWitness

/-!
# Certificates for the projected-trial initial frame

Check logical complex words against a fixed trial-selected frame and squared error budget.

## i. Overview

Given logical binary64 words for the outer frame, ordered trials, candidate, and a root witness,
recompute the projected Gram and trials in rational complex arithmetic. The exact-root check
charges only the squared reconstruction residual. The separate approximate-root check requires
an independent positive overlap floor and charges both the reconstruction and square residuals.

## ii. Key results

- `Certificate.check`: check finite words, the source Gram and exact square, a positive scalar
  root floor with a supplied Gram factor, and the squared reconstruction budget.
- `Certificate.check_sound`: acceptance bounds the decoded candidate's squared Frobenius error
  from the specific Löwdin initial frame determined by the decoded inputs.
- `ApproximateRootCertificate.check`: check the additional overlap witness and both residual bounds.
- `ApproximateRootCertificate.check_sound`: the same frame-error conclusion with a nonexact root.

## iii. Table of contents

- A. Logical boundary
- B. Approximate-root contract
- C. Proof schematic

## iv. References

- `ComplexBinary64.lean` for exact rational/complex word correspondence.
- `InitializationWitness.lean`, `SMV2001-INITIALIZATION-THM-001/002`, for the two error bounds.

## A. Logical boundary

Dimensions and coordinate order are supplied with the logical word matrices. The floor certificate
is an untrusted rational Gram factor, not an eigensolver. A slightly nonorthonormal outer frame or
an approximate root may be rejected even for a plausible candidate. Acceptance does not bind
these words to a runtime call and does not assert exact candidate orthonormality.

## B. Approximate-root contract

The two checkers share the logical word data and squared error budget. The approximate-root
checker separately verifies a strictly positive floor on the recomputed overlap, not on the
square of the root witness. It checks nonnegative rational upper bounds for both residual norms
by comparing their squares. It makes no claim that the witness came from a rounding operation.

## C. Proof schematic

```mermaid
flowchart TD
    words[Finite canonical complex binary64 words]
    exact[Rational matrix arithmetic with exact complex meaning]
    hypotheses[Outer Gram identity, root square and positive root floor]
    residual[Recomputed reconstruction residual within squared budget]
    overlap[Independent positive floor on decoded overlap]
    root[Positive floor on approximate root]
    both[Check both residual enclosures and their combined budget]
    sound[Error bound against the specific decoded-input initial frame]
    words --> exact --> hypotheses --> sound
    exact --> residual --> sound
    exact --> overlap --> sound
    exact --> root --> both --> sound
```
-/

@[expose] public section

open scoped ComplexOrder Matrix MatrixOrder Matrix.Norms.Frobenius
open Matrix

namespace ProjectKoios.Numerics.Certificates.SMVInitialization

open ComplexBinary64
open ProjectKoios.BandGauge.Alignment (IsOrthonormalFrame)
open ProjectKoios.Papers.SouzaMarzariVanderbilt2001

/-- Logical data for the exact-root initialization check, including untrusted auxiliary floor
and budget data. The squared budget is for the candidate's distance to the exact frame, not the
raw reconstruction residual.
Project Koios declaration ID: `NUMERICS-SMV-INIT-DEF-001`. -/
structure Certificate (ambient outer retained floorRows : ℕ) where
  /-- Supplied outer-frame words, in the logical ambient basis. -/
  outerFrame : Words ambient outer
  /-- Supplied trial words, in the intended trial-column order. -/
  trials : Words ambient retained
  /-- Supplied candidate words, not an independently supplied projector. -/
  candidate : Words ambient retained
  /-- Supplied root witness words in trial coordinates. -/
  root : Words retained retained
  /-- Exact rational factor for the shift of the root by the scalar floor. -/
  floorFactor : Matrix (Fin floorRows) (Fin retained) Exact
  /-- Strictly positive scalar floor for the root. -/
  floor : ℚ
  /-- Allowed squared Frobenius frame error. -/
  toleranceSq : ℚ

/-- The rational sum of squared complex magnitudes for the reconstruction budget, computed
without square roots.
Project Koios declaration ID: `NUMERICS-SMV-INIT-DEF-002`. -/
def residualPower {m n : ℕ} (E : Matrix (Fin m) (Fin n) Exact) : ℚ :=
  ∑ i, ∑ j, ((E i j).re ^ 2 + (E i j).im ^ 2)

/-- Check the supplied words and witness against recomputed source quantities. The Gram factor
verifies the root shift is positive semidefinite and thus also implies Hermiticity. Rejection
does not replace a candidate, regularize a deficient overlap or change the budget.
Project Koios declaration ID: `NUMERICS-SMV-INIT-DEF-003`. -/
def Certificate.check {d m n k : ℕ} (c : Certificate d m n k) : Bool :=
  let B := decode c.outerFrame
  let T := decode c.trials
  let F := decode c.candidate
  let R := decode c.root
  let A := Bᴴ * T
  let X := B * A
  decide (valid c.outerFrame = true ∧ valid c.trials = true ∧ valid c.candidate = true ∧
    valid c.root = true ∧ Bᴴ * B = 1 ∧ 0 < c.floor ∧ 0 ≤ c.toleranceSq ∧ R * R = Aᴴ * A ∧
    R - Matrix.diagonal (fun _ => (⟨c.floor, 0⟩ : Exact)) = c.floorFactorᴴ * c.floorFactor ∧
    residualPower (F * R - X) ≤ c.floor ^ 2 * c.toleranceSq)

private lemma power_eq_norm_sq {m n : ℕ} (E : Matrix (Fin m) (Fin n) Exact) :
    (residualPower E : ℝ) = ‖E.map embed‖ ^ 2 := by
  rw [Matrix.frobenius_norm_def, ← Real.sqrt_eq_rpow, Real.sq_sqrt (by positivity)]
  simp only [residualPower, Rat.cast_sum, Rat.cast_add, Rat.cast_pow, Real.rpow_two,
    Matrix.map_apply, embed_apply, Complex.sq_norm, Complex.normSq_apply]
  simp only [pow_two]

private lemma map_floor {n : ℕ} (ρ : ℚ) :
    (Matrix.diagonal (fun _ : Fin n => (⟨ρ, 0⟩ : Exact))).map embed =
      (ρ : ℝ) • (1 : Matrix (Fin n) (Fin n) ℂ) := by
  ext i j
  by_cases h : i = j
  · subst j
    simp [Algebra.smul_def]
  · simp [h]

/-- Acceptance proves the exact outer-frame condition, the positive semidefinite root shift,
exact reconstruction of the projected Gram by squaring the root, and the squared Frobenius bound
on the decoded candidate. This theorem concerns the supplied words only; it neither authenticates
a producer nor infers exact orthonormality of the returned candidate.
Project Koios declaration ID: `NUMERICS-SMV-INIT-THM-001`. -/
theorem Certificate.check_sound {d m n k : ℕ} {c : Certificate d m n k}
    (h : c.check = true) :
    IsOrthonormalFrame (denote c.outerFrame) ∧ 0 < (c.floor : ℝ) ∧
    (denote c.root - (c.floor : ℝ) • (1 : Matrix (Fin n) (Fin n) ℂ)).PosSemidef ∧
    denote c.root * denote c.root = projectedTrialOverlap (denote c.outerFrame) (denote c.trials) ∧
    ‖denote c.candidate - lowdinInitialFrame (denote c.outerFrame) (denote c.trials)‖ ^ 2 ≤
      (c.toleranceSq : ℝ) := by
  simp only [Certificate.check, decide_eq_true_eq] at h
  obtain ⟨hB, hT, hF, hR, hOuter, hpos, _, hSquare, hGram, hBudget⟩ := h
  have hBmap := map_decode_eq_denote hB
  have hTmap := map_decode_eq_denote hT
  have hFmap := map_decode_eq_denote hF
  have hRmap := map_decode_eq_denote hR
  have hOuterC : IsOrthonormalFrame (denote c.outerFrame) := by
    have heq := congrArg (fun M : Matrix (Fin m) (Fin m) Exact => M.map embed) hOuter
    simpa only [IsOrthonormalFrame, Matrix.map_mul, map_adjoint,
      Matrix.map_one embed (map_zero embed) (map_one embed), hBmap] using heq
  have hρ : 0 < (c.floor : ℝ) := by exact_mod_cast hpos
  have hSquareC : denote c.root * denote c.root =
      projectedTrialOverlap (denote c.outerFrame) (denote c.trials) := by
    have heq := congrArg (fun M : Matrix (Fin n) (Fin n) Exact => M.map embed) hSquare
    simpa only [Matrix.map_mul, map_adjoint, hBmap, hTmap, hRmap, projectedTrialOverlap,
      trialProjectionCoefficients] using heq
  have hGramC : (denote c.root - (c.floor : ℝ) • (1 : Matrix (Fin n) (Fin n) ℂ)).PosSemidef := by
    have heq := congrArg (fun M : Matrix (Fin n) (Fin n) Exact => M.map embed) hGram
    have hid : denote c.root - (c.floor : ℝ) • (1 : Matrix (Fin n) (Fin n) ℂ) =
        (c.floorFactor.map embed)ᴴ * c.floorFactor.map embed := by
      simpa only [Matrix.map_sub embed (map_sub embed), Matrix.map_mul, map_adjoint,
        map_floor, hRmap] using heq
    rw [hid]
    exact Matrix.posSemidef_conjTranspose_mul_self _
  have hresidual := Rat.cast_le (K := ℝ).2 hBudget
  simp only [power_eq_norm_sq, Matrix.map_sub embed (map_sub embed), Matrix.map_mul, map_adjoint,
    hFmap, hRmap, hBmap, hTmap, Rat.cast_mul, Rat.cast_pow] at hresidual
  have hscaled := lowdinInitialFrame_residual_bound (candidate := denote c.candidate)
    hOuterC hρ hGramC hSquareC
  refine ⟨hOuterC, hρ, hGramC, hSquareC, ?_⟩
  exact le_of_mul_le_mul_left (hscaled.trans hresidual) (sq_pos_of_pos hρ)

/-! ## B. Approximate-root contract -/

/-- Additional witnesses and rational residual enclosures for a nonexact square root. The base
certificate supplies the same logical word fields and squared frame-error budget as in the exact
contract. Its exact-root Boolean check is not used by this contract.
Project Koios declaration ID: `NUMERICS-SMV-INIT-DEF-004`. -/
structure ApproximateRootCertificate (ambient outer retained floorRows overlapRows : ℕ)
    extends Certificate ambient outer retained floorRows where
  /-- Strictly positive lower bound for the recomputed overlap. -/
  overlapFloor : ℚ
  /-- Rational Gram factor for the overlap shifted by `overlapFloor`. -/
  overlapFactor : Matrix (Fin overlapRows) (Fin retained) Exact
  /-- Proposed upper bound for the (unsquared) reconstruction residual norm. -/
  reconstructionBound : ℚ
  /-- Proposed upper bound for the (unsquared) root-square residual norm. -/
  squareBound : ℚ

/-- Check independent Gram floors, nonnegative residual enclosures, and the squared combined
budget. The overlap is always recomputed from the outer frame and trials; this check does not use
an approximate square as evidence of positive definiteness.
Project Koios declaration ID: `NUMERICS-SMV-INIT-DEF-005`. -/
def ApproximateRootCertificate.check {d m n k l : ℕ}
    (c : ApproximateRootCertificate d m n k l) : Bool :=
  let B := decode c.outerFrame
  let T := decode c.trials
  let F := decode c.candidate
  let R := decode c.root
  let A := Bᴴ * T
  let X := B * A
  let S := Aᴴ * A
  decide (valid c.outerFrame = true ∧ valid c.trials = true ∧ valid c.candidate = true ∧
    valid c.root = true ∧ Bᴴ * B = 1 ∧ 0 < c.floor ∧ 0 < c.overlapFloor ∧
    0 ≤ c.toleranceSq ∧ 0 ≤ c.reconstructionBound ∧ 0 ≤ c.squareBound ∧
    R - Matrix.diagonal (fun _ => (⟨c.floor, 0⟩ : Exact)) = c.floorFactorᴴ * c.floorFactor ∧
    S - Matrix.diagonal (fun _ => (⟨c.overlapFloor, 0⟩ : Exact)) =
      c.overlapFactorᴴ * c.overlapFactor ∧
    residualPower (F * R - X) ≤ c.reconstructionBound ^ 2 ∧
    residualPower (R * R - S) ≤ c.squareBound ^ 2 ∧
    (c.floor * c.reconstructionBound + c.squareBound) ^ 2 ≤
      (c.floor ^ 2) ^ 2 * c.toleranceSq)

/-- A checked rational Gram identity for a shifted matrix gives complex semidefiniteness. -/
private lemma map_shift_posSemidef {n k : ℕ} {H : Matrix (Fin n) (Fin n) Exact}
    {L : Matrix (Fin k) (Fin n) Exact} {q : ℚ}
    (hGram : H - Matrix.diagonal (fun _ => (⟨q, 0⟩ : Exact)) = Lᴴ * L) :
    (H.map embed - (q : ℝ) • (1 : Matrix (Fin n) (Fin n) ℂ)).PosSemidef := by
  have heq := congrArg (fun M : Matrix (Fin n) (Fin n) Exact => M.map embed) hGram
  have hid : H.map embed - (q : ℝ) • (1 : Matrix (Fin n) (Fin n) ℂ) =
      (L.map embed)ᴴ * L.map embed := by
    simpa only [Matrix.map_sub embed (map_sub embed), Matrix.map_mul, map_adjoint, map_floor]
      using heq
  rw [hid]
  exact Matrix.posSemidef_conjTranspose_mul_self _

/-- Lift a rational squared residual bound to an unsquared Frobenius norm bound. -/
private lemma norm_map_le_of_power_le_sq {m n : ℕ} {E : Matrix (Fin m) (Fin n) Exact}
    {upper : ℚ} (hupper : 0 ≤ upper) (hbound : residualPower E ≤ upper ^ 2) :
    ‖E.map embed‖ ≤ (upper : ℝ) := by
  apply (sq_le_sq₀ (norm_nonneg _) (Rat.cast_nonneg.mpr hupper)).mp
  simpa only [power_eq_norm_sq, Rat.cast_pow] using (Rat.cast_le (K := ℝ).mpr hbound)

/-- Acceptance verifies the independent positive definiteness of the decoded overlap, both
residual enclosures, and the squared error of the decoded candidate against the specific
Löwdin initial frame. This is an exact statement on supplied words, with no runtime provenance
or claim about how the candidate or root was produced.
Project Koios declaration ID: `NUMERICS-SMV-INIT-THM-002`. -/
theorem ApproximateRootCertificate.check_sound {d m n k l : ℕ}
    {c : ApproximateRootCertificate d m n k l} (h : c.check = true) :
    IsOrthonormalFrame (denote c.outerFrame) ∧
    (projectedTrialOverlap (denote c.outerFrame) (denote c.trials)).PosDef ∧
    ‖denote c.candidate * denote c.root - projectedTrialFrame (denote c.outerFrame)
        (denote c.trials)‖ ≤ (c.reconstructionBound : ℝ) ∧
    ‖denote c.root * denote c.root - projectedTrialOverlap (denote c.outerFrame)
        (denote c.trials)‖ ≤ (c.squareBound : ℝ) ∧
    ‖denote c.candidate - lowdinInitialFrame (denote c.outerFrame) (denote c.trials)‖ ^ 2 ≤
      (c.toleranceSq : ℝ) := by
  simp only [ApproximateRootCertificate.check, decide_eq_true_eq] at h
  obtain ⟨hB, hT, hF, hR, hOuter, hpos, hOverlapPos, _, hη, hδ, hRootGram,
    hOverlapGram, hReconstruction, hSquare, hBudget⟩ := h
  have hBmap := map_decode_eq_denote hB
  have hTmap := map_decode_eq_denote hT
  have hFmap := map_decode_eq_denote hF
  have hRmap := map_decode_eq_denote hR
  have hOuterC : IsOrthonormalFrame (denote c.outerFrame) := by
    have heq := congrArg (fun M : Matrix (Fin m) (Fin m) Exact => M.map embed) hOuter
    simpa only [IsOrthonormalFrame, Matrix.map_mul, map_adjoint,
      Matrix.map_one embed (map_zero embed) (map_one embed), hBmap] using heq
  have hρ : 0 < (c.floor : ℝ) := Rat.cast_pos.mpr hpos
  have hRfloor : (denote c.root - (c.floor : ℝ) • (1 : Matrix (Fin n) (Fin n) ℂ)).PosSemidef := by
    simpa only [hRmap] using map_shift_posSemidef hRootGram
  have hOverlapFloor : (projectedTrialOverlap (denote c.outerFrame) (denote c.trials) -
      (c.overlapFloor : ℝ) • (1 : Matrix (Fin n) (Fin n) ℂ)).PosSemidef := by
    simpa only [Matrix.map_mul, map_adjoint, hBmap, hTmap, projectedTrialOverlap,
      trialProjectionCoefficients] using map_shift_posSemidef hOverlapGram
  have hS := ProjectKoios.Matrix.posDef_of_posSemidef_sub_smul_one
    (Rat.cast_pos.mpr hOverlapPos) hOverlapFloor
  have hRecC : ‖denote c.candidate * denote c.root - projectedTrialFrame (denote c.outerFrame)
      (denote c.trials)‖ ≤ (c.reconstructionBound : ℝ) := by
    simpa only [Matrix.map_sub embed (map_sub embed), Matrix.map_mul, map_adjoint, hFmap, hRmap,
      hBmap, hTmap, projectedTrialFrame, trialProjectionCoefficients] using
        norm_map_le_of_power_le_sq hη hReconstruction
  have hSqC : ‖denote c.root * denote c.root - projectedTrialOverlap (denote c.outerFrame)
      (denote c.trials)‖ ≤ (c.squareBound : ℝ) := by
    simpa only [Matrix.map_sub embed (map_sub embed), Matrix.map_mul, map_adjoint, hRmap,
      hBmap, hTmap, projectedTrialOverlap, trialProjectionCoefficients] using
        norm_map_le_of_power_le_sq hδ hSquare
  have hscaled := lowdinInitialFrame_residual_bound_of_approximate_root
    (candidate := denote c.candidate) hOuterC hS hρ hRfloor
  have hlin := hscaled.trans (add_le_add (mul_le_mul_of_nonneg_left hRecC hρ.le) hSqC)
  have hcombined : 0 ≤ (c.floor : ℝ) * (c.reconstructionBound : ℝ) + (c.squareBound : ℝ) :=
    add_nonneg (mul_nonneg hρ.le (Rat.cast_nonneg.mpr hη)) (Rat.cast_nonneg.mpr hδ)
  have hsq := (sq_le_sq₀ (mul_nonneg (sq_nonneg _) (norm_nonneg _)) hcombined).mpr hlin
  rw [mul_pow] at hsq
  have hbudgetC : ((c.floor : ℝ) * (c.reconstructionBound : ℝ) + (c.squareBound : ℝ)) ^ 2 ≤
      ((c.floor : ℝ) ^ 2) ^ 2 * (c.toleranceSq : ℝ) := by exact_mod_cast hBudget
  refine ⟨hOuterC, hS, hRecC, hSqC, ?_⟩
  exact le_of_mul_le_mul_left (hsq.trans hbudgetC) (sq_pos_of_pos (sq_pos_of_pos hρ))

end ProjectKoios.Numerics.Certificates.SMVInitialization
