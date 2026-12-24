/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.LinearAlgebra.Matrix.Rank
public import ProjectKoios.Numerics.Certificates.SMVInitialization

/-!
# Matrix conditions and controls for projected-trial initialization

Inspectable, dimension-generic proofs behind the KSD initialization acceptance conditions.

## i. Overview

This local Numerics certificate module extends the exact-root contract with conditional control
lemmas. Target library: `ProjectKoiosFormal`; source file:
`ProjectKoios/Numerics/Certificates/SMVInitializationControls.lean`; namespace:
`ProjectKoios.Numerics.Certificates.SMVInitialization`. It owns no trial generator or numerical run.

The reference is not an independent oracle: `lowdinInitialFrame B T` is the existing definition
`projectedTrialFrame B T * (CFC.sqrt (projectedTrialOverlap B T))⁻¹`.
In the imported source binding,
`projectedTrialFrame = B * (Bᴴ * T)` and the overlap is `(Bᴴ * T)ᴴ * (Bᴴ * T)`.
`lowdinInitialFrame_eq_symmetricOrthonormalization` identifies this with Löwdin's construction.
This module proves how accepted matrix conditions supply its orthonormality and reconstruction,
full projected rank, zero-budget wrong-frame rejection, and inclusive residual boundaries.

## ii. Key results

- `Certificate.check_iff_matrixConditions`: the full check is precisely the supplied matrix/word
  conditions, a nonnegative budget and the reconstruction inequality.
- `Certificate.reconstructionPower_eq_norm_sq`: the exact rational computation denotes the
  squared complex Frobenius residual used by the paper.
- `Certificate.lowdin_frame_of_check`: accepted words determine an orthonormal reference frame
  whose product with the checked positive root reconstructs the projected trials.
- `Certificate.check_false_of_projected_rank_loss` and
  `Certificate.check_false_of_zero_budget_wrong_frame`: dimension-generic negative controls.
- `Certificate.check_at_boundary`, `Certificate.check_below_boundary` and
  `Certificate.check_zero_residual`: conditional acceptance and strict rejection at preset budgets.

## iii. Table of contents

- A. Model and assumptions
- B. Proof support and source adaptation
- C. Proof schematic

## iv. References

- P.-O. Löwdin (1950), DOI `10.1063/1.1747632`, printed p. 367, equations (15) and (17).
- I. Souza, N. Marzari and D. Vanderbilt, DOI `10.1103/PhysRevB.65.035109`, inspected
  arXiv `cond-mat/0108084v1`, p. 5, equations (22)–(23).
- `Initialization.lean`: source construction, Gram identity, Löwdin correspondence and
  reconstruction (`SMV2001-INITIALIZATION-LEM-001/003/004/005`).
- `InitializationWitness.lean`: `lowdinInitialFrame_residual_bound`, the existing exact-root
  frame-error estimate (`SMV2001-INITIALIZATION-THM-001`).
- `SMVInitialization.lean`: finite-word checker and its existing soundness theorem.

## A. Model and assumptions

Ambient, window, retained and factor-row labels are `Fin d`, `Fin m`, `Fin n` and `Fin k`.
The inputs retain the supplied common coordinates and ordered trial columns. All four word
matrices must be finite/valid, the outer Gram is exactly identity, the root squares to the
recomputed overlap, and a rational complex Gram factor certifies a strictly positive root floor.
The candidate is not required to be exactly orthonormal. `MatrixConditions` excludes the budget
and residual comparison so the same supplied data can be compared at distinct preset budgets.

The statements include logical empty dimensions; they assert no existence of admissible data,
nontrivial rank-loss controls, representable roots or factors in arbitrary dimensions. Projected
rank loss suffices for rejection; ambient trial independence is unnecessary for that implication.
Wrong-frame rejection is proved without needing projector agreement, so it also covers the
paper's more restrictive same-projector control. Boundary equalities are hypotheses on preset
controls, never a rule for tuning a tolerance after observing a return.

