/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.Distribution.SchwartzSpace.Deriv
import Mathlib.Tactic.Ring

/-!
# The Laplacian of a real Schwartz square

The ordinary Laplacian of η² is twice its squared first derivatives plus η times its second derivatives.

## i. Overview

This module extends the native Schwartz derivative API on a finite-dimensional real inner-product
space. It uses native smooth multiplication, the ordinary product rule, and the native
orthonormal-basis formula for the Schwartz Laplacian. The function η is real and Schwartz.
The pointwise identity needs no support, measure, potential or weak-solution regularity premise;
the integral lemma uses canonical Lebesgue volume and genuine termwise integrability guards.
Ordinary differentiation here applies only to the smooth multiplier, never to a rough wavefunction.

Promotion target: Mathlib `Analysis/Distribution/SchwartzSpace/Deriv.lean`, namespace `SchwartzMap`.
Only local additions are staged here; no upstream file is copied. The real outside consumer is
Garrigue's first-order weak energy identity, where this formula identifies the explicitly
expanded cutoff correction with ½Δ(η²). Promotion intent is not upstream acceptance.

## ii. Key results

- `laplacian_sq_apply`: pointwise ordinary Laplacian of a real Schwartz square, in any finite
  orthonormal basis, including the empty basis in zero dimension.
- `integrable_laplacian_sq_mul_norm_sq`: genuine integrability and the integrated expansion,
  guarded by actual integrability of every first- and second-derivative term.

## iii. Table of contents

- A. Square-Laplacian identity
- B. Proof schematic

## iv. References

- Pinned Mathlib `Analysis/Distribution/SchwartzSpace/Deriv.lean`, native derivative transposition,
  `laplacian_eq_sum` and `laplacian_apply`; `Analysis/Calculus/FDeriv/Mul.lean`, `fderiv_fun_mul`.
- Garrigue, corrected arXiv:1804.07564v7, §2 Step 2, Lemma 2.2(i), p. 6: the cutoff-square
  Laplacian in the local-energy calculation. The identity itself is source-neutral calculus,
  not a separately printed Garrigue lemma. Full derivation appears in the local-energy companion
  under `GARRIGUE2018-UCP-LEM-012`; source/API record `AUD-SRC-048`.

## A. Square-Laplacian identity
-/

@[expose] public section

