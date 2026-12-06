/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.SpecialFunctions.Pow.Integral
public import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
public import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Inverse moments from small-ball mass decay

A supercritical ball-mass rate makes an inverse-power moment genuinely integrable.

## i. Overview

The domain is a normed additive group with its Borel structure. For a finite measure μ, positive
real k and C ≥ 0, the estimate μ(B(a,r)) ≤ C r^(k+1) on 0 < r ≤ 1 implies finiteness of the
inverse-power moment of order k. This is a nonnegative extended integral, not a totalized real
integral being treated as finite. The density version then proves actual `IntegrableOn` of
`‖x-a‖^(-k) * f` for a nonnegative integrable real density on the unit ball.

The proof reuses Mathlib's positive-power layer-cake theorem, whose proof is Tonelli/Fubini.
For h(x) = ‖x-a‖⁻¹, the variable t is reciprocal radius: its superlevel set lies in B(a,t⁻¹).
At t > 1 the ball-mass estimate bounds the layer-cake integrand by C t⁻². At 0 < t ≤ 1 it is
bounded by μ(univ) t^(k-1), integrable because k > 0. The change of integration variable is the
source of the two kernels, not an assumed analytic package. Actual finiteness of the density
measure and its a.e. density transport are proved before concluding Bochner integrability.

No null-singleton hypothesis is needed in this direction: the totalized inverse is zero at the
center, so its positive superlevel sets omit the center. This does not justify the opposite
moment-to-mass implication at an atom. Exponent zero is intentionally not included here; a finite
measure or an integrable density handles that endpoint directly in consumers.

Promotion target: Mathlib `Analysis/SpecialFunctions/Pow/Integral.lean`, namespace `MeasureTheory`.
The Mathlib-only staging module has a genuine outside consumer in
`Analysis/UniqueContinuation/Garrigue.lean`; no carrier, physical model, source wrapper or UCP
premise is introduced. Promotion intent is not an upstream port or acceptance. Provenance:
`AUD-SRC-040`. Full proof companion: the source-facing weighted-finiteness equivalence dossier.

## ii. Key results

- `lintegral_inverse_rpow_lt_top_of_ball_mass_bound`: finite-measure inverse moment.
- `integrableOn_inverse_rpow_mul_of_ball_mass_bound`: actual weighted-density integrability.

## iii. Table of contents

- A. Layer-cake inverse moment
- B. Density-measure realization
- C. Proof schematic

## iv. References

- Pinned Mathlib `Analysis/SpecialFunctions/Pow/Integral.lean`,
  `lintegral_rpow_eq_lintegral_meas_lt_mul`; `Integral/Layercake.lean`, the underlying
  Tonelli/Fubini argument; `Analysis/SpecialFunctions/ImproperIntegrals.lean`, integrability
  of t⁻² on (1,∞); `intervalIntegral.intervalIntegrable_rpow'` for the near-zero kernel.
- Pinned Mathlib `MeasureTheory/Measure/WithDensity.lean`, actual finite density measures and
  `lintegral_withDensity_eq_lintegral_mul₀`; guarded Bochner/nonnegative-integral conversion.
- `AUD-SRC-040`: independently written generic derivation. The Garrigue source binding records
  the reciprocal-radius form of its source's radius-integration proof, not a different source claim.

## A. Layer-cake inverse moment
-/

@[expose] public section

open MeasureTheory Metric Set
open scoped ENNReal

namespace ProjectKoios.MeasureTheory

variable {E : Type*} [NormedAddCommGroup E] [MeasurableSpace E] [BorelSpace E]

/--
A finite measure with ball mass of order k+1 has a finite inverse-power moment of positive order k.

Project Koios declaration ID: `ANALYSIS-WEIGHTED-LEM-002`.