## B. Proof support and source adaptation

The check equivalence unfolds the existing exact arithmetic contract; no hypothesis is dropped.
The rational residual is transported to its complex Frobenius meaning through finite-word
validity. Existing soundness supplies the positive root floor and exact square. These imply a
positive-definite overlap; native rank-of-Gram and injective-map APIs give full projected rank.
A rank-deficient projection therefore cannot satisfy the accepted conditions.

The existing positive-root identification and source reconstruction prove the reference-frame
conclusion. At zero tolerance the existing squared frame-error bound forces candidate equality;
a genuinely different candidate is rejected even if its Gram and projector agree. Finally the
same matrix conditions at a boundary budget give acceptance by the non-strict residual test;
strictly lowering that budget violates the test because the root floor is positive.

These control implications and residual estimates are reader-derived consequences, not equations
printed in Löwdin's paper. His `S` is an overlap correction; the full Gram used here corresponds
to his `I + S`. No pseudoinverse fallback, closest-frame variational result, floating-point
algorithm refinement, runtime producer authentication or physical-window identification is proved.

## C. Proof schematic

```mermaid
flowchart TD
  A["NUMERICS-SMV-INIT-DEF-006<br/>Finite words and matrix conditions"]
  B["NUMERICS-SMV-INIT-LEM-001/002<br/>Exact check and residual meaning"]
  C["Existing exact-root soundness<br/>Positive floor and frame-error bound"]
  D["NUMERICS-SMV-INIT-LEM-003/004/006<br/>Positive overlap, full rank,<br/>Löwdin reconstruction"]
  E["NUMERICS-SMV-INIT-LEM-005/007<br/>Rank-loss and wrong-frame rejection"]
  F["NUMERICS-SMV-INIT-LEM-008–011<br/>Preset residual-budget controls"]
  A --> B
  B --> C
  C --> D
  C --> E
  D --> E
  A --> F
  B --> F
```
-/

@[expose] public section

open scoped ComplexOrder Matrix MatrixOrder Matrix.Norms.Frobenius
open Matrix
namespace ProjectKoios.Numerics.Certificates.SMVInitialization
open ComplexBinary64
open ProjectKoios.Papers.SouzaMarzariVanderbilt2001
variable {d m n k : ℕ}

/-- Supplied finite-word and root-witness conditions, separated from the candidate error budget.

Project Koios declaration ID: `NUMERICS-SMV-INIT-DEF-006`.

The Gram factor supplies Hermiticity and the positive root floor. These are conditions on supplied
matrices, not a recipe or an existence claim; no candidate Gram or projector identity is required.
-/
structure Certificate.MatrixConditions (c : Certificate d m n k) : Prop where
  /-- Outer-frame words are valid finite encodings. -/
  outer_valid : valid c.outerFrame = true
  /-- Ordered trial words are valid finite encodings. -/
  trials_valid : valid c.trials = true
  /-- Candidate words are valid finite encodings. -/
  candidate_valid : valid c.candidate = true
  /-- Root-witness words are valid finite encodings. -/
  root_valid : valid c.root = true
  /-- The decoded outer columns have exact Gram identity. -/
  outer_gram : (decode c.outerFrame)ᴴ * decode c.outerFrame = 1
  /-- The supplied rational root floor is strictly positive. -/
  floor_pos : 0 < c.floor
  /-- Squaring the decoded root reconstructs the projected overlap. -/
  root_square : decode c.root * decode c.root =
    ((decode c.outerFrame)ᴴ * decode c.trials)ᴴ *
      ((decode c.outerFrame)ᴴ * decode c.trials)
  /-- The supplied rational factor certifies the shifted root Gram identity. -/
  floor_gram : decode c.root - Matrix.diagonal (fun _ => (⟨c.floor, 0⟩ : Exact)) =
    c.floorFactorᴴ * c.floorFactor

