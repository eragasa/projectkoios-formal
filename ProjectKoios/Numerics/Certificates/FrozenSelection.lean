/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Numerics.Certificates.ComplexBinary64
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.KyFan
public import Mathlib.LinearAlgebra.Matrix.Rank

/-!
# Checked frozen-window selector outputs

Certify the selected range and trace score without trusting numerical eigenpairs.

## i. Overview

A numerical selector returns coefficient columns `C` in a supplied outer frame `B`. Their binary64
entries need not have exact Gram identity. This checker separately bounds their squared Frobenius
Gram defect and verifies an exact orthogonal projector `P` onto their decoded column range using
untrusted witnesses `W C = I` and `C W = P`. The projector is not substituted for the returned words.

The score `Z` is recomputed from decoded outer/neighbor words and explicit rational weights. A
supplied decomposition `Z = t I + RᴴR - SᴴS` gives a common upper bound on rank-`r` projector
scores. The combined budget charges both the selected-projector deficit and the raw columns'
score deviation from that projector. No numerical spectrum or cutoff-gap decision is trusted.

This Koios logical-word boundary consumes generic matrix trace bounds. It owns no eigensolver,
physical subspace carrier, producer authentication, basis identification, or coupled mesh update.
The exact input outer Gram and neighbor projector equations are checked, not inferred from shape.

## ii. Key results

- `Certificate.scoreMatrix`: exact rational recomputation of the frozen-window score.
- `Certificate.check`: finite-word, range, Gram, projector and dual-budget checks.
- `Certificate.Sound`: the exact postconditions, distinguishing raw columns from their range.
- `Certificate.check_sound`: acceptance establishes those postconditions.

## iii. Table of contents

- A. Logical data and checking
- B. Exact postconditions
- C. Proof schematic

## iv. References

- `ComplexBinary64.lean` for the pinned finite-word interpretation.
- `Mathematics/ForMathlib/Analysis/Matrix/KyFan.lean`, dual projector trace bounds.
- The complete companion `NUMERICS-FROZEN-SELECTION-THM-001-selector-output.tex`.

## A. Logical data and checking

All coordinates and weights are dimensionless. Weights are supplied exact rationals; a runtime
packer must bind these to the weights actually used. Neighbor words share the outer ambient basis.
The output words remain ordered coefficient columns. Rational projector and dual witnesses are
auxiliary proposals, not numerical return values or assumptions of the soundness theorem.

## B. Exact postconditions

The raw columns have a checked Gram-defect bound, not exact orthonormality. Their exact range has
a Hermitian idempotent projector of the requested rank. Every competing projector of that rank has
score at most the dual upper bound and at most the selected score plus the budget. The raw score
is within the budget of every value between the selected score and the dual upper bound, hence
of an attained optimal score. Ties permit different accepted projectors; uniqueness is not proved.

## C. Proof schematic

```mermaid
%%{init: {"themeVariables": {"fontSize": "20px"}, "flowchart": {
  "padding": 8, "nodeSpacing": 18, "rankSpacing": 28, "wrappingWidth": 230
}}}%%
flowchart TD
  D["D: finite words;<br/>recompute score Z"]
  D --> R["R: checked range witness<br/>W C = I, C W = P,<br/>P-star = P"]
  D --> T["T: checked dual identity<br/>Generic trace bound U"]
  D --> G["G: raw Gram<br/>defect budget"]
  R --> B["B: combined selected-score<br/>deficit and raw-score budget"]
  T --> B
  B --> S["NUMERICS-FROZEN-SELECTION-<br/>THM-001<br/>Range and score guarantees"]
  G --> S
```
-/

@[expose] public section

open scoped BigOperators ComplexOrder Matrix MatrixOrder Matrix.Norms.Frobenius
open Matrix

namespace ProjectKoios.Numerics.Certificates.FrozenSelection

open ComplexBinary64

/-- Logical selector inputs, unchanged candidate words and untrusted rational certificate witnesses.

Project Koios declaration ID: `NUMERICS-FROZEN-SELECTION-DEF-001`.

