/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.MeasureTheory.Covering.DensityTheorem
public import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# A fixed Haar density point and uniform small complements

Native closed-ball density selects one point, then every positive complement threshold has a uniform smaller-radius bound.

## i. Overview

A measurable positive-measure set in a finite-dimensional real normed Haar space contains one
fixed point at which its closed-ball density ratio tends to one. Native uniform local doubling,
second countability and local finiteness are instantiated, not supplied as an assumed density
endpoint. The set need not have finite measure, and zero dimension is allowed. Point selection
precedes all thresholds/scales; no function value or pointwise zero statement is inferred.

At a supplied density-one point, convert the ratio to real values continuously at one. For every
ε > 0, choose a positive radius ≤ 1/2 before all tested smaller positive radii. Closed-ball
measure is then finite and strictly positive; measurable intersection/complement decomposition
proves the actual real-measure complement bound. A totalized ratio at zero/negative radii is not
used to justify cancellation. No PDE transport, dyadic decay or UCP endpoint is asserted.

The matching native subject is `MeasureTheory/Covering/DensityTheorem.lean`; semantic namespace
`ProjectKoios.MeasureTheory`. This imports only Mathlib and has an actual Garrigue consumer.
Staging is not upstream acceptance; no new density/measure framework or compatibility facade is
introduced. Exact pinned fit is `AUD-SRC-052`; complete proofs are in the source-assembly companion
`GARRIGUE2018-UCP-LEM-018-relative-volume-density-contraction.tex`.

## ii. Key results

- `exists_fixed_closedBall_density_point`: a positive-measure set has one fixed native density point.
- `exists_radius_measure_closedBall_sdiff_le`: density one gives an actual small-complement bound uniformly at smaller positive radii.

## iii. Table of contents

- A. One fixed point from native density
- B. Every positive threshold has a uniform radius
- C. Proof schematic

## iv. References

- Pinned Mathlib `IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div`, native Haar doubling
  and `ae_neBot`: no finite set measure is needed to select one point.
- Pinned Mathlib continuous `ENNReal.toReal` at one, positive finite closed-ball measures,
  `measure_inter_add_sdiff`, and `mem_nhdsGT_iff_exists_Ioc_subset`.
- de Figueiredo–Gossez Proposition 3 proof p. 344 and corrected Garrigue v7 Proposition 2.1 p. 5:
  only the fixed density-point/complement mechanism, not the full positive-measure reduction.
-/

@[expose] public section
noncomputable section
open MeasureTheory Metric Filter Set
open scoped Topology ENNReal
namespace ProjectKoios.MeasureTheory
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] (μ : Measure E) [μ.IsAddHaarMeasure]

/-! ## A. One fixed point from native density -/

/--
A measurable positive-measure set contains one fixed closed-ball density-one point.

Project Koios declaration ID: `ANALYSIS-DENSITYPOINT-LEM-001`.

The set may have infinite measure. Native Haar doubling/density are instantiated and the
restricted measure is proved nonzero before extracting a point from its a.e. conclusion.
The point precedes every radius/threshold. Zero dimension is included. No function or pointwise
vanishing claim is part of the conclusion.
-/
lemma exists_fixed_closedBall_density_point {Z : Set E} (hZ : MeasurableSet Z) (hpos : μ Z ≠ 0) :
    ∃ x ∈ Z, Tendsto (fun r : ℝ => μ (Z ∩ closedBall x r) / μ (closedBall x r)) (𝓝[>] 0) (𝓝 1) := by
  have : (ae (μ.restrict Z)).NeBot := ae_neBot.mpr (fun h => hpos (Measure.restrict_eq_zero.mp h))
  obtain ⟨x,hx,hden⟩ := ((ae_restrict_mem hZ).and (IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div μ Z 1)).exists
  refine ⟨x,hx,hden (fun _ : ℝ => x) id tendsto_id ?_⟩
  filter_upwards [self_mem_nhdsWithin] with r hr
  simpa only [one_mul,id_eq] using mem_closedBall_self (le_of_lt (show 0 < r from hr))

/-! ## B. Every positive threshold has a uniform radius -/

