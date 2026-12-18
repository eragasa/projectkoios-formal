/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.Matrix.Order
public import ProjectKoios.BandGauge.Alignment.FiniteFrame
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.KyFan

/-!
# SMV mixed input and current-window selection

Preserve bounded mixed inputs and optimize one frozen current-window score.

## i. Overview

Equation (20) mixes the previous output projector with the previous input. Its exact finite
iteration preserves the positive contractions; it need not preserve idempotence. Equation (21)
then compresses a weighted sum of the frozen mixed inputs, rather than of the earlier output
projectors alone. The existing range-constrained Ky Fan theorem supplies the exact block maximum.

## ii. Key results

- `mixedInputHistory_mem_Icc`: an initialized mixed sequence stays between zero and the identity.
- `mixedOuterWindowOperator_apply`: the entry formula in equation (21), including mixed inputs.
- `leadingMixedOuterWindowFrame_maximizes_score`: a constrained maximum for the frozen mixed score.

## iii. Table of contents

- A. Mixed input
- B. Compressed score
- C. Proof schematic

## iv. References

- Souza, Marzari and Vanderbilt, *Maximally Localized Wannier Functions for Entangled Energy Bands*,
  Phys. Rev. B **65**, 035109, arXiv `cond-mat/0108084v1`, §III.C, equations (19)–(21), PDF p. 5.
- `OuterWindow.lean` for the separate unmixed spillage minimum.

## A. Mixed input

All mixed matrices act in the same finite ambient coordinates. The source uses `0 < α ≤ 1`;
interval preservation also works at `α = 0`. The initial input and supplied output history are
explicit. No iteration for the output history is assumed or proved.

## B. Compressed score

Neighbors are kept in ambient coordinates; only the weighted sum is compressed by the current
outer isometry. A mixed input is not used as a frame projector in the Equation (9) identity.
The result is about the score for one frozen block, not descent of the unmixed mesh functional,
a solution of the ambient Eq. (19), or convergence.

## C. Proof schematic

```mermaid
flowchart TD
    mix[Convex mixing of previous output and input]
    invariant[Positive contraction interval at each step]
    weighted[Hermitian sum of frozen mixed inputs]
    compression[Current-window bra-ket compression]
    kyfan[Range-constrained Ky Fan]
    max[Leading lifted frame maximizes the frozen score]
    mix --> invariant --> weighted --> compression --> max
    kyfan --> max
```
-/

@[expose] public section

open scoped ComplexOrder InnerProductSpace Matrix MatrixOrder

namespace ProjectKoios.Papers.SouzaMarzariVanderbilt2001

open ProjectKoios.BandGauge.Alignment (ComplexFrame IsOrthonormalFrame)
open _root_.Matrix

/-! ## A. Mixed input -/

/-- Equation (20): mix the previous output projector with the previous mixed input, in that order.
The result lives in the same ambient coordinates and is not declared idempotent.
Project Koios declaration ID: `SMV2001-MIXING-DEF-001`. -/
noncomputable def mixProjectorInput {n : Type*} (α : ℝ) (previousOutput previousInput : Matrix n n ℂ) :
    Matrix n n ℂ :=
  α • previousOutput + (1 - α) • previousInput

/-- At unit weight the previous mixed input is discarded, as in the unmixed construction.
Project Koios declaration ID: `SMV2001-MIXING-LEM-001`. -/
lemma mixProjectorInput_one {n : Type*} (previousOutput previousInput : Matrix n n ℂ) :
    mixProjectorInput 1 previousOutput previousInput = previousOutput := by
  simp [mixProjectorInput]