Dimensions distinguish ambient/window/rank, neighbor inventory and the two dual-factor heights.
Zero dimensions remain logical cases; acceptance, not construction, supplies rank/geometry facts. -/
structure Certificate (ambient window retained neighbors upperRows lowerRows : ℕ) where
  /-- Outer-frame words in the supplied ambient basis. -/
  outerFrame : Words ambient window
  /-- Frozen neighbor-projector words in that same basis. -/
  neighbor : Fin neighbors → Words ambient ambient
  /-- Explicit dimensionless weights, bound to runtime values by the packer. -/
  weight : Fin neighbors → ℚ
  /-- The unchanged coefficient columns returned by the selector. -/
  candidate : Words window retained
  /-- Proposed exact projector onto the decoded candidate range. -/
  projector : Matrix (Fin window) (Fin window) Exact
  /-- Proposed left inverse and range-factor witness for the decoded columns. -/
  leftInverse : Matrix (Fin retained) (Fin window) Exact
  /-- Positive part of the proposed score dual decomposition. -/
  upperFactor : Matrix (Fin upperRows) (Fin window) Exact
  /-- Negative part of the proposed score dual decomposition. -/
  lowerFactor : Matrix (Fin lowerRows) (Fin window) Exact
  /-- Real shift of the identity in the dual decomposition. -/
  shift : ℚ
  /-- Allowed squared Frobenius defect of the raw column Gram. -/
  gramToleranceSq : ℚ
  /-- Combined selected-projector deficit and raw-score budget. -/
  scoreTolerance : ℚ

variable {d m r k a b : ℕ}

/-- Recompute the exact compressed frozen score from the certificate's inputs.

Project Koios declaration ID: `NUMERICS-FROZEN-SELECTION-DEF-002`.

Neither a rounded backend operand nor the returned eigenvalues replace this matrix. Input
projector identities, weight signs and the outer Gram are separately checked. -/
def Certificate.scoreMatrix (c : Certificate d m r k a b) : Matrix (Fin m) (Fin m) Exact :=
  (decode c.outerFrame)ᴴ * (∑ j, c.weight j • decode (c.neighbor j)) * decode c.outerFrame

/-- Exact rational squared Frobenius power, with no dimension normalization or square root.

Project Koios declaration ID: `NUMERICS-FROZEN-SELECTION-DEF-005`.

This sums both squared complex components over the finite rectangular extent. -/
def exactFrobeniusPower {u v : ℕ} (E : Matrix (Fin u) (Fin v) Exact) : ℚ :=
  ∑ i, ∑ j, ((E i j).re ^ 2 + (E i j).im ^ 2)

/-- Check original input/output words and every auxiliary equation before admitting a score bound.

Project Koios declaration ID: `NUMERICS-FROZEN-SELECTION-DEF-003`.

The budget is `abs(rawScore-selectedScore) + (upper-selectedScore)`. Both terms are charged without
using a numerical eigenvalue, sorting guarantee, estimated cutoff gap or exact raw Gram premise. -/
def Certificate.check (c : Certificate d m r k a b) : Bool :=
  let B := decode c.outerFrame
  let C := decode c.candidate
  let P := c.projector
  let Z := c.scoreMatrix
  let U := c.shift * r + (trace (c.upperFactorᴴ * c.upperFactor)).re
  let selected := (trace (P * Z)).re
  let raw := (trace (Cᴴ * Z * C)).re
  decide (valid c.outerFrame = true ∧ valid c.candidate = true ∧
    (∀ j, valid (c.neighbor j) = true) ∧ Bᴴ * B = 1 ∧
    (∀ j, (decode (c.neighbor j)).IsHermitian ∧
      decode (c.neighbor j) * decode (c.neighbor j) = decode (c.neighbor j)) ∧
    (∀ j, 0 ≤ c.weight j) ∧ c.leftInverse * C = 1 ∧ C * c.leftInverse = P ∧
    P.IsHermitian ∧ Z = c.shift • (1 : Matrix (Fin m) (Fin m) Exact) +
      c.upperFactorᴴ * c.upperFactor - c.lowerFactorᴴ * c.lowerFactor ∧
    0 ≤ c.gramToleranceSq ∧ 0 ≤ c.scoreTolerance ∧
    exactFrobeniusPower (Cᴴ * C - 1) ≤ c.gramToleranceSq ∧
    |raw - selected| + (U - selected) ≤ c.scoreTolerance)

/-- Exact acceptance postconditions for the decoded selector output.

Project Koios declaration ID: `NUMERICS-FROZEN-SELECTION-DEF-004`.

