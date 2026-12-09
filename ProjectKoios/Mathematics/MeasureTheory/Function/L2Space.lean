/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.MeasureTheory.Integral.Bochner.Set

/-!
# Actual L2 norm and supported mass estimates

## i. Purpose and boundary

These supporting facts concern native `Lp F 2 μ` classes for any measure and a complex
inner-product codomain. Codomain completeness is not required. Every norm-square integral
used below is genuinely integrable. An original function need not be globally L2 or measurable
outside the supplied set; only its displayed restricted integrability or a.e. equality is used.
No new mass, wavefunction or Sobolev carrier is introduced.

## ii. API map

- `norm_sq_eq_integral_sq_norm`: actual L2 norm square and representative integral.
- `norm_sq_le_mul_setIntegral_of_ae_smul`: supported scalar multiplication with an actual
  outer-mass guard and an explicit nonnegative multiplier bound.
- `integrableOn_sq_norm_and_integral_le_norm_sq_of_ae`: a restricted a.e. representative has
  actual local square integrability and mass at most the given L2 norm square.

## iii. Contents and references

A. Norm square; B. Supported multiplier; C. Restricted representative; D. Proof schematic.
Native pinned ingredients: `L2.inner_def`, `L2.integrable_inner`, guarded real Bochner
integration and set-integral monotonicity. Candidate identities: `AUD-SRC-054`. Complete proof:
`ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex`. These estimates do not assert a PDE,
continuation, nonvanishing or potential-recovery endpoint.

## A. Norm square
-/

@[expose] public section

open MeasureTheory Filter Set

namespace ProjectKoios.MeasureTheory.L2
variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℂ F]

/--
The actual native L2 norm square equals the genuine integral of representative norm square.

Project Koios declaration ID: `ANALYSIS-L2-LEM-001`.

Any measure is allowed and the complex inner-product codomain need not be complete. Native
L2 inner-product integrability justifies commuting the real part with the integral.
Complete proof: `ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex`; `AUD-SRC-054`.
-/
lemma norm_sq_eq_integral_sq_norm {X : Type*} [MeasurableSpace X] {μ : Measure X}
    (u : Lp F 2 μ) : ‖u‖^2 = ∫ x, ‖u x‖^2 ∂μ := by
  rw [norm_sq_eq_re_inner (𝕜 := ℂ) u,_root_.MeasureTheory.L2.inner_def,
    ← integral_re (_root_.MeasureTheory.L2.integrable_inner (𝕜 := ℂ) u u)]
  apply integral_congr_ae
  exact Eventually.of_forall fun x => (norm_sq_eq_re_inner (𝕜 := ℂ) (u x)).symm

/-! ## B. Supported multiplier -/

/--
An actual supported scalar-multiplier L2 representative has a guarded outer-mass norm bound.

Project Koios declaration ID: `ANALYSIS-L2-LEM-002`.

The original function has actual square integrability only on the measurable supplied set.
Its values and measurability outside that set are unrestricted. The real multiplier vanishes
there and has absolute value at most the explicit nonnegative constant on the set.
Complete proof: `ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex`; `AUD-SRC-054`.
-/
lemma norm_sq_le_mul_setIntegral_of_ae_smul {X : Type*} [MeasurableSpace X] {μ : Measure X}
    (u : Lp F 2 μ) {ψ : X → F} {η : X → ℝ} {s : Set X} (hs : MeasurableSet s)
    (hu : u =ᵐ[μ] (fun x => η x • ψ x)) (hm : IntegrableOn (fun x => ‖ψ x‖^2) s μ)
    {B : ℝ} (hB : 0 ≤ B) (hη0 : ∀ x, x ∉ s → η x = 0) (hηB : ∀ x ∈ s, |η x| ≤ B) :
    ‖u‖^2 ≤ B^2*∫ x in s, ‖ψ x‖^2 ∂μ := by
  have hi : Integrable (fun x => ‖η x • ψ x‖^2) μ :=
    ((memLp_two_iff_integrable_sq_norm (Lp.aestronglyMeasurable u)).mp (Lp.memLp u)).congr
      (hu.mono fun x hx => congrArg (fun z : F => ‖z‖^2) hx)
  rw [ProjectKoios.MeasureTheory.L2.norm_sq_eq_integral_sq_norm,
    integral_congr_ae (hu.mono fun x hx => congrArg (fun z : F => ‖z‖^2) hx)]
  calc
    _ = ∫ x in s, ‖η x • ψ x‖^2 ∂μ :=
      (setIntegral_eq_integral_of_forall_compl_eq_zero (fun x hx => by simp [hη0 x hx])).symm
    _ ≤ ∫ x in s, B^2*‖ψ x‖^2 ∂μ := by
      apply setIntegral_mono_on hi.integrableOn (hm.const_mul _) hs
      intro x hx
      rw [norm_smul,mul_pow,Real.norm_eq_abs]
      exact mul_le_mul_of_nonneg_right ((sq_le_sq₀ (abs_nonneg _) hB).mpr (hηB x hx))
        (sq_nonneg _)
    _ = _ := integral_const_mul _ _

/-! ## C. Restricted representative -/

/--
Restricted a.e. equality to an actual L2 class supplies actual square integrability and a local mass bound.

Project Koios declaration ID: `ANALYSIS-L2-LEM-003`.

There is no finite-total-measure, measurable-set or global original-function premise.
The given native L2 class provides genuine integrability before monotonicity is invoked.
Complete proof: `ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex`; `AUD-SRC-054`.
-/
lemma integrableOn_sq_norm_and_integral_le_norm_sq_of_ae {X : Type*} [MeasurableSpace X]
    {μ : Measure X} (u : Lp F 2 μ) {f : X → F} {s : Set X} (hu : u =ᵐ[μ.restrict s] f) :
    IntegrableOn (fun x => ‖f x‖^2) s μ ∧ (∫ x in s, ‖f x‖^2 ∂μ) ≤ ‖u‖^2 := by
  have hi := (memLp_two_iff_integrable_sq_norm (Lp.aestronglyMeasurable u)).mp (Lp.memLp u)
  have he := hu.mono fun x hx => congrArg (fun z : F => ‖z‖^2) hx
  refine ⟨hi.integrableOn.congr he,?_⟩
  rw [ProjectKoios.MeasureTheory.L2.norm_sq_eq_integral_sq_norm]
  exact (integral_congr_ae he).symm.le.trans
    (setIntegral_le_integral hi (Eventually.of_forall fun x => sq_nonneg _))

end ProjectKoios.MeasureTheory.L2

/-!
## D. Proof schematic

```mermaid
flowchart TD
    actual["Native L2 class and genuine square integrability"]
    norm["L2-001: norm square equals representative integral"]
    support["L2-002: supported multiplier and actual outer mass"]
    restricted["L2-003: restricted a.e. equality gives actual local mass"]
    consumers["Same-state weak H2 cutoff consumers"]
    actual --> norm --> support --> consumers
    actual --> restricted --> consumers
```
-/
