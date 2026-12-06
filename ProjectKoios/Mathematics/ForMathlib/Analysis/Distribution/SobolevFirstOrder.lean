/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.SobolevLaplacian
import Mathlib.Tactic.NormNum

/-!
# First-order Sobolev characterization and localization

An L² tempered distribution is in H¹ exactly when its first weak derivatives are in L².

## i. Overview

The domain is a finite-dimensional real inner-product space with Lebesgue volume, and the target
is a complete complex inner-product space. The existing Mathlib tempered distributions and
Bessel-potential predicate are used throughout. A finite orthonormal basis suffices to test all
first derivatives; the characterization includes zero dimension.

For the reverse implication, the first L² derivatives give a weak Laplacian in H⁻¹. The already
proved identity J²u = u − (2π)⁻² Δu then places J²u in H⁻¹, hence u in H¹. This retains Mathlib's
Fourier normalization and needs neither second L² derivatives nor an elliptic-regularity premise.
The first-order product rule and bounded Schwartz multipliers give nonsmooth H¹ localization.

Promotion target: Mathlib `Analysis/Distribution/Sobolev.lean`, namespace `TemperedDistribution`.
This Mathlib-only staging module supports actual adopted-carrier smooth approximation through
`Analysis/FunctionalSpaces/BesselPotentialSpace.lean` in the same staging tree. The outside
consumer is the Physlib-shaped SpaceD Sobolev binding. It is not a new Sobolev carrier, physical
domain theorem or local-energy estimate. Source/proof boundary: `AUD-SRC-041`; full proof is in
`ANALYSIS-DENSITY-LEM-009-first-order-sobolev-approximation.tex` under the matching functional-space
proof folder. Promotion intent does not assert upstream review or acceptance.

## ii. Key results

- `memSobolev_one_iff`: global H¹ iff the function and basis first derivatives are L²-representable.
- `memSobolev_one_smulLeftCLM_schwartz`: a Schwartz multiplier preserves global H¹.

## iii. Table of contents

- A. First-order characterization and localization
- B. Proof schematic

## iv. References

- Pinned Mathlib `Analysis/Distribution/Sobolev.lean`: derivative loss, order monotonicity and
  Bessel composition; `TemperedDistribution.laplacian_eq_sum` for the finite orthonormal trace.
- `ANALYSIS-SOBOLEV-LEM-001`: J²u = u − (2π)⁻² Δu; `ANALYSIS-TEMPERED-LEM-001`: weak product rule.
- Garrigue, corrected arXiv:1804.07564v7, §2 Step 2, Lemma 2.2(i), pp. 5–6 motivates H¹ cutoff
  preparation. No potential, weak Schrödinger testing, Caccioppoli or gradient flatness is proved here.

## A. First-order characterization and localization
-/

@[expose] public section
noncomputable section

open MeasureTheory TemperedDistribution LineDeriv
open scoped SchwartzMap Laplacian

namespace ProjectKoios.TemperedDistribution
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [CompleteSpace F]

/--
Global H¹ membership is equivalent to L² representability of the distribution and its first basis derivatives.

Project Koios declaration ID: `ANALYSIS-SOBOLEV-LEM-007`.

The reverse implication uses H⁻¹ control of the weak Laplacian, not H² regularity. The supplied
orthonormal basis is finite; no positive-dimension assumption or pointwise derivative is required.
-/
lemma memSobolev_one_iff {ι : Type*} [Fintype ι] (b : OrthonormalBasis ι ℝ E)
    {u : 𝓢'(E, F)} : MemSobolev 1 2 u ↔
      MemSobolev 0 2 u ∧ ∀ i, MemSobolev 0 2 (∂_{b i} u) := by
  constructor
  · intro hu
    exact ⟨hu.mono (by norm_num), fun i => by simpa using hu.lineDerivOp (m := b i)⟩
  · rintro ⟨hu, hdu⟩
    have hΔ : MemSobolev (-1) 2 (Δ u) := by
      rw [_root_.TemperedDistribution.laplacian_eq_sum b]
      classical
      apply Finset.sum_induction
      · exact fun x y hx hy => hx.add hy
      · exact memSobolev_fun_zero E F (-1) 2
      · intro i _
        simpa using (hdu i).lineDerivOp (m := b i)
    have hres : MemSobolev (-1) 2 (besselPotential E F 2 u) := by
      rw [besselPotential_two_apply]
      exact (hu.mono (by norm_num)).sub (hΔ.smul _)
    simpa only [memSobolev_besselPotential_iff, show (2 : ℝ) + -1 = 1 by norm_num] using hres

/--
Schwartz multiplication preserves global H¹, including nonsmooth inputs.

Project Koios declaration ID: `ANALYSIS-SOBOLEV-LEM-008`.

The weak product rule supplies two L²-representable terms. Smoothness of the input, second-order
regularity and any potential form bound are absent; multiplier and first derivative bounds come
from the Schwartz API. This membership result alone does not assert operator-norm continuity.
-/
lemma memSobolev_one_smulLeftCLM_schwartz (g : 𝓢(E, ℂ)) {u : 𝓢'(E, F)}
    (hu : MemSobolev 1 2 u) :
    MemSobolev 1 2 (_root_.TemperedDistribution.smulLeftCLM F g u) := by
  let b := stdOrthonormalBasis ℝ E
  obtain ⟨hu0, hdu⟩ := (memSobolev_one_iff b).mp hu
  apply (memSobolev_one_iff b).mpr
  refine ⟨memSobolev_zero_smulLeftCLM_schwartz g hu0, ?_⟩
  intro i
  rw [lineDerivOp_smulLeftCLM_schwartz]
  exact (memSobolev_zero_smulLeftCLM_schwartz g (hdu i)).add
    (memSobolev_zero_smulLeftCLM_schwartz (∂_{b i} g) hu0)

/-!
## B. Proof schematic

```mermaid
flowchart TD
    first["L2 input and L2 first basis derivatives"]
    negative["Weak Laplacian in H minus 1<br/>finite orthonormal trace"]
    bessel["J2 = I minus Fourier-normalized Laplacian"]
    h1["ANALYSIS-SOBOLEV-LEM-007<br/>global H1 characterization"]
    product["Weak product rule<br/>bounded Schwartz multiplier and first derivatives"]
    localized["ANALYSIS-SOBOLEV-LEM-008<br/>nonsmooth H1 localization"]
    first --> negative
    negative --> h1
    bessel --> h1
    h1 --> localized
    product --> localized
```
-/

end ProjectKoios.TemperedDistribution