This proposition keeps approximate raw Gram feasibility distinct from exact subspace-projector
feasibility. The score is the ideal recomputation from the supplied decoded inputs, not a claim
that all floating-point intermediate matrices were exact. -/
structure Certificate.Sound (c : Certificate d m r k a b) : Prop where
  /-- The supplied outer columns are exactly orthonormal. -/
  outer_gram : (denote c.outerFrame)ᴴ * denote c.outerFrame = 1
  /-- All supplied neighbors are exact orthogonal projectors. -/
  neighbor_projectors : ∀ j, (denote (c.neighbor j)).IsHermitian ∧
    denote (c.neighbor j) * denote (c.neighbor j) = denote (c.neighbor j)
  /-- Weights satisfy the declared nonnegative frozen-score convention. -/
  weights_nonneg : ∀ j, 0 ≤ c.weight j
  /-- The selected range projector is Hermitian. -/
  projector_hermitian : (c.projector.map embed).IsHermitian
  /-- The selected range projector is idempotent. -/
  projector_idempotent : c.projector.map embed * c.projector.map embed = c.projector.map embed
  /-- The projector trace equals the requested retained count. -/
  projector_trace : (trace (c.projector.map embed)).re = r
  /-- The selected range has exactly the requested retained rank. -/
  projector_rank : (c.projector.map embed).rank = r
  /-- The projector represents the actual decoded returned-column range. -/
  range_eq : LinearMap.range (c.projector.map embed).mulVecLin =
    LinearMap.range (denote c.candidate).mulVecLin
  /-- Raw output columns satisfy the explicit squared Frobenius Gram budget. -/
  gram_defect_le : ‖(denote c.candidate)ᴴ * denote c.candidate - 1‖ ^ 2 ≤
    (c.gramToleranceSq : ℝ)
  /-- The matrix denoted by the exact recomputation is the intended input compression. -/
  score_eq : c.scoreMatrix.map embed = (denote c.outerFrame)ᴴ *
    (∑ j, (c.weight j : ℝ) • denote (c.neighbor j)) * denote c.outerFrame
  /-- The supplied dual witnesses bound every competing rank-r projector score. -/
  score_upper : ∀ Q : Matrix (Fin m) (Fin m) ℂ, Q.IsHermitian → Q * Q = Q →
    (trace Q).re = r → (trace (Q * c.scoreMatrix.map embed)).re ≤
      (c.shift : ℝ) * r + (trace ((c.upperFactor.map embed)ᴴ * c.upperFactor.map embed)).re
  /-- Every competing rank-r orthogonal projector scores within the budget above the selection. -/
  score_comparison : ∀ Q : Matrix (Fin m) (Fin m) ℂ, Q.IsHermitian → Q * Q = Q →
    (trace Q).re = r →
    (trace (Q * c.scoreMatrix.map embed)).re ≤
      (trace (c.projector.map embed * c.scoreMatrix.map embed)).re + c.scoreTolerance
  /-- The exact quadratic score of the raw returned columns is close to every enclosed optimum. -/
  raw_score_enclosure : ∀ q : ℝ,
    (trace (c.projector.map embed * c.scoreMatrix.map embed)).re ≤ q →
    q ≤ (c.shift : ℝ) * r + (trace ((c.upperFactor.map embed)ᴴ *
      c.upperFactor.map embed)).re →
    |(trace ((denote c.candidate)ᴴ * c.scoreMatrix.map embed * denote c.candidate)).re - q| ≤
      c.scoreTolerance

private lemma power_eq_norm_sq {u v : ℕ} (E : Matrix (Fin u) (Fin v) Exact) :
    (exactFrobeniusPower E : ℝ) = ‖E.map embed‖ ^ 2 := by
  rw [Matrix.frobenius_norm_def, ← Real.sqrt_eq_rpow, Real.sq_sqrt (by positivity)]
  simp only [exactFrobeniusPower, Rat.cast_sum, Rat.cast_add, Rat.cast_pow, Real.rpow_two,
    Matrix.map_apply, embed_apply, Complex.sq_norm, Complex.normSq_apply]
  simp only [pow_two]

