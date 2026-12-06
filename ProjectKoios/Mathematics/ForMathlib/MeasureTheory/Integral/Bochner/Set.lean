/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import ProjectKoios.Mathematics.ForMathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-!
# Guarded ball mass, inverse moments and centered norm decay

A finite inverse-power-weighted integral bounds nonnegative mass on every smaller ball.

## i. Overview

The domain is a normed additive group with its Borel structure. The measure has null singletons;
this is essential because the real inverse power is totalized at the center. For a nonnegative
integrable real density `f`, a nonnegative real exponent `k`, and `0 < r ≤ R`, the result is
`∫ B(a,r), f ≤ r^k * ∫ B(a,R), ‖x-a‖^(-k) * f`. Both integral expressions have actual
integrability hypotheses, so totalized Bochner integrals do not stand in for finiteness.

Away from the center, multiplication of opposite powers gives one. Monotonicity of the positive
power on the smaller ball gives the pointwise comparison; integral monotonicity and restriction
then give the bound. The origin/center convention is handled only by the explicit null-singleton
hypothesis. No dimension, PDE, wavefunction, unique-continuation or pointwise-zero conclusion is
asserted. Exponent zero is included; the radius must be strictly positive.

Promotion target: Mathlib `MeasureTheory/Integral/Bochner/Set.lean`, namespace `MeasureTheory`.
This Mathlib/same-staging-only module has a genuine outside consumer in
`Analysis/UniqueContinuation/Garrigue.lean`. It creates no carrier or new integration operation.
Promotion intent is not an upstream port or acceptance. Provenance: `AUD-SRC-039`.

The subsequent norm-valued mass lemmas need neither null singletons nor a complete, scalar or
Hilbert codomain. Actual outer-ball square integrability gives bounded-radius monotonicity;
proved finite dyadic iteration converts every positive small-scale doubling coefficient into
all real nonnegative mass orders. The center is arbitrary and only tested bounded-radius masses
are used. This is reusable for native spinor-valued functions without proving a coupled SOC PDE.
No new mass/wavefunction predicate is introduced. Exact native/source fit: `AUD-SRC-053`.

## ii. Key results

- `integral_ball_le_rpow_mul_inverse_weighted_integral`: the quantitative ball-mass estimate.
- `monotoneOn_integral_ball_sq_norm`: actual norm mass is monotone below the supplied outer radius.
- `exists_ball_sq_norm_rpow_bound_of_doubling`: centered norm mass has all real orders from proved small doubling.

## iii. Table of contents

- A. Weighted ball-mass estimate
- B. Centered norm-valued mass and finite dyadic decay
- C. Proof schematic

## iv. References

- Pinned Mathlib `MeasureTheory/Integral/Bochner/Set.lean`, `setIntegral_mono_on_ae` and
  `setIntegral_mono_set`; `Analysis/SpecialFunctions/Pow/Real.lean`, `Real.rpow_add` and
  `Real.rpow_le_rpow`; `Measure.ae_ne` removes the center singleton.
- `AUD-SRC-039`: independent source-neutral derivation. The source-facing Garrigue adaptation
  and complete proof companion are owned outside generic staging.

## A. Weighted ball-mass estimate
-/

@[expose] public section

open MeasureTheory Metric Set

namespace ProjectKoios.MeasureTheory

variable {E : Type*} [NormedAddCommGroup E] [MeasurableSpace E] [BorelSpace E]
  {μ : Measure E} [NullSingletonClass μ]

/--
An integrable inverse-power moment bounds nonnegative mass on a smaller ball.

Project Koios declaration ID: `ANALYSIS-WEIGHTED-LEM-001`.

## Assumptions and conventions