open scoped SchwartzMap LineDeriv Laplacian
namespace ProjectKoios.SchwartzMap
variable {E ι : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [Fintype ι]

omit [FiniteDimensional ℝ E] in
private lemma real_product_apply (f g : 𝓢(E,ℝ)) (x : E) :
    (_root_.SchwartzMap.smulLeftCLM ℝ f g) x = f x * g x :=
  _root_.SchwartzMap.smulLeftCLM_apply_apply f.hasTemperateGrowth g x

omit [FiniteDimensional ℝ E] in
private lemma lineDeriv_real_product (f g : 𝓢(E,ℝ)) (m : E) :
    (∂_{m} (_root_.SchwartzMap.smulLeftCLM ℝ f g) : 𝓢(E,ℝ)) =
      _root_.SchwartzMap.smulLeftCLM ℝ (∂_{m} f : 𝓢(E,ℝ)) g +
      _root_.SchwartzMap.smulLeftCLM ℝ f (∂_{m} g : 𝓢(E,ℝ)) := by
  ext x
  simp only [_root_.SchwartzMap.lineDerivOp_apply_eq_fderiv]
  have he : (_root_.SchwartzMap.smulLeftCLM ℝ f g : E → ℝ) = fun x => f x * g x := by
    ext y
    exact real_product_apply f g y
  rw [he,fderiv_fun_mul f.differentiableAt g.differentiableAt]
  simp only [add_apply,smul_apply,smul_eq_mul,
    real_product_apply,_root_.SchwartzMap.lineDerivOp_apply_eq_fderiv]
  ring

/--
The ordinary Laplacian of a real Schwartz square equals its exact orthonormal-basis product expansion.

Project Koios declaration ID: `ANALYSIS-SCHWARTZ-LEM-001`.

The displayed derivative is an ordinary, everywhere-defined classical derivative of the smooth
multiplier. Native Schwartz multiplication and the native basis trace identify it with
2∑ᵢ((Dᵢη)² + ηDᵢ²η). No differentiability of a rough function is inferred from this identity.
The result requires neither compact support nor a measure and includes zero dimension. It supplies
precisely the smooth-cutoff algebra used in corrected Garrigue2018 Lemma 2.2(i), p. 6.
-/
lemma laplacian_sq_apply (b : OrthonormalBasis ι ℝ E) (η : 𝓢(E,ℝ)) (x : E) :
    (Δ (fun y : E => (η y)^2)) x =
      2 * ∑ i, ((∂_{b i} η : 𝓢(E,ℝ)) x ^ 2 +
        η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x) := by
  have he : (fun y : E => (η y)^2) = (_root_.SchwartzMap.smulLeftCLM ℝ η η : E → ℝ) := by
    funext y
    rw [real_product_apply]
    ring
  rw [he,← _root_.SchwartzMap.laplacian_apply,
    _root_.SchwartzMap.laplacian_eq_sum b,sum_apply,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [lineDeriv_real_product,LineDeriv.lineDerivOp_add,
    lineDeriv_real_product,lineDeriv_real_product]
  simp only [add_apply,real_product_apply]
  ring

section Integral
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
  [MeasurableSpace E] [BorelSpace E]
open MeasureTheory

/--
Actual integrable derivative terms give an integrable cutoff-square Laplacian correction and its exact integral.

Project Koios declaration ID: `ANALYSIS-SCHWARTZ-LEM-002`.

For an arbitrary function ψ, the two supplied families of genuine integrability guards suffice
for ½Δ(η²)‖ψ‖². The pointwise square-Laplacian identity and a finite sum prove both integrability
and the integral formula. No measurability or integrability of the uncut function outside the
weighted terms is inferred, and no totalized integral is used as evidence of finiteness.
-/
lemma integrable_laplacian_sq_mul_norm_sq (b : OrthonormalBasis ι ℝ E) (η : 𝓢(E,ℝ))
    (ψ : E → F)
    (hD : ∀ i, Integrable (fun x => ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) volume)
    (hL : ∀ i, Integrable (fun x => η x *
      (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2) volume) :
    Integrable (fun x => (1/2 : ℝ) * (Δ (fun y : E => (η y)^2)) x * ‖ψ x‖ ^ 2) volume ∧
    (∫ x, (1/2 : ℝ) * (Δ (fun y : E => (η y)^2)) x * ‖ψ x‖ ^ 2) =
      (∑ i, ∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) +
      ∑ i, ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2 := by
  have hpoint (x : E) : (1/2 : ℝ) * (Δ (fun y : E => (η y)^2)) x * ‖ψ x‖ ^ 2 =
      ∑ i, (‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2 +
        η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2) := by
    rw [laplacian_sq_apply b η x]
    calc
      _ = ∑ i, (((∂_{b i} η : 𝓢(E,ℝ)) x)^2 +
          η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x) * ‖ψ x‖ ^ 2 := by
        rw [← Finset.sum_mul]
        ring
      _ = _ := Finset.sum_congr rfl fun i _ => by
        rw [norm_smul,mul_pow,Real.norm_eq_abs,sq_abs]
        ring
  constructor
  · simp_rw [hpoint]
    exact integrable_finsetSum _ fun i _ => (hD i).add (hL i)
  · simp_rw [hpoint]
    calc
      _ = ∑ i, ∫ x, (‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2 +
          η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2) :=
        integral_finsetSum _ (fun i _ => (hD i).add (hL i))
      _ = ∑ i, ((∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) +
          ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2) :=
        Finset.sum_congr rfl fun i _ => integral_add (hD i) (hL i)
      _ = _ := Finset.sum_add_distrib
end Integral
end ProjectKoios.SchwartzMap

/-!
## B. Proof schematic

```mermaid
flowchart TD
    product["Native smooth product rule<br/>for real Schwartz multipliers"]
    trace["Native Schwartz Laplacian<br/>orthonormal-basis trace and ordinary realization"]
    square["ANALYSIS-SCHWARTZ-LEM-001<br/>ordinary Laplacian of eta squared<br/>exact first and second derivative expansion"]
    integral["ANALYSIS-SCHWARTZ-LEM-002<br/>actual integrability of every derivative term<br/>finite-sum integral identity"]
    product --> square
    trace --> square
    square --> integral
```
-/
