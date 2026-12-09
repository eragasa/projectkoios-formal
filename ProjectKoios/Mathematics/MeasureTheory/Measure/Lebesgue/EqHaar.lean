/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
# Critical Haar ball-volume factor

Positive-dimensional Haar scaling cancels the critical radius factor under a closed-ball complement bound.

## i. Overview

For a finite-dimensional real normed space with a Haar measure, compare the open-ball complement
with its closed-ball majorant. If the latter has at most ε times the closed-ball measure, then
its critical power times r⁻² is bounded by the fixed unit-ball factor times ε^(2/n). The radius
is positive, ε may be zero, and n > 0 is explicit. No open/closed boundary equality is assumed.
Finite closed-ball/complement measures precede real monotonicity. Native Haar scaling and
nonnegative real-power algebra perform the cancellation; no Γ/π ball-volume evaluation is needed.

This extends the matching Mathlib `MeasureTheory/Measure/Lebesgue/EqHaar.lean` subject, in semantic
`ProjectKoios.MeasureTheory`. It imports only Mathlib, and Garrigue is its actual outside consumer.
Staging is not an accepted upstream port; any contribution needs separate placement/import-layer
review. There is no new volume, norm, wavefunction, density or inequality framework. Complete proof
and source/API limits: `GARRIGUE2018-UCP-LEM-018-relative-volume-density-contraction.tex`, `AUD-SRC-052`.

## ii. Key result

- `critical_measure_factor_le_of_closedBall_sdiff_le`: the critical open-complement factor is bounded by the relative closed-complement threshold.

## iii. Table of contents

- A. Guarded Haar scaling and critical cancellation
- B. Proof schematic

## iv. References

- Pinned Mathlib `Measure.addHaar_real_closedBall'`: exact closed-unit-ball scaling.
- Pinned Mathlib finite compact-ball measure, restricted-set monotonicity and real powers.
- de Figueiredo–Gossez Proposition 3 proof p. 344: relative complement volume in (10), as adapted
  by corrected Garrigue v7 Proposition 2.1 p. 5. This volume step is not the complete reduction.
-/

@[expose] public section
noncomputable section
open MeasureTheory Metric Set
namespace ProjectKoios.MeasureTheory
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] (μ : Measure E) [μ.IsAddHaarMeasure]

/-! ## A. Guarded Haar scaling and critical cancellation -/

/--
A relative closed-ball complement bound cancels the critical open-ball radius factor.

Project Koios declaration ID: `ANALYSIS-VOLUME-LEM-001`.

The finite dimension n is positive and r > 0; ε ≥ 0 includes zero. Z need not be measurable
for this inequality. Actual finite complement/ball measures precede real conversion. No equality
between open/closed balls or their boundaries is used; their set inclusion suffices.
-/
lemma critical_measure_factor_le_of_closedBall_sdiff_le (hn : 0 < Module.finrank ℝ E)
    (x : E) {Z : Set E} {r ε : ℝ} (hr : 0 < r) (hε : 0 ≤ ε)
    (hsmall : (μ (closedBall x r \ Z)).toReal ≤ ε*(μ (closedBall x r)).toReal) :
    (μ (ball x r \ Z)).toReal^(2/(Module.finrank ℝ E:ℝ))*(r⁻¹)^2 ≤
      (μ (closedBall (0:E) 1)).toReal^(2/(Module.finrank ℝ E:ℝ))*ε^(2/(Module.finrank ℝ E:ℝ)) := by
  have hnR : 0 < (Module.finrank ℝ E:ℝ) := by exact_mod_cast hn
  have ht : 0 ≤ 2/(Module.finrank ℝ E:ℝ) := by positivity
  have hfin : μ (closedBall x r \ Z) ≠ ⊤ := ne_top_of_le_ne_top measure_closedBall_lt_top.ne (measure_mono sdiff_subset)
  have hmono : (μ (ball x r \ Z)).toReal ≤ (μ (closedBall x r \ Z)).toReal :=
    ENNReal.toReal_mono hfin (measure_mono (sdiff_subset_sdiff_left ball_subset_closedBall))
  have hscale : (μ (closedBall x r)).toReal = r^Module.finrank ℝ E*(μ (closedBall (0:E) 1)).toReal :=
    μ.addHaar_real_closedBall' x hr.le
  have hpow : ((r^Module.finrank ℝ E:ℝ))^(2/(Module.finrank ℝ E:ℝ)) = r^2 := by
    rw [← Real.rpow_natCast,← Real.rpow_mul hr.le]
    have hh : (Module.finrank ℝ E:ℝ)*(2/(Module.finrank ℝ E:ℝ)) = 2 := by field_simp
    rw [hh,Real.rpow_two]
  calc
    _ ≤ (ε*(r^Module.finrank ℝ E*(μ (closedBall (0:E) 1)).toReal))^(2/(Module.finrank ℝ E:ℝ))*(r⁻¹)^2 :=
      mul_le_mul_of_nonneg_right
        (Real.rpow_le_rpow ENNReal.toReal_nonneg (hmono.trans (by simpa only [hscale] using hsmall)) ht) (sq_nonneg _)
    _ = _ := by
      rw [Real.mul_rpow hε (mul_nonneg (pow_nonneg hr.le _) ENNReal.toReal_nonneg),
        Real.mul_rpow (pow_nonneg hr.le _) ENNReal.toReal_nonneg,hpow]
      field_simp
end ProjectKoios.MeasureTheory

/-!
## B. Proof schematic

```mermaid
flowchart TD
  input["Positive finite dimension n<br/>positive radius; nonnegative threshold"]
  small["Relative closed-ball complement bound<br/>open complement is a subset"]
  finite["Compact closed ball has finite measure<br/>finite complement before toReal monotonicity"]
  scaling["Native Haar closed-ball scaling<br/>r to power n times unit-ball measure"]
  power["Nonnegative power algebra<br/>n times 2/n equals 2; positive r cancels"]
  bound["ANALYSIS-VOLUME-LEM-001<br/>fixed unit-ball factor times threshold to power 2/n<br/>no boundary equality or density endpoint"]
  input --> power
  small --> finite
  finite --> power
  scaling --> power
  power --> bound
```
-/