/-- Exact squared reconstruction residual recomputed from the supplied ordered inputs.

Project Koios declaration ID: `NUMERICS-SMV-INIT-DEF-007`.

This rational quantity has the complex Frobenius meaning proved below only after word validity
is supplied. There is no normalization by matrix size and no numerical square root. -/
def Certificate.reconstructionPower (c : Certificate d m n k) : ℚ :=
  residualPower (decode c.candidate * decode c.root -
    decode c.outerFrame * ((decode c.outerFrame)ᴴ * decode c.trials))

/-- Acceptance is exactly the full matrix conditions plus nonnegative budget and residual bound.

Project Koios declaration ID: `NUMERICS-SMV-INIT-LEM-001`.

This is an iff for the actual finite-word checker, not a sufficient-only abstract matrix test. -/
lemma Certificate.check_iff_matrixConditions (c : Certificate d m n k) :
    c.check = true ↔ c.MatrixConditions ∧ 0 ≤ c.toleranceSq ∧
      c.reconstructionPower ≤ c.floor ^ 2 * c.toleranceSq := by
  simp only [Certificate.check, decide_eq_true_eq, Certificate.reconstructionPower]
  constructor
  · rintro ⟨hB, hT, hF, hR, hG, hρ, hb, hSq, hFloor, hBudget⟩
    exact ⟨⟨hB, hT, hF, hR, hG, hρ, hSq, hFloor⟩, hb, hBudget⟩
  · rintro ⟨⟨hB, hT, hF, hR, hG, hρ, hSq, hFloor⟩, hb, hBudget⟩
    exact ⟨hB, hT, hF, hR, hG, hρ, hb, hSq, hFloor, hBudget⟩

/-- Valid matrix words identify the rational residual with the squared complex Frobenius norm.

Project Koios declaration ID: `NUMERICS-SMV-INIT-LEM-002`.

Coordinates and trial order are unchanged; the left-hand side is a rational computation cast to
real scalars, whereas the right-hand side concerns the denoted complex matrices. -/
lemma Certificate.reconstructionPower_eq_norm_sq {c : Certificate d m n k}
    (hB : valid c.outerFrame = true) (hT : valid c.trials = true)
    (hF : valid c.candidate = true) (hR : valid c.root = true) :
    (c.reconstructionPower : ℝ) =
      ‖denote c.candidate * denote c.root -
        projectedTrialFrame (denote c.outerFrame) (denote c.trials)‖ ^ 2 := by
  have hp {u v : ℕ} (E : Matrix (Fin u) (Fin v) Exact) :
      (residualPower E : ℝ) = ‖E.map embed‖ ^ 2 := by
    rw [Matrix.frobenius_norm_def, ← Real.sqrt_eq_rpow, Real.sq_sqrt (by positivity)]
    simp only [residualPower, Rat.cast_sum, Rat.cast_add, Rat.cast_pow, Real.rpow_two,
      Matrix.map_apply, embed_apply, Complex.sq_norm, Complex.normSq_apply]
    simp only [pow_two]
  rw [Certificate.reconstructionPower, hp]
  simp only [Matrix.map_sub embed (map_sub embed), Matrix.map_mul, map_adjoint,
    map_decode_eq_denote hB, map_decode_eq_denote hT,
    map_decode_eq_denote hF, map_decode_eq_denote hR,
    projectedTrialFrame, trialProjectionCoefficients]

/-- Accepted positive-root conditions force positive definiteness of the projected overlap.

Project Koios declaration ID: `NUMERICS-SMV-INIT-LEM-003`.

The overlap is recomputed from the supplied outer frame and trials, not separately asserted. -/
lemma Certificate.overlap_posDef_of_check {c : Certificate d m n k}
    (h : c.check = true) :
    (projectedTrialOverlap (denote c.outerFrame) (denote c.trials)).PosDef := by
  obtain ⟨_, hρ, hR, hSquare, _⟩ := Certificate.check_sound h
  have hFloor := ProjectKoios.Matrix.posSemidef_mul_self_sub_sq_smul_one hρ.le hR
  exact ProjectKoios.Matrix.posDef_of_posSemidef_sub_smul_one
    (sq_pos_of_pos hρ) (hSquare ▸ hFloor)

