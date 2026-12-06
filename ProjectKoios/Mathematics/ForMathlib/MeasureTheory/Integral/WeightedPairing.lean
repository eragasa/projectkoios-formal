/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Ring

/-!
# Complex potential pairings from weighted squared masses

Actual weighted integrability controls a complex pairing and its limit without an a.e. convergence assumption.

## i. Overview

On an arbitrary measure space, complex measurable functions V, u and v with genuinely integrable
|V||u|² and |V||v|² have an actually integrable pairing V u conjugate(v). Splitting |V| into two
square roots gives real L² functions sqrt(|V|)|u| and sqrt(|V|)|v|. Native Hölder bounds their
product and hence the norm of the complex integral by the product of the square roots of the two
weighted masses. This proves integrability before using Bochner integral subtraction or bounds;
no totalized-integral comparison is treated as integrability evidence.

For a fixed first argument u, integrable weighted squared differences v_n-v tending to zero imply
pairing convergence. Actual integrability of every sequence pairing is derived from the target
pairing plus the difference pairing. The exact identity uses conjugation in the second slot:
V u conjugate(v_n-v) = V u conjugate(v_n) - V u conjugate(v). There is no assumption of a.e.
sequence convergence, positivity or reality of V, finite measure, spatial dimension, Sobolev
regularity, PDE, or coefficient smallness. These are classical weighted Hölder consequences,
not a novelty claim or an algorithm with a rate.

Promotion target: Mathlib `MeasureTheory/Integral/WeightedPairing.lean` (proposed new file),
namespace `MeasureTheory`. Imports are Mathlib only. Garrigue's actual H¹ original-function
realizations give a real outside consumer; no Bessel carrier is defined or identified here.
Local source/proof record: `AUD-SRC-043`; complete companion
`ANALYSIS-PAIRING-LEM-002-complex-potential-pairing.tex`. Promotion intent is not port readiness,
upstream acceptance or permission for external actions. Weak equation testing, local energy,
Caccioppoli, continuation and nonvanishing are not proved by these measure lemmas.

## ii. Key results

- `integrable_mul_conj_and_norm_integral_le`: actual complex integrability and weighted Cauchy–Schwarz.
- `tendsto_integral_mul_conj_of_weighted_mass_sub`: fixed-first-slot convergence from difference mass.

## iii. Table of contents

- A. Actual integrability and weighted Cauchy–Schwarz
- B. Fixed-first-slot convergence
- C. Proof schematic

## iv. References

- Pinned Mathlib `MeasureTheory/Function/L2Space.lean`, `memLp_two_iff_integrable_sq`;
  `MeasureTheory/Function/L1Space/Integrable.lean`, `MemLp.integrable_mul`;
  `MeasureTheory/Integral/Bochner/Basic.lean`, `integral_mul_le_Lp_mul_Lq_of_nonneg`,
  `norm_integral_le_integral_norm` and guarded `integral_sub`.
- Pinned Mathlib `Analysis/SpecialFunctions/Pow/Real.lean`, `Real.sqrt_eq_rpow`;
  `Basic/Real/ConjExponents.lean`, `Real.HolderConjugate.two_two`.
- Garrigue, corrected arXiv:1804.07564v7, §2 Step 2, Lemma 2.2(i), pp. 5–6, motivates the
  separate source-facing application. The explicit pairing lemmas are supporting analysis,
  not separately printed source theorems or an attribution of the full weak-testing proof.

## A. Actual integrability and weighted Cauchy–Schwarz
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter
open scoped Topology ComplexConjugate
namespace ProjectKoios.MeasureTheory
variable {X : Type*} [MeasurableSpace X] {μ : Measure X}

/--
Two actual potential-weighted squared masses give complex pairing integrability and weighted Cauchy–Schwarz.

Project Koios declaration ID: `ANALYSIS-PAIRING-LEM-001`.