/-- Convex mixing preserves the positive contraction interval. This is an order consequence of
Equation (20), not an assertion that a convex combination of different projectors is a projector.
Project Koios declaration ID: `SMV2001-MIXING-LEM-002`. -/
lemma mixProjectorInput_mem_Icc {n : Type*} [DecidableEq n]
    {α : ℝ} (hα₀ : 0 ≤ α) (hα₁ : α ≤ 1) {P Q : Matrix n n ℂ}
    (hP : P ∈ Set.Icc 0 1) (hQ : Q ∈ Set.Icc 0 1) :
    mixProjectorInput α P Q ∈ Set.Icc 0 1 := by
  have hβ : 0 ≤ 1 - α := sub_nonneg.mpr hα₁
  refine ⟨nonneg_iff_posSemidef.mpr ?_, Matrix.le_iff.mpr ?_⟩
  · exact ((nonneg_iff_posSemidef.mp hP.1).smul hα₀).add
      ((nonneg_iff_posSemidef.mp hQ.1).smul hβ)
  · have hsub : 1 - mixProjectorInput α P Q = mixProjectorInput α (1 - P) (1 - Q) := by
      unfold mixProjectorInput
      calc
        _ = (α + (1 - α)) • (1 : Matrix n n ℂ) - (α • P + (1 - α) • Q) := by simp
        _ = _ := by simp only [add_smul, smul_sub]; abel
    rw [hsub]
    exact ((Matrix.le_iff.mp hP.2).smul hα₀).add ((Matrix.le_iff.mp hQ.2).smul hβ)

/-- Iterate equation (20) from a supplied initial input, using an externally supplied previous
output history. Index `i + 1` uses output `i` and mixed input `i`.
Project Koios declaration ID: `SMV2001-MIXING-DEF-002`. -/
noncomputable def mixedInputHistory {n : Type*} (α : ℝ) (output : ℕ → Matrix n n ℂ)
    (initial : Matrix n n ℂ) : ℕ → Matrix n n ℂ
  | 0 => initial
  | i + 1 => mixProjectorInput α (output i) (mixedInputHistory α output initial i)

/-- The full input history remains in the positive contraction interval under the same bounds on
its initial input and supplied outputs. No asymptotic behavior of the coupled method is asserted.
Project Koios declaration ID: `SMV2001-MIXING-THM-001`. -/
theorem mixedInputHistory_mem_Icc {n : Type*} [DecidableEq n] {α : ℝ}
    (hα₀ : 0 ≤ α) (hα₁ : α ≤ 1) {output : ℕ → Matrix n n ℂ}
    {initial : Matrix n n ℂ} (hinitial : initial ∈ Set.Icc 0 1)
    (houtput : ∀ i, output i ∈ Set.Icc 0 1) (i : ℕ) :
    mixedInputHistory α output initial i ∈ Set.Icc 0 1 := by
  induction i with
  | zero => exact hinitial
  | succ i ih => exact mixProjectorInput_mem_Icc hα₀ hα₁ (houtput i) ih

/-! ## B. Compressed score -/

variable {Momentum : Type*} [Add Momentum] {ambientDimension windowDimension retainedRank : ℕ}

/-- The ambient operator of equation (19), using the mixed inputs as matrices rather than
substituting an output frame projector for each input.
Project Koios declaration ID: `SMV2001-MIXING-DEF-003`. -/
noncomputable def mixedNeighborOperator
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (input : Momentum → Matrix (Fin ambientDimension) (Fin ambientDimension) ℂ)
    (momentum : Momentum) : Matrix (Fin ambientDimension) (Fin ambientDimension) ℂ :=
  ∑ b ∈ displacements, (weight b : ℂ) • input (momentum + b)

/-- Real weights preserve Hermiticity of the frozen mixed neighbor operator, even if signed.
Exact mixed input histories satisfying the interval theorem supply the Hermitian premise.
Project Koios declaration ID: `SMV2001-MIXING-LEM-003`. -/
lemma mixedNeighborOperator_isHermitian
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (input : Momentum → Matrix (Fin ambientDimension) (Fin ambientDimension) ℂ)
    (momentum : Momentum) (hinput : ∀ b ∈ displacements, (input (momentum + b)).IsHermitian) :
    (mixedNeighborOperator displacements weight input momentum).IsHermitian := by
  rw [Matrix.IsHermitian, mixedNeighborOperator, Matrix.conjTranspose_sum]
  apply Finset.sum_congr rfl
  intro b hb
  rw [Matrix.conjTranspose_smul, (hinput b hb).eq]
  simp

/-- The compressed current-window matrix of equation (21), in the supplied outer frame.
Project Koios declaration ID: `SMV2001-MIXING-DEF-004`. -/
noncomputable def mixedOuterWindowOperator
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (input : Momentum → Matrix (Fin ambientDimension) (Fin ambientDimension) ℂ)
    (momentum : Momentum) : Matrix (Fin windowDimension) (Fin windowDimension) ℂ :=
  outerFrameᴴ * mixedNeighborOperator displacements weight input momentum * outerFrame