/-- Acceptance forces full column rank of the projected trial coefficient matrix.

Project Koios declaration ID: `NUMERICS-SMV-INIT-LEM-004`.

This follows from the checked positive root, including logical empty-column cases; it does not
assume the unprojected trial matrix is independent or construct any frame. -/
lemma Certificate.projected_rank_of_check {c : Certificate d m n k}
    (h : c.check = true) :
    (trialProjectionCoefficients (denote c.outerFrame) (denote c.trials)).rank = n := by
  have hS := c.overlap_posDef_of_check h
  have hr : (projectedTrialOverlap (denote c.outerFrame) (denote c.trials)).rank = n := by
    rw [Matrix.rank, LinearMap.finrank_range_of_inj hS.mulVec_injective]
    simp
  simpa only [projectedTrialOverlap, Matrix.rank_conjTranspose_mul_self] using hr

/-- Rank loss after projection rules out acceptance of the positive-floor exact-root certificate.

Project Koios declaration ID: `NUMERICS-SMV-INIT-LEM-005`.

No ambient-trial independence is needed, so this also applies to a supplied control with independent
ambient trials whose projection loses rank. No such control is asserted to exist in every ambient.
-/
lemma Certificate.check_false_of_projected_rank_loss {c : Certificate d m n k}
    (hRank : (trialProjectionCoefficients (denote c.outerFrame) (denote c.trials)).rank < n) :
    c.check = false := by
  cases h : c.check with
  | false => rfl
  | true => exact False.elim (by simp [c.projected_rank_of_check h] at hRank)

/-- Accepted input and root conditions identify an orthonormal Löwdin frame and reconstruct trials.

Project Koios declaration ID: `NUMERICS-SMV-INIT-LEM-006`.

The frame is the existing input-derived `lowdinInitialFrame`, not a separately supplied oracle.
This combines the source-adaptation lemmas with positive-root identification; the construction is
SMV equation (23), the reconstruction is a reader-derived consequence of that construction. -/
lemma Certificate.lowdin_frame_of_check {c : Certificate d m n k}
    (h : c.check = true) :
    ProjectKoios.BandGauge.Alignment.IsOrthonormalFrame
      (lowdinInitialFrame (denote c.outerFrame) (denote c.trials)) ∧
    lowdinInitialFrame (denote c.outerFrame) (denote c.trials) * denote c.root =
      projectedTrialFrame (denote c.outerFrame) (denote c.trials) := by
  obtain ⟨hB, hρ, hR, hSquare, _⟩ := Certificate.check_sound h
  have hS := c.overlap_posDef_of_check h
  have hpd := ProjectKoios.Matrix.posDef_of_posSemidef_sub_smul_one hρ hR
  have hroot : CFC.sqrt (projectedTrialOverlap (denote c.outerFrame)
      (denote c.trials)) = denote c.root :=
    hSquare ▸ CFC.sqrt_mul_self (denote c.root) hpd.posSemidef.nonneg
  refine ⟨lowdinInitialFrame_isOrthonormal _ _ hB hS, ?_⟩
  simpa only [hroot] using lowdinInitialFrame_mul_sqrt_overlap
    (denote c.outerFrame) (denote c.trials) hB hS

/-- A candidate different from the ordered input-derived frame cannot pass at zero budget.

Project Koios declaration ID: `NUMERICS-SMV-INIT-LEM-007`.