The pairing is linear in u and conjugate-linear in v; V may be complex. All three functions are
a.e. strongly measurable on an arbitrary measure space. Actual integrability of |V||u|² and
|V||v|² is required, not a bound on potentially totalized integrals. Real square-root factors
are proved L², and their integrable product dominates the complex pairing. No PDE or Sobolev
premise is used. Zero coefficient, null measure and atomic measures are allowed.
-/
lemma integrable_mul_conj_and_norm_integral_le
    {V u v : X → ℂ} (hV : AEStronglyMeasurable V μ)
    (hu : AEStronglyMeasurable u μ) (hv : AEStronglyMeasurable v μ)
    (hVu : Integrable (fun x => ‖V x‖ * ‖u x‖ ^ 2) μ)
    (hVv : Integrable (fun x => ‖V x‖ * ‖v x‖ ^ 2) μ) :
    Integrable (fun x => V x * u x * conj (v x)) μ ∧
      ‖∫ x, V x * u x * conj (v x) ∂μ‖ ≤
        Real.sqrt (∫ x, ‖V x‖ * ‖u x‖ ^ 2 ∂μ) *
          Real.sqrt (∫ x, ‖V x‖ * ‖v x‖ ^ 2 ∂μ) := by
  let f : X → ℝ := fun x => Real.sqrt ‖V x‖ * ‖u x‖
  let g : X → ℝ := fun x => Real.sqrt ‖V x‖ * ‖v x‖
  have hf : AEStronglyMeasurable f μ :=
    (Real.continuous_sqrt.comp_aestronglyMeasurable hV.norm).mul hu.norm
  have hg : AEStronglyMeasurable g μ :=
    (Real.continuous_sqrt.comp_aestronglyMeasurable hV.norm).mul hv.norm
  have hfsq x : f x ^ 2 = ‖V x‖ * ‖u x‖ ^ 2 := by
    dsimp [f]; rw [mul_pow, Real.sq_sqrt (norm_nonneg _)]
  have hgsq x : g x ^ 2 = ‖V x‖ * ‖v x‖ ^ 2 := by
    dsimp [g]; rw [mul_pow, Real.sq_sqrt (norm_nonneg _)]
  have hf2 : MemLp f 2 μ := (memLp_two_iff_integrable_sq hf).mpr (by simpa only [hfsq] using hVu)
  have hg2 : MemLp g 2 μ := (memLp_two_iff_integrable_sq hg).mpr (by simpa only [hgsq] using hVv)
  have hnorm x : ‖V x * u x * conj (v x)‖ = f x * g x := by
    simp only [norm_mul, Complex.norm_conj]
    dsimp [f,g]
    calc
      _ = (Real.sqrt ‖V x‖)^2 * ‖u x‖ * ‖v x‖ := by rw [Real.sq_sqrt (norm_nonneg _)]
      _ = _ := by ring
  have hint : Integrable (fun x => V x * u x * conj (v x)) μ := by
    apply (hf2.integrable_mul hg2).mono' ((hV.mul hu).mul hv.star)
    exact Eventually.of_forall fun x => (hnorm x).le
  refine ⟨hint, ?_⟩
  calc
    ‖∫ x, V x * u x * conj (v x) ∂μ‖ ≤ ∫ x, ‖V x * u x * conj (v x)‖ ∂μ :=
      norm_integral_le_integral_norm _
    _ = ∫ x, f x * g x ∂μ := integral_congr_ae (Eventually.of_forall hnorm)
    _ ≤ _ := by
      have h := integral_mul_le_Lp_mul_Lq_of_nonneg Real.HolderConjugate.two_two
        (Eventually.of_forall fun x => mul_nonneg (Real.sqrt_nonneg _) (norm_nonneg (u x)))
        (Eventually.of_forall fun x => mul_nonneg (Real.sqrt_nonneg _) (norm_nonneg (v x)))
        (f := f) (g := g) (by simpa using hf2) (by simpa using hg2)
      simpa only [Real.rpow_two, hfsq, hgsq, ← Real.sqrt_eq_rpow] using h

/-!
## B. Fixed-first-slot convergence
-/

/--
Vanishing weighted squared differences imply convergence of the complex pairing against a fixed first argument.

Project Koios declaration ID: `ANALYSIS-PAIRING-LEM-002`.