The density is nonnegative a.e., both unweighted and weighted densities are integrable on the
outer ball, and the radius is positive with `r ≤ R`. All real exponents `k ≥ 0` are permitted.
Null singletons are essential: at `x = a` a totalized negative power does not justify cancellation.
The result concerns integral mass, not pointwise decay or a PDE continuation principle.
-/
lemma integral_ball_le_rpow_mul_inverse_weighted_integral
    (a : E) {r R k : ℝ} (hr : 0 < r) (hrR : r ≤ R) (hk : 0 ≤ k)
    {f : E → ℝ} (hfn : 0 ≤ᵐ[μ] f)
    (hf : IntegrableOn f (ball a R) μ)
    (hw : IntegrableOn (fun x => ‖x - a‖ ^ (-k) * f x) (ball a R) μ) :
    (∫ x in ball a r, f x ∂μ) ≤
      r ^ k * ∫ x in ball a R, ‖x - a‖ ^ (-k) * f x ∂μ := by
  have hsub : ball a r ⊆ ball a R := ball_subset_ball hrR
  have hpoint : ∀ᵐ x ∂μ, x ∈ ball a r →
      f x ≤ r ^ k * (‖x - a‖ ^ (-k) * f x) := by
    filter_upwards [hfn, μ.ae_ne a] with x hx hxa hxball
    have hn : 0 < ‖x - a‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hxa)
    have hnr' : ‖x - a‖ < r := by
      simpa only [mem_ball, dist_eq_norm] using hxball
    have hnr : ‖x - a‖ ≤ r := hnr'.le
    calc
      f x = ‖x - a‖ ^ k * (‖x - a‖ ^ (-k) * f x) := by
        rw [← mul_assoc, ← Real.rpow_add hn, add_neg_cancel, Real.rpow_zero, one_mul]
      _ ≤ r ^ k * (‖x - a‖ ^ (-k) * f x) :=
        mul_le_mul_of_nonneg_right (Real.rpow_le_rpow hn.le hnr hk)
          (mul_nonneg (Real.rpow_nonneg hn.le _) hx)
  have hwn : 0 ≤ᵐ[μ.restrict (ball a R)] (fun x => ‖x - a‖ ^ (-k) * f x) := by
    filter_upwards [ae_restrict_of_ae hfn] with x hx
    exact mul_nonneg (Real.rpow_nonneg (norm_nonneg _) _) hx
  calc
    (∫ x in ball a r, f x ∂μ) ≤
        ∫ x in ball a r, r ^ k * (‖x - a‖ ^ (-k) * f x) ∂μ :=
      setIntegral_mono_on_ae (hf.mono_set hsub) ((hw.mono_set hsub).const_mul _)
        measurableSet_ball hpoint
    _ = r ^ k * ∫ x in ball a r, ‖x - a‖ ^ (-k) * f x ∂μ := integral_const_mul _ _
    _ ≤ r ^ k * ∫ x in ball a R, ‖x - a‖ ^ (-k) * f x ∂μ :=
      mul_le_mul_of_nonneg_left
        (setIntegral_mono_set hw hwn (Filter.Eventually.of_forall hsub))
        (Real.rpow_nonneg hr.le _)

end ProjectKoios.MeasureTheory

/-!
## B. Centered norm-valued mass and finite dyadic decay
-/

namespace ProjectKoios.MeasureTheory

/--
Actual centered square norm mass is monotone on the bounded radii where outer-ball integrability is supplied.

Project Koios declaration ID: `ANALYSIS-MASS-LEM-001`.

Any normed additive codomain and any measure are allowed. No null-singleton, Borel-space,
finite ambient measure or global original L² premise is introduced. The claim is MonotoneOn
radii at most R, not global monotonicity of potentially nonintegrable/totalized larger masses.
-/
lemma monotoneOn_integral_ball_sq_norm {X F : Type*} [PseudoMetricSpace X] [MeasurableSpace X]
    [NormedAddCommGroup F] {μ : Measure X} {ψ : X → F} (x₀ : X) {R : ℝ}
    (hmass : IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ R) μ) :
    MonotoneOn (fun r : ℝ => ∫ x in ball x₀ r, ‖ψ x‖^2 ∂μ) (Iic R) := by
  intro r hr s hs hrs
  exact setIntegral_mono_set (hmass.mono_set (ball_subset_ball hs))
    (Filter.Eventually.of_forall fun _ => sq_nonneg _) (Filter.Eventually.of_forall fun _ hx => ball_subset_ball hrs hx)