The radius range is exactly 0 < r ≤ 1. The layer-cake variable is reciprocal radius; the large
parameter kernel becomes t⁻², while the near-zero kernel is t^(k-1). The finite total mass is an
explicit hypothesis. No atomlessness, dimension or PDE assumption is required for this direction.
-/
lemma lintegral_inverse_rpow_lt_top_of_ball_mass_bound
    (μ : Measure E) [IsFiniteMeasure μ] (a : E) {k C : ℝ} (hk : 0 < k) (hC : 0 ≤ C)
    (hball : ∀ r : ℝ, 0 < r → r ≤ 1 →
      μ (ball a r) ≤ ENNReal.ofReal (C * r ^ (k + 1))) :
    (∫⁻ x, ENNReal.ofReal (‖x - a‖ ^ (-k)) ∂μ) < ∞ := by
  let F : ℝ → ℝ≥0∞ := fun t =>
    μ {x : E | t < ‖x - a‖⁻¹} * ENNReal.ofReal (t ^ (k - 1))
  have htail (t : ℝ) (ht : 1 < t) :
      μ {x : E | t < ‖x - a‖⁻¹} ≤ ENNReal.ofReal (C * (t⁻¹) ^ (k + 1)) := by
    have ht0 : 0 < t := zero_lt_one.trans ht
    apply (measure_mono (show {x : E | t < ‖x - a‖⁻¹} ⊆ ball a (t⁻¹) from ?_)).trans
      (hball (t⁻¹) (inv_pos.mpr ht0) (inv_le_one_of_one_le₀ ht.le))
    intro x hx
    have hn : 0 < ‖x - a‖ := by
      by_contra h
      have hz : ‖x - a‖ = 0 := le_antisymm (le_of_not_gt h) (norm_nonneg _)
      simp [hz] at hx
      linarith
    have hxt := (lt_inv_comm₀ ht0 hn).mp hx
    simpa only [mem_ball, dist_eq_norm] using hxt
  have hnear : (∫⁻ t in Ioc (0 : ℝ) 1, F t) < ∞ := by
    have hp : IntegrableOn (fun t : ℝ => t ^ (k - 1)) (Ioc 0 1) volume :=
      (intervalIntegral.intervalIntegrable_rpow' (by linarith : -1 < k - 1)).1
    calc
      (∫⁻ t in Ioc (0 : ℝ) 1, F t) ≤
          ∫⁻ t in Ioc (0 : ℝ) 1, μ univ * ENNReal.ofReal (t ^ (k - 1)) :=
        lintegral_mono (fun t => by
          have hm : μ {x : E | t < ‖x - a‖⁻¹} ≤ μ univ := measure_mono (subset_univ _)
          dsimp [F]
          gcongr)
      _ = μ univ * ∫⁻ t in Ioc (0 : ℝ) 1, ENNReal.ofReal (t ^ (k - 1)) := by
        rw [lintegral_const_mul' _ _ (measure_ne_top μ univ)]
      _ < ∞ := ENNReal.mul_lt_top (measure_lt_top μ univ) hp.lintegral_lt_top
  have hfar : (∫⁻ t in Ioi (1 : ℝ), F t) < ∞ := by
    have hp : IntegrableOn (fun t : ℝ => C * t ^ (-(2 : ℝ))) (Ioi 1) volume :=
      (integrableOn_Ioi_rpow_of_lt (by norm_num : -(2 : ℝ) < -1) zero_lt_one).const_mul C
    have hpoint : ∀ t ∈ Ioi (1 : ℝ), F t ≤ ENNReal.ofReal (C * t ^ (-(2 : ℝ))) := by
      intro t ht
      have ht0 : 0 < t := zero_lt_one.trans ht
      calc
        F t ≤ ENNReal.ofReal (C * (t⁻¹) ^ (k + 1)) * ENNReal.ofReal (t ^ (k - 1)) :=
          by
            have hm := htail t ht
            dsimp [F]
            gcongr
        _ = ENNReal.ofReal ((C * (t⁻¹) ^ (k + 1)) * t ^ (k - 1)) := by
          rw [ENNReal.ofReal_mul (mul_nonneg hC (Real.rpow_nonneg (inv_nonneg.mpr ht0.le) _))]
        _ = ENNReal.ofReal (C * t ^ (-(2 : ℝ))) := by
          have he : -(k + 1) + (k - 1) = (-(2 : ℝ)) := by ring
          rw [Real.inv_rpow ht0.le, ← Real.rpow_neg ht0.le, mul_assoc,
            ← Real.rpow_add ht0, he]
    exact lt_of_le_of_lt (setLIntegral_mono' measurableSet_Ioi hpoint) hp.lintegral_lt_top
  have hwhole : (∫⁻ t in Ioi (0 : ℝ), F t) < ∞ := by
    have hcover : Ioi (0 : ℝ) ⊆ Ioc 0 1 ∪ Ioi 1 := by
      intro t ht
      by_cases ht1 : t ≤ 1
      · exact Or.inl ⟨ht, ht1⟩
      · exact Or.inr (lt_of_not_ge ht1)
    exact lt_of_le_of_lt
      ((lintegral_mono_set hcover).trans (lintegral_union_le F _ _))
      (ENNReal.add_lt_top.mpr ⟨hnear, hfar⟩)
  have hnonneg : 0 ≤ᵐ[μ] (fun x : E => ‖x - a‖⁻¹) :=
    Filter.Eventually.of_forall (fun x => inv_nonneg.mpr (norm_nonneg _))
  have hmeas : Measurable (fun x : E => ‖x - a‖⁻¹) := by fun_prop
  simp_rw [Real.rpow_neg_eq_inv_rpow]
  rw [lintegral_rpow_eq_lintegral_meas_lt_mul μ hnonneg hmeas.aemeasurable hk]
  exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top hwhole

/-!
## B. Density-measure realization
-/

/--
Ball-mass decay of an actual nonnegative integrable density gives integrability of its inverse-weighted product.

Project Koios declaration ID: `ANALYSIS-WEIGHTED-LEM-003`.

The finite measure is the unit-ball restriction with density `ENNReal.ofReal f`. Its finiteness,
small-ball estimate and weighted-integral transport are established using actual integrability
and a.e. measurability. This result concludes Bochner integrability rather than merely bounding a
totalized integral; the exponent must be positive and the coefficient nonnegative.
-/
lemma integrableOn_inverse_rpow_mul_of_ball_mass_bound
    (μ : Measure E) (a : E) {k C : ℝ} (hk : 0 < k) (hC : 0 ≤ C)
    {f : E → ℝ} (hf : IntegrableOn f (ball a 1) μ)
    (hfn : 0 ≤ᵐ[μ.restrict (ball a 1)] f)
    (hball : ∀ r : ℝ, 0 < r → r ≤ 1 →
      (∫ x in ball a r, f x ∂μ) ≤ C * r ^ (k + 1)) :
    IntegrableOn (fun x => ‖x - a‖ ^ (-k) * f x) (ball a 1) μ := by
  let ν : Measure E := (μ.restrict (ball a 1)).withDensity (fun x => ENNReal.ofReal (f x))
  have : IsFiniteMeasure ν := isFiniteMeasure_withDensity hf.lintegral_lt_top.ne
  have hνball : ∀ r : ℝ, 0 < r → r ≤ 1 →
      ν (ball a r) ≤ ENNReal.ofReal (C * r ^ (k + 1)) := by
    intro r hr hr1
    have hsub : ball a r ⊆ ball a 1 := ball_subset_ball hr1
    calc
      ν (ball a r) = ∫⁻ x in ball a r, ENNReal.ofReal (f x) ∂(μ.restrict (ball a 1)) :=
        withDensity_apply _ measurableSet_ball
      _ = ∫⁻ x in ball a r, ENNReal.ofReal (f x) ∂μ := by
        rw [Measure.restrict_restrict_of_subset hsub]
      _ = ENNReal.ofReal (∫ x in ball a r, f x ∂μ) :=
        (ofReal_integral_eq_lintegral_ofReal (hf.mono_set hsub)
          (ae_restrict_of_ae_restrict_of_subset hsub hfn)).symm
      _ ≤ ENNReal.ofReal (C * r ^ (k + 1)) := ENNReal.ofReal_le_ofReal (hball r hr hr1)
  have hm := lintegral_inverse_rpow_lt_top_of_ball_mass_bound ν a hk hC hνball
  have hwmeas : Measurable (fun x : E => ‖x - a‖ ^ (-k)) := by fun_prop
  change (∫⁻ x, ENNReal.ofReal (‖x - a‖ ^ (-k))
    ∂(μ.restrict (ball a 1)).withDensity (fun x => ENNReal.ofReal (f x))) < ∞ at hm
  rw [lintegral_withDensity_eq_lintegral_mul₀ hf.aemeasurable.ennreal_ofReal
    hwmeas.ennreal_ofReal.aemeasurable] at hm
  have heq (x : E) : ENNReal.ofReal (f x) * ENNReal.ofReal (‖x - a‖ ^ (-k)) =
      ENNReal.ofReal (‖x - a‖ ^ (-k) * f x) := by
    rw [mul_comm, ENNReal.ofReal_mul (Real.rpow_nonneg (norm_nonneg _) _)]
  have hfinite : (∫⁻ x in ball a 1, ENNReal.ofReal (‖x - a‖ ^ (-k) * f x) ∂μ) < ∞ := by
    simpa only [Pi.mul_apply, heq] using hm
  refine ⟨hwmeas.aestronglyMeasurable.mul hf.aestronglyMeasurable, ?_⟩
  apply (hasFiniteIntegral_iff_ofReal ?_).mpr hfinite
  filter_upwards [hfn] with x hx
  exact mul_nonneg (Real.rpow_nonneg (norm_nonneg _) _) hx

/-!
## C. Proof schematic

```mermaid
flowchart TD
    finite["Finite measure; k > 0<br/>mass B_r <= C r^(k+1)"]
    layer["Pinned Tonelli layer-cake theorem<br/>h(x) = inverse norm(x-a)"]
    kernels["Near zero: finite mass times t^(k-1)<br/>At infinity: C t^(-2)"]
    moment["ANALYSIS-WEIGHTED-LEM-002<br/>inverse moment is finite"]
    density["Actual integrable nonnegative density<br/>unit-ball withDensity measure is finite"]
    transport["Proved density measure and a.e. transport<br/>nonnegative integral to Bochner integrability"]
    result["ANALYSIS-WEIGHTED-LEM-003<br/>inverse-weighted product is integrable"]
    finite --> layer
    layer --> kernels
    kernels --> moment
    density --> transport
    moment --> transport
    transport --> result
```
-/

end ProjectKoios.MeasureTheory