omit [BorelSpace E] in
/--
Closed-ball density one yields each positive complement threshold at all sufficiently small positive radii.

Project Koios declaration ID: `ANALYSIS-DENSITYPOINT-LEM-002`.

The point is fixed before ε > 0; a radius 0 < ρ ≤ 1/2 precedes every 0 < r ≤ ρ. All closed-ball,
intersection and complement measures used in real algebra are finite, and the ball measure is
positive before division. Zero dimension is allowed; no original function/global regularity or
pointwise zero is asserted. The supplied native density limit is not an infinite-order endpoint.
-/
lemma exists_radius_measure_closedBall_sdiff_le {Z : Set E} (hZ : MeasurableSet Z) {x : E}
    (hd : Tendsto (fun r : ℝ => μ (Z ∩ closedBall x r) / μ (closedBall x r)) (𝓝[>] 0) (𝓝 1)) :
    ∀ ε : ℝ, 0 < ε → ∃ ρ : ℝ, 0 < ρ ∧ ρ ≤ 1/2 ∧ ∀ r : ℝ, 0 < r → r ≤ ρ →
      (μ (closedBall x r \ Z)).toReal ≤ ε*(μ (closedBall x r)).toReal := by
  intro ε hε
  have hdR : Tendsto (fun r : ℝ => (μ (Z ∩ closedBall x r)).toReal/(μ (closedBall x r)).toReal)
      (𝓝[>] 0) (𝓝 (1:ℝ)) := by
    simpa only [Function.comp_def,ENNReal.toReal_div,ENNReal.toReal_one] using
      (ENNReal.continuousAt_toReal (by norm_num : (1:ℝ≥0∞) ≠ ⊤)).tendsto.comp hd
  have hev : ∀ᶠ r : ℝ in 𝓝[>] 0, 1-ε < (μ (Z ∩ closedBall x r)).toReal/(μ (closedBall x r)).toReal :=
    hdR.eventually (Ioi_mem_nhds (by linarith : 1-ε < (1:ℝ)))
  obtain ⟨δ,hδ,hδprop⟩ := mem_nhdsGT_iff_exists_Ioc_subset.mp hev
  refine ⟨min δ (1/2),lt_min hδ (by norm_num),min_le_right _ _,?_⟩
  intro r hr hrρ
  have hh := hδprop ⟨hr,hrρ.trans (min_le_left _ _)⟩
  have hfin : μ (closedBall x r) ≠ ⊤ := measure_closedBall_lt_top.ne
  have hint : μ (closedBall x r ∩ Z) ≠ ⊤ := ne_top_of_le_ne_top hfin (measure_mono inter_subset_left)
  have hdiff : μ (closedBall x r \ Z) ≠ ⊤ := ne_top_of_le_ne_top hfin (measure_mono sdiff_subset)
  have hsum := congrArg ENNReal.toReal (measure_inter_add_sdiff (μ := μ) (closedBall x r) hZ)
  rw [ENNReal.toReal_add hint hdiff,inter_comm] at hsum
  have hvol : 0 < (μ (closedBall x r)).toReal := ENNReal.toReal_pos (Metric.measure_closedBall_pos μ x hr).ne' hfin
  have hh' : (1-ε)*(μ (closedBall x r)).toReal < (μ (Z ∩ closedBall x r)).toReal := (lt_div_iff₀ hvol).mp hh
  nlinarith [hsum]
end ProjectKoios.MeasureTheory

/-!
## C. Proof schematic

```mermaid
flowchart TD
  positive["Measurable set has nonzero measure<br/>infinite measure allowed"]
  native["Native Haar doubling and closed-ball density<br/>a.e. on the restricted measure"]
  point["ANALYSIS-DENSITYPOINT-LEM-001<br/>one fixed point in the set<br/>before every threshold and scale"]
  limit["Real conversion continuous at one<br/>eventually density exceeds 1 minus epsilon"]
  finite["Tested radius positive<br/>ball positive and finite; finite intersection and complement"]
  small["ANALYSIS-DENSITYPOINT-LEM-002<br/>one positive radius at most 1/2<br/>uniform complement bound below it"]
  positive --> point
  native --> point
  point --> limit
  limit --> small
  finite --> small
```
-/