Actual weighted integrability of the fixed input, target and differences is explicit. Pairing
integrability for every sequence term is derived, not assumed. Conjugation is in the second
slot, and integral subtraction is used only after both integrability guards. No a.e. convergence
of the sequence, global unweighted L² assumption, finite measure or spatial structure is needed.
This is a measure-level implication; an H¹ application must separately identify actual function
representatives and establish the weighted-difference hypothesis.
-/
lemma tendsto_integral_mul_conj_of_weighted_mass_sub
    {V u v : X → ℂ} {vseq : ℕ → X → ℂ}
    (hV : AEStronglyMeasurable V μ) (hu : AEStronglyMeasurable u μ)
    (hv : AEStronglyMeasurable v μ) (hseq : ∀ n, AEStronglyMeasurable (vseq n) μ)
    (hVu : Integrable (fun x => ‖V x‖ * ‖u x‖ ^ 2) μ)
    (hVv : Integrable (fun x => ‖V x‖ * ‖v x‖ ^ 2) μ)
    (hdiff : ∀ n, Integrable (fun x => ‖V x‖ * ‖vseq n x - v x‖ ^ 2) μ)
    (hlim : Tendsto (fun n => ∫ x, ‖V x‖ * ‖vseq n x - v x‖ ^ 2 ∂μ) atTop (𝓝 0)) :
    (∀ n, Integrable (fun x => V x * u x * conj (vseq n x)) μ) ∧
      Tendsto (fun n => ∫ x, V x * u x * conj (vseq n x) ∂μ) atTop
        (𝓝 (∫ x, V x * u x * conj (v x) ∂μ)) := by
  have ht := integrable_mul_conj_and_norm_integral_le hV hu hv hVu hVv
  have hd n := integrable_mul_conj_and_norm_integral_le hV hu ((hseq n).sub hv) hVu (hdiff n)
  have hi n : Integrable (fun x => V x * u x * conj (vseq n x)) μ := by
    refine ((hd n).1.add ht.1).congr (Eventually.of_forall fun x => ?_)
    simp only [Pi.add_apply, Pi.sub_apply, map_sub]
    ring
  refine ⟨hi, tendsto_iff_norm_sub_tendsto_zero.mpr ?_⟩
  have hb n : ‖(∫ x, V x * u x * conj (vseq n x) ∂μ) -
      (∫ x, V x * u x * conj (v x) ∂μ)‖ ≤
      Real.sqrt (∫ x, ‖V x‖ * ‖u x‖ ^ 2 ∂μ) *
        Real.sqrt (∫ x, ‖V x‖ * ‖vseq n x - v x‖ ^ 2 ∂μ) := by
    calc
      _ = ‖∫ x, V x * u x * conj (vseq n x - v x) ∂μ‖ := by
        rw [← integral_sub (hi n) ht.1]
        congr 1
        apply integral_congr_ae
        exact Eventually.of_forall fun x => by simp only [map_sub, mul_sub]
      _ ≤ _ := (hd n).2
  have hzero : Tendsto (fun n => Real.sqrt (∫ x, ‖V x‖ * ‖u x‖ ^ 2 ∂μ) *
      Real.sqrt (∫ x, ‖V x‖ * ‖vseq n x - v x‖ ^ 2 ∂μ)) atTop (𝓝 0) := by
    simpa using ((Real.continuous_sqrt.tendsto 0).comp hlim).const_mul
      (Real.sqrt (∫ x, ‖V x‖ * ‖u x‖ ^ 2 ∂μ))
  exact squeeze_zero (fun n => norm_nonneg _) hb hzero

end ProjectKoios.MeasureTheory

/-!
## C. Proof schematic

```mermaid
flowchart TD
    inputs["Complex a.e. measurable V, u, v<br/>actual integrable weighted squared masses"]
    factors["sqrt norm V times norm u or v<br/>actual real L2 functions"]
    holder["Native Holder 2,2 and integrable product<br/>norm domination of complex integrand"]
    pairing["ANALYSIS-PAIRING-LEM-001<br/>actual pairing integrability and square-root bound"]
    differences["Measurable sequence<br/>actual integrable difference masses tend to zero"]
    algebra["Target plus difference gives sequence integrability<br/>exact conjugation and guarded integral subtraction"]
    convergence["ANALYSIS-PAIRING-LEM-002<br/>fixed-first-slot complex pairing convergence"]
    inputs --> factors
    factors --> holder
    holder --> pairing
    pairing --> algebra
    differences --> algebra
    algebra --> convergence
    pairing --> convergence
```
-/
