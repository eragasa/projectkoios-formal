/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.MeasureTheory.Function.LpSeminorm.CompareExp
public import Mathlib.MeasureTheory.Function.LpSeminorm.LpNorm
public import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Finite-set square mass and a.e. zero-set Hölder

Actual Lq membership and finite set measure give guarded square-mass bounds, including removal of an a.e. zero set.

## i. Overview

For any measure, normed additive codomain, actual finite-exponent Lq function and q ≥ 2,
restriction to a finite-measure set gives actual square integrability. Native exponent
comparison yields integral_s ‖f‖² ≤ measure(s)^(1−2/q) lpNorm_q(f)². Extended norms and the
measure-power factor are checked finite before real conversion. No finite ambient measure,
nonzero set measure or complex scalar structure is required. The q = 2 endpoint is included;
at zero measure its exponent is zero and the ordinary convention 0^0 = 1 is not suppressed.

For a measurable set Z on which f is zero a.e., the integral over s equals that over s minus Z.
The same estimate then uses measure(s minus Z). No pointwise-zero representative is required,
and the restriction/integral decomposition is guarded by actual integrability. These are the
finite-set Hölder ingredients for the selected Garrigue positive-measure mechanism, not an
infinite-order or density-point conclusion.

Promotion target: Mathlib `MeasureTheory/Function/LpSeminorm/CompareExp.lean`, semantic namespace
`MeasureTheory`; local additions use `ProjectKoios.MeasureTheory`. This narrow staging file
imports only Mathlib and has a real outside consumer in Garrigue. It introduces no second Lp,
measure, wavefunction or inequality framework. Exact pinned candidates/hashes and all-three-
library fit are recorded in `AUD-SRC-051`; complete proofs appear with the source assembly in
`GARRIGUE2018-UCP-LEM-016-cutoff-kinetic-zero-set-holder.tex`.

## ii. Key results

- `integral_sq_norm_le_measure_rpow_mul_lpNorm_sq`: actual finite-set square integrability and the native Hölder measure factor.
- `integral_sq_norm_le_measure_sdiff_rpow_mul_lpNorm_sq`: removal of a measurable a.e. zero set before the same bound.

## iii. Table of contents

- A. Guarded finite-set exponent comparison
- B. A.e. zero-set removal
- C. Proof schematic

## iv. References

- Pinned Mathlib `eLpNorm_le_eLpNorm_mul_rpow_measure_univ`, `MemLp.mono_exponent` and
  `eLpNorm_mono_measure`: native Hölder/exponent comparison and restriction.
- Pinned Mathlib real `lpNorm` integral formula, `MemLp.integrable_norm_pow`, finite ENNReal
  conversion and real-power identities; actual finiteness is proved before algebra.
- Pinned Mathlib `integral_inter_add_sdiff` and restricted-measure a.e. transport: no
  pointwise strengthening of the supplied zero-set statement.
- Corrected Garrigue arXiv:1804.07564v7, §2 Step 1 Proposition 2.1, p. 5; comparison with
  de Figueiredo–Gossez Proposition 3 proof p. 344. These motivate the source consumer, not a
  claim that the whole source reduction has been proved.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped NNReal ENNReal
namespace ProjectKoios.MeasureTheory
variable {X F : Type*} [MeasurableSpace X] [NormedAddCommGroup F] {μ : Measure X}

/-!
## A. Guarded finite-set exponent comparison
-/

/--
An actual Lq function has finite square mass on a finite-measure set, with the Hölder measure factor.

Project Koios declaration ID: `ANALYSIS-HOLDER-LEM-001`.

