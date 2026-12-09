/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
public import Mathlib.Analysis.Distribution.SchwartzSpace.Deriv
import Mathlib.Analysis.Calculus.ContDiff.Bounds
import Mathlib.Tactic.FunProp
import Mathlib.Topology.MetricSpace.ProperSpace.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Quantitative scaled smooth cutoffs

Smooth cutoffs have controlled first and second derivatives and support strictly inside the outer ball.

## i. Overview

A fixed Mathlib bump with inner radius 1 and outer radius 3/2 is translated and scaled by r⁻¹.
The existing compact-support derivative bound and exact derivative-scaling identity yield one
positive constant C controlling every derivative order j ≤ 2 by C r^(-j). The result supplies an
actual real Schwartz function, compact topological support, range [0,1], and equality to one on
the inner closed ball. The domain is a finite-dimensional real inner-product space, including
zero dimension. No measure, wavefunction or PDE is needed.

Choosing outer radius 3/2, not 2, ensures topological support is contained in the open outer ball
B(a,2r); a standard bump with outer radius exactly 2 instead has closed-ball topological support.
All constants are independent of r. The statement gives iterated Frechet derivative bounds;
conversion to a finite-dimensional Laplacian trace is a separate calculus step.

Promotion target: Mathlib `Analysis/Distribution/SchwartzSpace/CompactSupport.lean`, namespace
`SchwartzMap`. Imports are Mathlib-only; the actual source-facing consumer is Garrigue's cutoff
preparation. Source/proof record: `AUD-SRC-041`; complete proof companion in the source-facing
cutoff-preparation dossier. This is not the local-energy estimate or Lemma 2.2(i)'s conclusion.

## ii. Key results

- `exists_scaled_schwartz_cutoff`: fixed positive derivative constant for every radius and center.
- `exists_schwartz_cutoff_one_near_compact_in_ball`: auxiliary compact cutoff equal to one near a supplied compact subset.

## iii. Table of contents

- A. Fixed bump and scaling
- B. Auxiliary cutoff near a compact subset of a ball
- C. Proof schematic

## iv. References

- Pinned Mathlib `Analysis/Calculus/BumpFunction/{Basic,InnerProduct}.lean`, native bump support,
  smoothness and range; `ContDiff/Basic.lean`, `HasCompactSupport.exists_bound_iteratedFDeriv`;
  `ContDiff/Operations.lean`, exact dilation derivatives; `FTaylorSeries.lean`, translation.
- Garrigue, corrected arXiv:1804.07564v7, §2 Step 2, Lemma 2.2 proof opening, p. 6: the demanded
  scale-dependent cutoff bounds. This source-neutral lemma constructs the cutoff, not weak testing.

- Pinned Mathlib `Topology/MetricSpace/ProperSpace/Lemmas.lean`,
  `exists_pos_lt_subset_ball`, and `ContDiffBump.eventuallyEq_one_of_mem_ball` supply the auxiliary
  near-one compact cutoff. Its admissible-testing use and complete proof are in `AUD-SRC-045`.

## A. Fixed bump and scaling
-/

@[expose] public section
noncomputable section
open Metric Set
open scoped SchwartzMap ContDiff
namespace ProjectKoios.SchwartzMap
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E]

/--
A fixed smooth bump yields cutoffs with radius-uniform bounds on derivatives through order two.

Project Koios declaration ID: `ANALYSIS-CUTOFF-LEM-001`.