/--
Arbitrarily small centered mass doubling gives actual square integrability and every nonnegative real decay order.

Project Koios declaration ID: `ANALYSIS-MASS-LEM-002`.

The codomain is any normed additive group, including native spin Hilbert spaces. Actual unit-ball
square integrability precedes monotonicity and iteration. For each k ≥ 0 the positive constant
precedes all tested 0 < r ≤ 1; zero mass, order zero and dyadic endpoints are covered. No PDE,
pointwise zero, global original regularity or boundary trace is asserted. Applying this to a
coupled spin/SOC model still requires its own proved contraction hypothesis.
-/
lemma exists_ball_sq_norm_rpow_bound_of_doubling {X F : Type*} [PseudoMetricSpace X] [MeasurableSpace X]
    [NormedAddCommGroup F] {μ : Measure X} {ψ : X → F} (x₀ : X)
    (hmass : IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ 1) μ)
    (hsmall : ∀ κ : ℝ, 0 < κ → ∃ ρ : ℝ, 0 < ρ ∧ ρ ≤ 1/2 ∧ ∀ r : ℝ, 0 < r → r ≤ ρ →
      (∫ x in ball x₀ r, ‖ψ x‖^2 ∂μ) ≤ κ*(∫ x in ball x₀ (2*r), ‖ψ x‖^2 ∂μ)) :
    ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1 →
      IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ r) μ ∧
      (∫ x in ball x₀ r, ‖ψ x‖^2 ∂μ) ≤ C*r^k := by
  have hm := monotoneOn_integral_ball_sq_norm x₀ hmass
  obtain h := ProjectKoios.Asymptotics.exists_rpow_bound_of_arbitrarily_small_doubling
    (fun r hr s hs hrs => hm hr.2 hs.2 hrs) (integral_nonneg fun _ => sq_nonneg _) hsmall
  intro k hk
  obtain ⟨C,hC,hbound⟩ := h k hk
  exact ⟨C,hC,fun r hr hr1 => ⟨hmass.mono_set (ball_subset_ball hr1),hbound r hr hr1⟩⟩

/-!
## C. Proof schematic

```mermaid
flowchart TD
    assumptions["Nonnegative density; actual integrability<br/>0 < r <= R; real k >= 0"]
    nullCenter["Null singleton at the center<br/>opposite powers cancel only away from it"]
    pointwise["On the smaller ball<br/>f <= r^k norm(x-a)^(-k) f a.e."]
    integral["Integral monotonicity<br/>then restriction to the outer ball"]
    result["ANALYSIS-WEIGHTED-LEM-001<br/>quantitative ball-mass bound"]
    assumptions --> pointwise
    nullCenter --> pointwise
    pointwise --> integral
    assumptions --> integral
    integral --> result
    actual["Actual centered unit-ball square norm mass<br/>arbitrary normed codomain; atoms allowed"]
    mono["ANALYSIS-MASS-LEM-001<br/>bounded-radius monotonicity<br/>not a totalized global claim"]
    doubling["Every positive uniform mass contraction<br/>radius chosen before all tested smaller radii"]
    finite["ANALYSIS-DYADIC-LEM-001<br/>proved finite power-scale induction<br/>positive bound on the full unit interval"]
    decay["ANALYSIS-MASS-LEM-002<br/>centered actual norm mass, all real orders<br/>spinor-ready core, not a SOC PDE proof"]
    actual --> mono
    mono --> finite
    doubling --> finite
    finite --> decay
```
-/

end ProjectKoios.MeasureTheory