The positive finite exponent q satisfies q ≥ 2. Actual integrability precedes the inequality.
Only the set measure is finite; the ambient measure may be infinite. Null sets and q = 2 are
included. No measurable-set premise is needed for this restriction inequality.
-/
lemma integral_sq_norm_le_measure_rpow_mul_lpNorm_sq {f : X → F} {q : ℝ≥0}
    (hq : 2 ≤ q) (hf : MemLp f (q:ℝ≥0∞) μ) {s : Set X} (hs : μ s ≠ ⊤) :
    IntegrableOn (fun x => ‖f x‖^2) s μ ∧
      (∫ x in s, ‖f x‖^2 ∂μ) ≤ (μ s).toReal^(1-2/(q:ℝ)) * (lpNorm f (q:ℝ≥0∞) μ)^2 := by
  have hqR : (2:ℝ) ≤ (q:ℝ) := by exact_mod_cast hq
  have hpq : (2:ℝ≥0∞) ≤ (q:ℝ≥0∞) := by exact_mod_cast hq
  have hexp : 0 ≤ (1/2:ℝ)-1/(q:ℝ) := by
    have hi := one_div_le_one_div_of_le (by norm_num : (0:ℝ) < 2) hqR
    linarith
  have : IsFiniteMeasure (μ.restrict s) := isFiniteMeasure_restrict.mpr hs
  have hfr := hf.restrict (s := s)
  have hf2 : MemLp f 2 (μ.restrict s) := hfr.mono_exponent hpq
  have hint : IntegrableOn (fun x => ‖f x‖^2) s μ :=
    hf2.integrable_norm_pow (by norm_num : (2:ℕ) ≠ 0)
  have he := eLpNorm_le_eLpNorm_mul_rpow_measure_univ hpq hfr.aestronglyMeasurable
  have hmono : eLpNorm f (q:ℝ≥0∞) (μ.restrict s) ≤ eLpNorm f (q:ℝ≥0∞) μ :=
    eLpNorm_mono_measure _ Measure.restrict_le_self
  have hbound : eLpNorm f 2 (μ.restrict s) ≤
      eLpNorm f (q:ℝ≥0∞) μ * (μ s)^((1/2:ℝ)-1/(q:ℝ)) := by
    have hh := he.trans (mul_le_mul' hmono le_rfl)
    simpa only [Measure.restrict_apply_univ,ENNReal.toReal_ofNat,ENNReal.coe_toReal] using hh
  have ht : eLpNorm f (q:ℝ≥0∞) μ * (μ s)^((1/2:ℝ)-1/(q:ℝ)) ≠ ⊤ :=
    ENNReal.mul_ne_top hf.eLpNorm_ne_top (ENNReal.rpow_lt_top_of_nonneg hexp hs).ne
  have hr : lpNorm f 2 (μ.restrict s) ≤
      lpNorm f (q:ℝ≥0∞) μ * (μ s).toReal^((1/2:ℝ)-1/(q:ℝ)) := by
    simpa only [lpNorm,ENNReal.toReal_mul,ENNReal.toReal_rpow] using ENNReal.toReal_mono ht hbound
  have hid : (lpNorm f 2 (μ.restrict s))^2 = ∫ x in s, ‖f x‖^2 ∂μ := by
    rw [lpNorm_eq_integral_norm_rpow_toReal (by norm_num) (by norm_num) hf2.aestronglyMeasurable]
    norm_num only [ENNReal.toReal_ofNat,Real.rpow_two]
    rw [← Real.sqrt_eq_rpow,Real.sq_sqrt (integral_nonneg fun x => sq_nonneg _)]
  have hfct : ((μ s).toReal^((1/2:ℝ)-1/(q:ℝ)))^2 = (μ s).toReal^(1-2/(q:ℝ)) := by
    rw [← Real.rpow_two,← Real.rpow_mul ENNReal.toReal_nonneg]
    congr 1
    ring
  refine ⟨hint,?_⟩
  rw [← hid]
  calc
    _ ≤ (lpNorm f (q:ℝ≥0∞) μ * (μ s).toReal^((1/2:ℝ)-1/(q:ℝ)))^2 :=
      (sq_le_sq₀ lpNorm_nonneg
        (mul_nonneg lpNorm_nonneg (Real.rpow_nonneg ENNReal.toReal_nonneg _))).mpr hr
    _ = _ := by rw [mul_pow,hfct]; ring

/-!
## B. A.e. zero-set removal
-/

/--
A finite-set square-mass bound uses only the measure outside a measurable a.e. zero set.

Project Koios declaration ID: `ANALYSIS-HOLDER-LEM-002`.

All square integrals are actual. The zero set need not have finite measure; only the set s is
finite in measure. Vanishing is a.e. on Z, not pointwise. The bound includes q = 2 and null or
empty sets without canceling a zero measure or identifying an infinite measure with its toReal.
-/
lemma integral_sq_norm_le_measure_sdiff_rpow_mul_lpNorm_sq {f : X → F} {q : ℝ≥0}
    (hq : 2 ≤ q) (hf : MemLp f (q:ℝ≥0∞) μ) {s Z : Set X} (hs : μ s ≠ ⊤)
    (hZ : MeasurableSet Z) (hz : f =ᵐ[μ.restrict Z] 0) :
    IntegrableOn (fun x => ‖f x‖^2) s μ ∧
      (∫ x in s, ‖f x‖^2 ∂μ) ≤ (μ (s\Z)).toReal^(1-2/(q:ℝ)) * (lpNorm f (q:ℝ≥0∞) μ)^2 := by
  have his := (integral_sq_norm_le_measure_rpow_mul_lpNorm_sq hq hf hs).1
  have hzero : (∫ x in s∩Z, ‖f x‖^2 ∂μ) = 0 := by
    apply integral_eq_zero_of_ae
    filter_upwards [ae_restrict_of_ae_restrict_of_subset inter_subset_right hz] with x hx
    simp [hx]
  have heq : (∫ x in s, ‖f x‖^2 ∂μ) = ∫ x in s\Z, ‖f x‖^2 ∂μ := by
    have hh := integral_inter_add_sdiff hZ his
    rw [hzero,zero_add] at hh
    exact hh.symm
  refine ⟨his,?_⟩
  rw [heq]
  exact (integral_sq_norm_le_measure_rpow_mul_lpNorm_sq hq hf
    (ne_top_of_le_ne_top hs (measure_mono sdiff_subset))).2
end ProjectKoios.MeasureTheory

/-!
## C. Proof schematic

```mermaid
flowchart TD
  data["Actual global Lq, q at least 2<br/>finite set measure; ambient may be infinite"]
  native["Native finite-measure exponent comparison<br/>restriction monotonicity"]
  finite["Actual L2 on restricted measure<br/>finite extended factors before toReal"]
  square["ANALYSIS-HOLDER-LEM-001<br/>guarded square-mass bound<br/>q equals 2 and null sets included"]
  zero["Measurable a.e. zero set<br/>integrable intersection has zero integral"]
  removed["ANALYSIS-HOLDER-LEM-002<br/>same mass on s minus Z<br/>smaller measure factor"]
  consumer["Garrigue critical zero-set mass consumer<br/>no density-point or UCP endpoint assumed"]
  data --> native
  native --> finite
  finite --> square
  square --> removed
  zero --> removed
  removed --> consumer
```
-/