Projector or candidate-Gram agreement is unnecessary for rejection, so same-projector wrong-frame
controls are covered without falsely treating projector equality as frame equality. -/
lemma Certificate.check_false_of_zero_budget_wrong_frame {c : Certificate d m n k}
    (hb : c.toleranceSq = 0)
    (hne : denote c.candidate ≠ lowdinInitialFrame (denote c.outerFrame) (denote c.trials)) :
    c.check = false := by
  cases h : c.check with
  | false => rfl
  | true =>
    have hbound := (Certificate.check_sound h).2.2.2.2
    rw [hb, Rat.cast_zero] at hbound
    have hz : ‖denote c.candidate - lowdinInitialFrame
        (denote c.outerFrame) (denote c.trials)‖ = 0 := by
      nlinarith [norm_nonneg (denote c.candidate - lowdinInitialFrame
        (denote c.outerFrame) (denote c.trials))]
    exact False.elim (hne (sub_eq_zero.mp (norm_eq_zero.mp hz)))

/-- A strict violation of the prescribed reconstruction budget forces rejection.

Project Koios declaration ID: `NUMERICS-SMV-INIT-LEM-008`.

Other matrix checks need not hold for this rejection implication. -/
lemma Certificate.check_false_of_residual_gt {c : Certificate d m n k}
    (hgt : c.floor ^ 2 * c.toleranceSq < c.reconstructionPower) : c.check = false := by
  cases h : c.check with
  | false => rfl
  | true => exact False.elim (not_lt_of_ge ((c.check_iff_matrixConditions).mp h).2.2 hgt)

/-- With valid supplied matrix conditions, equality at a nonnegative preset budget is accepted.

Project Koios declaration ID: `NUMERICS-SMV-INIT-LEM-009`.

The update changes only the budget field; the equality is a hypothesis on a prescribed control,
not an instruction to infer or retune a numerical acceptance tolerance after observation. -/
lemma Certificate.check_at_boundary {c : Certificate d m n k} (h : c.MatrixConditions)
    {b : ℚ} (hb : 0 ≤ b) (heq : c.reconstructionPower = c.floor ^ 2 * b) :
    ({ c with toleranceSq := b }).check = true := by
  rw [Certificate.check_iff_matrixConditions]
  refine ⟨?_, hb, ?_⟩
  · rcases h with ⟨hB, hT, hF, hR, hG, hρ, hSq, hFloor⟩
    exact ⟨hB, hT, hF, hR, hG, hρ, hSq, hFloor⟩
  · change c.reconstructionPower ≤ c.floor ^ 2 * b
    exact heq.le

/-- The same matrix data fail at any strictly smaller budget than an exact residual boundary.

Project Koios declaration ID: `NUMERICS-SMV-INIT-LEM-010`.

Positivity of the checked root floor supplies strictness. Nonnegative lower budgets are the
paper-facing use; negative budgets also fail the checker and need no extra premise here. -/
lemma Certificate.check_below_boundary {c : Certificate d m n k} (h : c.MatrixConditions)
    {bLower bUpper : ℚ} (hlt : bLower < bUpper)
    (heq : c.reconstructionPower = c.floor ^ 2 * bUpper) :
    ({ c with toleranceSq := bLower }).check = false := by
  apply Certificate.check_false_of_residual_gt
  change c.floor ^ 2 * bLower < c.reconstructionPower
  rw [heq]
  exact mul_lt_mul_of_pos_left hlt (sq_pos_of_pos h.floor_pos)

/-- A zero reconstruction residual with the supplied matrix conditions is accepted at zero budget.

Project Koios declaration ID: `NUMERICS-SMV-INIT-LEM-011`.

This is a conditional acceptance result for every dimension, not a claim that a representable
zero-residual frame or root witness can always be produced. -/
lemma Certificate.check_zero_residual {c : Certificate d m n k} (h : c.MatrixConditions)
    (hz : c.reconstructionPower = 0) : ({ c with toleranceSq := 0 }).check = true := by
  apply Certificate.check_at_boundary h le_rfl
  simpa using hz

end ProjectKoios.Numerics.Certificates.SMVInitialization