/-- Equation (21)'s compressed entries have the indicated bra-ket orientation. The ambient
operator is not assumed to map the current window into itself.
Project Koios declaration ID: `SMV2001-MIXING-LEM-004`. -/
lemma mixedOuterWindowOperator_apply
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (input : Momentum → Matrix (Fin ambientDimension) (Fin ambientDimension) ℂ)
    (momentum : Momentum) (i j : Fin windowDimension) :
    mixedOuterWindowOperator outerFrame displacements weight input momentum i j =
      ⟪(WithLp.toLp 2 (outerFrameᵀ i) : EuclideanSpace ℂ (Fin ambientDimension)),
        WithLp.toLp 2 ((mixedNeighborOperator displacements weight input momentum *
          outerFrame)ᵀ j)⟫_ℂ := by
  simpa only [mixedOuterWindowOperator, Matrix.mul_assoc] using
    (inner_matrix_col_col (𝕜 := ℂ) outerFrame
      (mixedNeighborOperator displacements weight input momentum * outerFrame) i j).symm

/-- Lift a leading retained-rank eigenframe of the Hermitian mixed current-window matrix into
ambient coordinates. This uses an exact noncomputable choice at ties, not a numerical diagonalizer.
Project Koios declaration ID: `SMV2001-MIXING-DEF-005`. -/
noncomputable def leadingMixedOuterWindowFrame
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (input : Momentum → Matrix (Fin ambientDimension) (Fin ambientDimension) ℂ)
    (momentum : Momentum) (hinput : ∀ b ∈ displacements, (input (momentum + b)).IsHermitian)
    (hrank : retainedRank ≤ windowDimension) : ComplexFrame (Fin ambientDimension) (Fin retainedRank) :=
  outerFrame * ProjectKoios.Matrix.leadingEigenframe
    (mixedOuterWindowOperator outerFrame displacements weight input momentum)
    (Matrix.isHermitian_conjTranspose_mul_mul outerFrame
      (mixedNeighborOperator_isHermitian displacements weight input momentum hinput))
    (by simpa using hrank)

/-- With the mixed inputs held fixed, the leading lifted frame attains the maximum real trace
score among orthonormal candidates in the exact current outer range. The maximum is equivalent to
minimizing a fixed constant minus this mixed score, not to descent of the unmixed mesh objective.
Project Koios declaration ID: `SMV2001-MIXING-THM-002`. -/
theorem leadingMixedOuterWindowFrame_maximizes_score
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (houter : IsOrthonormalFrame outerFrame)
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (input : Momentum → Matrix (Fin ambientDimension) (Fin ambientDimension) ℂ)
    (momentum : Momentum) (hinput : ∀ b ∈ displacements, (input (momentum + b)).IsHermitian)
    (hrank : retainedRank ≤ windowDimension)
    (candidate : ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (hcandidate : IsOrthonormalFrame candidate)
    (hcontained : LinearMap.range candidate.mulVecLin ≤ LinearMap.range outerFrame.mulVecLin) :
    let K := mixedNeighborOperator displacements weight input momentum
    let F := leadingMixedOuterWindowFrame outerFrame displacements weight input momentum hinput hrank
    IsOrthonormalFrame F ∧ LinearMap.range F.mulVecLin ≤ LinearMap.range outerFrame.mulVecLin ∧
      (trace (candidateᴴ * K * candidate)).re ≤ (trace (Fᴴ * K * F)).re := by
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · unfold IsOrthonormalFrame leadingMixedOuterWindowFrame
    rw [Matrix.conjTranspose_mul]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc outerFrameᴴ outerFrame, houter, Matrix.one_mul]
    exact ProjectKoios.Matrix.leadingEigenframe_isOrthonormal _ _ _
  · rw [leadingMixedOuterWindowFrame, Matrix.mulVecLin_mul]
    exact LinearMap.range_comp_le_range _ _
  · simpa only [leadingMixedOuterWindowFrame, mixedOuterWindowOperator] using
      ProjectKoios.Matrix.re_trace_compression_le_lifted_leadingEigenframe _
        (mixedNeighborOperator_isHermitian displacements weight input momentum hinput)
        outerFrame houter (by simpa using hrank) candidate hcandidate hcontained

end ProjectKoios.Papers.SouzaMarzariVanderbilt2001