The cutoff is one on the inner closed ball, has values in [0,1], and has topological support
strictly inside B(a,2r), including at r = 1/2 in the unit-ball application. A single positive
constant works for every r > 0. The proof rescales the fixed radii 1 and 3/2, rather than merely
invoking qualitative cutoff existence. No differential equation or input regularity is assumed.
-/
lemma exists_scaled_schwartz_cutoff (a : E) :
    ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r →
      ∃ η : 𝓢(E,ℝ), HasCompactSupport (η : E → ℝ) ∧
        (∀ x, 0 ≤ η x ∧ η x ≤ 1) ∧
        (∀ x ∈ closedBall a r, η x = 1) ∧
        tsupport (η : E → ℝ) ⊆ ball a (2*r) ∧
        ∀ j : ℕ, j ≤ 2 → ∀ x,
          ‖iteratedFDeriv ℝ j (η : E → ℝ) x‖ ≤ C * (r⁻¹)^j := by
  let b : ContDiffBump (0 : E) := ⟨1, 3/2, by norm_num, by norm_num⟩
  obtain ⟨A, hA, hbound⟩ := b.hasCompactSupport.exists_bound_iteratedFDeriv b.contDiff 2
  refine ⟨A+1, by positivity, ?_⟩
  intro r hr
  let g : E → ℝ := fun x => b (r⁻¹ • (x-a))
  have hgc : HasCompactSupport g := by
    simpa [g, Function.comp_def, sub_eq_add_neg] using
      (b.hasCompactSupport.comp_smul (inv_ne_zero hr.ne')).comp_isClosedEmbedding
        (Homeomorph.addRight (-a)).isClosedEmbedding
  have hgs : ContDiff ℝ ∞ g :=
    b.contDiff.comp ((contDiff_id.sub contDiff_const).const_smul r⁻¹)
  refine ⟨hgc.toSchwartzMap hgs, hgc, ?_, ?_, ?_, ?_⟩
  · intro x
    exact ⟨b.nonneg, b.le_one⟩
  · intro x hx
    apply b.one_of_mem_closedBall
    rw [mem_closedBall_zero_iff, norm_smul, Real.norm_eq_abs,
      abs_inv, abs_of_pos hr]
    change r⁻¹ * ‖x-a‖ ≤ 1
    rw [inv_mul_le_iff₀ hr]
    simpa only [mul_one] using mem_closedBall_iff_norm.mp hx
  · intro x hx
    have hx' : x ∈ (fun y : E => r⁻¹ • (y-a)) ⁻¹' tsupport (b : E → ℝ) :=
      tsupport_comp_subset_preimage (b : E → ℝ) (by fun_prop) hx
    rw [Set.mem_preimage, b.tsupport_eq, mem_closedBall_zero_iff,
      norm_smul, Real.norm_eq_abs, abs_inv, abs_of_pos hr] at hx'
    have hxnorm : ‖x-a‖ ≤ (3/2)*r := by
      have := (inv_mul_le_iff₀ hr).mp hx'
      simpa only [b, mul_comm] using this
    rw [mem_ball_iff_norm]
    exact hxnorm.trans_lt (by linarith)
  · intro j hj x
    change ‖iteratedFDeriv ℝ j (fun x => b (r⁻¹ • (x-a))) x‖ ≤ _
    rw [iteratedFDeriv_comp_sub (f := fun y : E => b (r⁻¹ • y)) j a x,
      iteratedFDeriv_comp_const_smul _
      (b.contDiff.of_le (by exact_mod_cast le_top)), norm_smul, norm_pow,
      Real.norm_eq_abs, abs_inv, abs_of_pos hr]
    calc
      r⁻¹ ^ j * ‖iteratedFDeriv ℝ j (b : E → ℝ) (r⁻¹ • (x-a))‖
          ≤ r⁻¹ ^ j * A := mul_le_mul_of_nonneg_left (hbound j hj _) (by positivity)
      _ ≤ (A+1) * r⁻¹ ^ j := by nlinarith [pow_nonneg (inv_nonneg.mpr hr.le) j]
end ProjectKoios.SchwartzMap

/-!
## B. Auxiliary cutoff near a compact subset of a ball

This qualitative auxiliary cutoff does not replace the radius-uniform quantitative construction.
It agrees with one near a supplied compact test support and remains compactly supported strictly
inside the original ball. It is used to globalize a weak-local solution for admissible testing;
no uniform derivative estimate for this auxiliary cutoff is claimed. `AUD-SRC-045`.
-/

open Filter
open scoped Topology
namespace ProjectKoios.SchwartzMap
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/--
A compact subset of an open ball has a real Schwartz cutoff equal to one near it and supported strictly inside the ball.

Project Koios declaration ID: `ANALYSIS-CUTOFF-LEM-002`.

A positive smaller radius contains the compact set; a native bump with an intermediate outer
radius gives compact support strictly inside the original ball and values in [0,1]. The
near-one assertion is a neighborhood equality at each point of the compact set, not only a
pointwise equality. Zero dimension and the empty compact set are allowed. This qualitative
auxiliary cutoff carries no radius-uniform derivative claim and assumes no measure or PDE.
-/
lemma exists_schwartz_cutoff_one_near_compact_in_ball
    (a : E) {R : ℝ} (hR : 0 < R) {K : Set E} (hK : IsCompact K) (hKR : K ⊆ ball a R) :
    ∃ χ : 𝓢(E,ℝ), HasCompactSupport (χ : E → ℝ) ∧
      tsupport (χ : E → ℝ) ⊆ ball a R ∧
      (∀ x, 0 ≤ χ x ∧ χ x ≤ 1) ∧ ∀ x ∈ K, (χ : E → ℝ) =ᶠ[𝓝 x] 1 := by
  obtain ⟨ρ,⟨hρ,hρR⟩,hKρ⟩ := exists_pos_lt_subset_ball hR hK.isClosed hKR
  let b : ContDiffBump a := ⟨ρ,(ρ+R)/2,hρ,by linarith⟩
  refine ⟨b.hasCompactSupport.toSchwartzMap b.contDiff,b.hasCompactSupport,?_,?_,?_⟩
  · change tsupport (b : E → ℝ) ⊆ ball a R
    rw [b.tsupport_eq]
    exact closedBall_subset_ball (by dsimp [b]; linarith)
  · intro x
    exact ⟨b.nonneg,b.le_one⟩
  · intro x hx
    exact b.eventuallyEq_one_of_mem_ball (hKρ hx)
end ProjectKoios.SchwartzMap

/-!
## C. Proof schematic

```mermaid
flowchart TD
    fixed["Native smooth bump<br/>radii 1 and 3/2; values in 0 to 1"]
    bound["Compact support bounds derivatives<br/>through order 2 by one constant"]
    rescale["Translate by center; dilate by inverse radius<br/>jth derivative gains r to minus j"]
    result["ANALYSIS-CUTOFF-LEM-001<br/>inner value 1; strict outer support<br/>uniform first and second derivative bounds"]
    fixed --> bound
    fixed --> rescale
    bound --> result
    rescale --> result
    compact["Compact K inside an open ball<br/>native bump with two intermediate radii"]
    auxiliary["ANALYSIS-CUTOFF-LEM-002<br/>bump equals one near K<br/>compact support strictly in original ball"]
    compact --> auxiliary
```
-/