private lemma re_trace_map {u : ℕ} (E : Matrix (Fin u) (Fin u) Exact) :
    (trace (E.map embed)).re = ((trace E).re : ℝ) := by
  have hs := map_sum (QuadraticAlgebra.reₗ (-1 : ℚ) 0) (fun i : Fin u => E i i) Finset.univ
  simp only [QuadraticAlgebra.reₗ_apply] at hs
  simp [Matrix.trace, embed_apply, hs]

private lemma map_rat_smul {u v : ℕ} (q : ℚ) (E : Matrix (Fin u) (Fin v) Exact) :
    (q • E).map embed = (q : ℝ) • E.map embed := by
  ext i j
  apply Complex.ext <;>
    simp [Matrix.map_apply, embed_apply, QuadraticAlgebra.re_smul,
      QuadraticAlgebra.im_smul, Complex.mul_re, Complex.mul_im]

private lemma rank_factor {u v : ℕ} (C : Matrix (Fin u) (Fin v) ℂ)
    (W : Matrix (Fin v) (Fin u) ℂ) (hWC : W * C = 1) : (C * W).rank = v := by
  have hfix : (C * W) * C = C := by rw [Matrix.mul_assoc, hWC, Matrix.mul_one]
  apply le_antisymm
  · exact (rank_mul_le_left C W).trans (by simpa using rank_le_card_width C)
  · have h := rank_mul_le_right W C
    rw [hWC, rank_one] at h
    have h' := rank_mul_le_left (C * W) C
    rw [hfix] at h'
    exact (by simpa using h : v ≤ C.rank).trans h'

/-- Acceptance certifies the actual decoded selected range and the stated feasibility/score budgets.

Project Koios declaration ID: `NUMERICS-FROZEN-SELECTION-THM-001`.

