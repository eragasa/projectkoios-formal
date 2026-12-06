/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Quantitative norm estimates for local weak regularity

## i. Purpose and boundary

Native normed additive groups suffice for the two-term Young and finite-sum estimates.
The three-term and relative-error statements additionally use the native real scalar action.
No completeness, inner product, measure, potential or differential equation is assumed.
The factor two in the third input gives the proved error coefficient eight. These are
supporting inequalities, not continuation or recovery theorems.

## ii. API map

- `norm_add_sq_le_of_pos`: arbitrary positive Young parameter.
- `norm_add_three_sq_le_of_pos`: three-term estimate with coefficients two and eight.
- `norm_sum_sq_le_card_mul_sum_sq`: finite sums, including an empty index.
- `norm_sq_le_error_of_relative_bound`: exact relative-error rearrangement; its real remainder
  may have either sign. Strict absorption is a separate consumer obligation.

## iii. Contents and references

A. Quantitative Young inequalities; B. Finite sums; C. Relative-error rearrangement;
D. Proof schematic. Native pinned ingredients are the triangle inequality, finite real
Cauchy–Schwarz and elementary ordered-ring identities. Candidate identities and limits:
`AUD-SRC-054`. Complete nine-result companion, also covering the separate L2 and real-profile
subjects: `ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex`.

## A. Quantitative Young inequalities
-/

@[expose] public section

namespace ProjectKoios

/--
A normed additive group satisfies the quantitative two-term Young estimate.

Project Koios declaration ID: `ANALYSIS-NORM-LEM-001`.

The parameter is strictly positive; no inner product or completeness is needed. The proof
uses the triangle inequality and the nonnegative real square `(α * ‖x‖ - ‖y‖)^2`.
Complete proof: `ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex`; `AUD-SRC-054`.
-/
lemma norm_add_sq_le_of_pos {X : Type*} [NormedAddCommGroup X] (x y : X)
    {α : ℝ} (hα : 0 < α) :
    ‖x+y‖^2 ≤ (1+α)*‖x‖^2+(1+α⁻¹)*‖y‖^2 := by
  have hid : α*((1+α)*‖x‖^2+(1+α⁻¹)*‖y‖^2-(‖x‖+‖y‖)^2) =
      (α*‖x‖-‖y‖)^2 := by
    field_simp
    ring
  have hh : (‖x‖+‖y‖)^2 ≤ (1+α)*‖x‖^2+(1+α⁻¹)*‖y‖^2 := by
    nlinarith [sq_nonneg (α*‖x‖-‖y‖)]
  exact ((sq_le_sq₀ (norm_nonneg _) (add_nonneg (norm_nonneg _) (norm_nonneg _))).mpr
    (norm_add_le x y)).trans hh

/--
The three-term norm estimate retains the product factor two and the valid error coefficient eight.

Project Koios declaration ID: `ANALYSIS-NORM-LEM-002`.

Apply the two-term estimate to `x` and `y + 2 • z`, then its parameter-one instance to the
latter sum. This does not assert the smaller coefficient four printed in the selected
Garrigue proof display. Complete proof: `ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex`;
source delta and the exact scalar diagnostic: `AUD-SRC-054`.
-/
lemma norm_add_three_sq_le_of_pos {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (x y z : X) {α : ℝ} (hα : 0 < α) :
    ‖x+y+(2:ℝ) • z‖^2 ≤
      (1+α)*‖x‖^2+2*(1+α⁻¹)*‖y‖^2+8*(1+α⁻¹)*‖z‖^2 := by
  have h := ProjectKoios.norm_add_sq_le_of_pos x (y+(2:ℝ) • z) hα
  have he := ProjectKoios.norm_add_sq_le_of_pos y ((2:ℝ) • z) (α := 1) zero_lt_one
  have hn : ‖(2:ℝ) • z‖^2 = 4*‖z‖^2 := by rw [norm_smul,mul_pow]; norm_num
  rw [hn] at he
  norm_num at he
  have hh := mul_le_mul_of_nonneg_left he (show 0 ≤ 1+α⁻¹ by positivity)
  rw [add_assoc]
  nlinarith

/-! ## B. Finite sums -/

/--
The square norm of a finite native sum is bounded by cardinality times the sum of norm squares.

Project Koios declaration ID: `ANALYSIS-NORM-LEM-003`.

Only the triangle inequality and finite real Cauchy–Schwarz are used. Empty indices and
incomplete normed additive codomains are included. Complete proof:
`ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex`; `AUD-SRC-054`.
-/
lemma norm_sum_sq_le_card_mul_sum_sq {X ι : Type*} [NormedAddCommGroup X] [Fintype ι]
    (f : ι → X) : ‖∑ i, f i‖^2 ≤ (Fintype.card ι:ℝ)*∑ i, ‖f i‖^2 := by
  have hc := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun _ : ι => (1:ℝ))
    (fun i => ‖f i‖)
  simp only [one_mul,one_pow,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one] at hc
  have hn := norm_sum_le Finset.univ f
  have hs : 0 ≤ ∑ i, ‖f i‖ := Finset.sum_nonneg fun _ _ => norm_nonneg _
  exact ((sq_le_sq₀ (norm_nonneg _) hs).mpr hn).trans hc

/-! ## C. Relative-error rearrangement -/

/--
Relative norm control and the proved three-term Young estimate give the exact absorbable error bound.

Project Koios declaration ID: `ANALYSIS-NORM-LEM-004`.

Here `0 ≤ a ≤ 1` is explicit, the parameter is positive, and the real remainder `b` is signed.
The conclusion does not assume that `1-a*(1+α)` is positive. A source consumer must derive
its usable nonnegative relative coefficient and prove strict absorption separately.
Complete proof: `ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex`; `AUD-SRC-054`.
-/
lemma norm_sq_le_error_of_relative_bound {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (x y z : X) {a b α : ℝ} (ha : 0 ≤ a) (ha1 : a ≤ 1) (hα : 0 < α)
    (hrel : ‖x‖^2 ≤ a*‖x+y+(2:ℝ) • z‖^2+b) :
    (1-a*(1+α))*‖x‖^2 ≤ 2*(1+α⁻¹)*‖y‖^2+8*(1+α⁻¹)*‖z‖^2+b := by
  have hy := ProjectKoios.norm_add_three_sq_le_of_pos x y z hα
  have hrel' := hrel.trans (add_le_add (mul_le_mul_of_nonneg_left hy ha) le_rfl)
  have he : a*(2*(1+α⁻¹)*‖y‖^2+8*(1+α⁻¹)*‖z‖^2) ≤
      2*(1+α⁻¹)*‖y‖^2+8*(1+α⁻¹)*‖z‖^2 :=
    mul_le_of_le_one_left (by positivity) ha1
  nlinarith only [hrel',he]

end ProjectKoios

/-!
## D. Proof schematic

```mermaid
flowchart TD
    square["Nonnegative real square and triangle inequality"]
    young["NORM001: positive-parameter two-term Young"]
    three["NORM002: product factor two and error coefficient eight"]
    finite["NORM003: finite real Cauchy-Schwarz and empty indices"]
    relative["NORM004: exact relative-error rearrangement"]
    consumer["Actual local cutoff consumers; strict absorption remains explicit"]
    square --> young --> three --> relative --> consumer
    finite --> consumer
```
-/