Auxiliary projectors, range factors and dual factors are independently checked. No exact raw-column
orthonormality, unique maximizer, numerical eigenvalue accuracy or runtime producer identity is
inferred. The complete mathematical argument is in the named module companion. -/
theorem Certificate.check_sound {c : Certificate d m r k a b} (h : c.check = true) : c.Sound := by
  simp only [Certificate.check, decide_eq_true_eq] at h
  obtain ⟨hB, hC, hN, hBG, hNP, hweight, hWC, hCW, hP, hZ, _, _, hGram, hBudget⟩ := h
  have hBm := map_decode_eq_denote hB
  have hCm := map_decode_eq_denote hC
  have hNm (j) := map_decode_eq_denote (hN j)
  have hWC' : c.leftInverse.map embed * denote c.candidate = 1 := by
    have h := congrArg (fun E => E.map embed) hWC
    simpa only [Matrix.map_mul, Matrix.map_one embed (map_zero embed) (map_one embed), hCm] using h
  have hCW' : denote c.candidate * c.leftInverse.map embed = c.projector.map embed := by
    simpa only [Matrix.map_mul, hCm] using congrArg (fun E => E.map embed) hCW
  have hP' : (c.projector.map embed).IsHermitian := by
    have h := congrArg (fun E => E.map embed) hP.eq
    simpa only [map_adjoint, Matrix.IsHermitian] using h
  have hPP : c.projector.map embed * c.projector.map embed = c.projector.map embed := by
    rw [← hCW']
    calc
      _ = denote c.candidate * (c.leftInverse.map embed * denote c.candidate) *
          c.leftInverse.map embed := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [hWC', Matrix.mul_one]
  have hPC : c.projector.map embed * denote c.candidate = denote c.candidate := by
    rw [← hCW', Matrix.mul_assoc, hWC', Matrix.mul_one]
  have hZ' : c.scoreMatrix.map embed = (c.shift : ℝ) • 1 +
      (c.upperFactor.map embed)ᴴ * c.upperFactor.map embed -
      (c.lowerFactor.map embed)ᴴ * c.lowerFactor.map embed := by
    have h := congrArg (fun E => E.map embed) hZ
    simpa only [Matrix.map_sub embed (map_sub embed), Matrix.map_add embed (map_add embed),
      Matrix.map_mul, map_adjoint, map_rat_smul,
      Matrix.map_one embed (map_zero embed) (map_one embed)] using h
  have hG : ‖(denote c.candidate)ᴴ * denote c.candidate - 1‖ ^ 2 ≤
      (c.gramToleranceSq : ℝ) := by
    have h := Rat.cast_le (K := ℝ).2 hGram
    simpa only [power_eq_norm_sq, Matrix.map_sub embed (map_sub embed), Matrix.map_mul,
      map_adjoint, Matrix.map_one embed (map_zero embed) (map_one embed), hCm] using h
  have hBud : |(trace ((denote c.candidate)ᴴ * c.scoreMatrix.map embed *
      denote c.candidate)).re - (trace (c.projector.map embed * c.scoreMatrix.map embed)).re| +
      ((c.shift : ℝ) * r + (trace ((c.upperFactor.map embed)ᴴ * c.upperFactor.map embed)).re -
        (trace (c.projector.map embed * c.scoreMatrix.map embed)).re) ≤ c.scoreTolerance := by
    have h := Rat.cast_le (K := ℝ).2 hBudget
    simpa only [Rat.cast_add, Rat.cast_sub, Rat.cast_mul, Rat.cast_natCast, Rat.cast_abs,
      ← re_trace_map, Matrix.map_mul, map_adjoint, hCm] using h
  have hUpper (Q : Matrix (Fin m) (Fin m) ℂ) (hQ : Q.IsHermitian) (hQQ : Q * Q = Q)
      (hTr : (trace Q).re = r) := by
    have h := ProjectKoios.Matrix.re_trace_mul_le_of_gram_decomposition
      (c.upperFactor.map embed) (c.lowerFactor.map embed) (c.shift : ℝ) hQ hQQ hZ'
    rw [hTr] at h
    exact h
  refine ⟨?_, ?_, hweight, hP', hPP, ?_, ?_, ?_, hG, ?_, hUpper, ?_, ?_⟩
  · have h := congrArg (fun E => E.map embed) hBG
    simpa only [Matrix.map_mul, map_adjoint, hBm,
      Matrix.map_one embed (map_zero embed) (map_one embed)] using h
  · intro j
    constructor
    · have h := congrArg (fun E => E.map embed) (hNP j).1.eq
      simpa only [map_adjoint, hNm, Matrix.IsHermitian] using h
    · simpa only [Matrix.map_mul, hNm] using congrArg (fun E => E.map embed) (hNP j).2
  · rw [← hCW', trace_mul_comm, hWC', Matrix.trace_one]
    simp
  · rw [← hCW']
    exact rank_factor _ _ hWC'
  · apply le_antisymm
    · rw [← hCW', Matrix.mulVecLin_mul]
      exact LinearMap.range_comp_le_range _ _
    · rw [← hPC, Matrix.mulVecLin_mul]
      exact LinearMap.range_comp_le_range _ _
  · simp only [Certificate.scoreMatrix, Matrix.map_mul, map_adjoint, hBm]
    have hsum : (∑ j, c.weight j • decode (c.neighbor j)).map embed =
        ∑ j, (c.weight j : ℝ) • denote (c.neighbor j) := by
      ext i j
      simp only [Matrix.map_apply, Matrix.sum_apply]
      rw [map_sum]
      change (∑ l, embed ((c.weight l • decode (c.neighbor l)) i j)) =
        ∑ l, ((c.weight l : ℝ) • denote (c.neighbor l)) i j
      apply Finset.sum_congr rfl
      intro l _
      exact congrFun (congrFun ((map_rat_smul (c.weight l) (decode (c.neighbor l))).trans
        (by rw [hNm])) i) j
    rw [hsum]
  · intro Q hQ hQQ hTr
    have hu := hUpper Q hQ hQQ hTr
    have ha := abs_nonneg ((trace ((denote c.candidate)ᴴ * c.scoreMatrix.map embed *
      denote c.candidate)).re - (trace (c.projector.map embed * c.scoreMatrix.map embed)).re)
    linarith
  · intro q hlo hhi
    apply (abs_le).2
    have h1 := neg_abs_le ((trace ((denote c.candidate)ᴴ * c.scoreMatrix.map embed *
      denote c.candidate)).re - (trace (c.projector.map embed * c.scoreMatrix.map embed)).re)
    have h2 := le_abs_self ((trace ((denote c.candidate)ᴴ * c.scoreMatrix.map embed *
      denote c.candidate)).re - (trace (c.projector.map embed * c.scoreMatrix.map embed)).re)
    constructor <;> linarith

end ProjectKoios.Numerics.Certificates.FrozenSelection
