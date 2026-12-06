/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.Distribution.TemperedDistribution
import Mathlib.Tactic.Abel

/-!
# Localization of tempered distributions

Schwartz multipliers satisfy directional and Laplacian product rules even for nonsmooth inputs.

## i. Overview

The multiplier is an actual Mathlib Schwartz function and the input is an arbitrary adopted
`TemperedDistribution`. Differentiation acts by transposition on Schwartz tests; no classical
representative, Sobolev regularity or integrability of the input is assumed. In particular these
identities do not interpret a totalized derivative of an arbitrary function as a weak derivative.

The first two identities use a real inner-product space and a complex normed codomain. The
Laplacian identity additionally uses finite dimension and an arbitrary finite orthonormal basis.
It has a bilinear cross term, with no complex conjugation. A smooth compactly supported cutoff
can be supplied through Mathlib's existing compact-support-to-Schwartz construction.

Promotion target: Mathlib `Analysis/Distribution/TemperedDistribution.lean`, in namespace
`TemperedDistribution`. The local staging location mirrors Physlib's `Mathematics/ForMathlib`
space; it imports Mathlib only and has a continuum consumer outside that staging space.
The namespace becomes the upstream semantic namespace by removing only `ProjectKoios`.
This is an intentional promotion candidate, not an upstream port or accepted contribution.

This module supplies nonsmooth distributional calculus, not a local Sobolev space, an energy
estimate or unique continuation. It does not repeat Alpha's classical-to-weak derivative result
for smooth functions. The proof companion for `ANALYSIS-TEMPERED-LEM-003` explains the test-duality
argument and the second-derivative trace in full.

## ii. Key results

- `lineDerivOp_smulLeftCLM_schwartz`: directional product rule on arbitrary distributions.
- `second_lineDerivOp_smulLeftCLM_schwartz`: second directional product rule.
- `laplacian_smulLeftCLM_schwartz`: the orthonormal-basis Laplacian product rule.

## iii. Table of contents

- A. Directional product rules
- B. Laplacian product rule
- C. Proof schematic

## iv. References

- Pinned Mathlib `Analysis/Distribution/TemperedDistribution.lean`, multiplication and directional
  differentiation by test-function transposition; `SchwartzSpace/Deriv.lean`, Schwartz derivatives
  and the orthonormal-basis Laplacian trace.
- Pinned PhyslibAlpha `Mathematics/Distribution/OfFun.lean`, `Distribution.lineDerivCLM_ofFun`,
  inspected for overlap only: its input function is smooth, whereas the input here is an arbitrary
  tempered distribution. No Alpha source is copied or new distribution carrier introduced.
- `AUD-SRC-037`: internal derivation from the pinned adopted APIs; not a paper formalization.

## A. Directional product rules
-/

@[expose] public section

open TemperedDistribution
open scoped SchwartzMap Laplacian LineDeriv

namespace ProjectKoios.TemperedDistribution

variable {E F : Type*}
  [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/--
A Schwartz multiplier obeys the directional Leibniz rule on any tempered distribution.

Project Koios declaration ID: `ANALYSIS-TEMPERED-LEM-001`.

The multiplier derivative is the bundled Schwartz derivative; the input derivative is the
transposed distributional derivative. No smoothness of the input distribution is required.
-/
lemma lineDerivOp_smulLeftCLM_schwartz (g : 𝓢(E, ℂ)) (u : 𝓢'(E, F)) (m : E) :
    ∂_{m} (_root_.TemperedDistribution.smulLeftCLM F g u) =
      _root_.TemperedDistribution.smulLeftCLM F g (∂_{m} u) +
      _root_.TemperedDistribution.smulLeftCLM F (∂_{m} g : 𝓢(E, ℂ)) u := by
  have htest (v : 𝓢(E, ℂ)) :
      ∂_{m} (SchwartzMap.smulLeftCLM ℂ g v) =
        SchwartzMap.smulLeftCLM ℂ g (∂_{m} v) +
        SchwartzMap.smulLeftCLM ℂ (∂_{m} g : 𝓢(E, ℂ)) v := by
    ext x
    have heq : (SchwartzMap.smulLeftCLM ℂ g v : E → ℂ) = fun y => g y * v y := by
      ext y
      simp [g.hasTemperateGrowth]
    simp only [SchwartzMap.lineDerivOp_apply_eq_fderiv,
      add_apply, SchwartzMap.smulLeftCLM_apply_apply g.hasTemperateGrowth,
      SchwartzMap.smulLeftCLM_apply_apply (∂_{m} g).hasTemperateGrowth]
    rw [heq, fderiv_fun_mul g.differentiableAt v.differentiableAt]
    simp
    ring
  ext v
  simp only [_root_.TemperedDistribution.lineDerivOp_apply_apply,
    _root_.TemperedDistribution.smulLeftCLM_apply_apply, add_apply]
  rw [htest]
  simp only [map_neg, map_add]
  abel

/--
Twice differentiating a localized distribution produces the exact factor-two cross term.

Project Koios declaration ID: `ANALYSIS-TEMPERED-LEM-002`.

The same direction is used twice. All derivatives of the multiplier stay in Schwartz space,
so every multiplication on the right is the genuine adopted distributional action.
-/
lemma second_lineDerivOp_smulLeftCLM_schwartz
    (g : 𝓢(E, ℂ)) (u : 𝓢'(E, F)) (m : E) :
    ∂_{m} (∂_{m} (_root_.TemperedDistribution.smulLeftCLM F g u)) =
      _root_.TemperedDistribution.smulLeftCLM F g (∂_{m} (∂_{m} u)) +
      (2 : ℂ) • _root_.TemperedDistribution.smulLeftCLM F
        (∂_{m} g : 𝓢(E, ℂ)) (∂_{m} u) +
      _root_.TemperedDistribution.smulLeftCLM F
        (∂_{m} (∂_{m} g) : 𝓢(E, ℂ)) u := by
  simp only [lineDerivOp_smulLeftCLM_schwartz, LineDeriv.lineDerivOp_add]
  rw [two_smul ℂ]
  abel

/-!
## B. Laplacian product rule
-/

variable [FiniteDimensional ℝ E]

/--
The Laplacian of a Schwartz-localized distribution has the full weak product expansion.

Project Koios declaration ID: `ANALYSIS-TEMPERED-LEM-003`.

## Conventions

The cross term is twice the sum of products of matching directional derivatives in the supplied
finite orthonormal basis. It is bilinear, not a sesquilinear inner product. The zero-dimensional
empty basis is allowed. Both multiplier derivatives are bundled Schwartz functions.

## Scope

The identity holds for arbitrary tempered distributions. It gives no bound on cutoff derivatives
or local energy and does not identify a physical Hamiltonian domain. See
`proofs/Mathematics/ForMathlib/Analysis/Distribution/ANALYSIS-TEMPERED-LEM-003-laplacian-localization.tex` for the proof.
-/
lemma laplacian_smulLeftCLM_schwartz {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) (g : 𝓢(E, ℂ)) (u : 𝓢'(E, F)) :
    Δ (_root_.TemperedDistribution.smulLeftCLM F g u) =
      _root_.TemperedDistribution.smulLeftCLM F g (Δ u) +
      (2 : ℂ) • (∑ i, _root_.TemperedDistribution.smulLeftCLM F
        (∂_{b i} g : 𝓢(E, ℂ)) (∂_{b i} u)) +
      _root_.TemperedDistribution.smulLeftCLM F (Δ g : 𝓢(E, ℂ)) u := by
  rw [_root_.TemperedDistribution.laplacian_eq_sum b,
    _root_.TemperedDistribution.laplacian_eq_sum b,
    SchwartzMap.laplacian_eq_sum b]
  simp only [second_lineDerivOp_smulLeftCLM_schwartz, Finset.sum_add_distrib,
    map_sum, ← Finset.smul_sum]
  congr 1
  have heq : ((∑ i, ∂_{b i} (∂_{b i} g) : 𝓢(E, ℂ)) : E → ℂ) =
      fun x => ∑ i, (∂_{b i} (∂_{b i} g) : 𝓢(E, ℂ)) x := by
    ext x
    simp
  rw [heq, _root_.TemperedDistribution.smulLeftCLM_sum
    (fun i _ => (∂_{b i} (∂_{b i} g)).hasTemperateGrowth)]
  simp

/-!
## C. Proof schematic

```mermaid
flowchart TD
    tests["Schwartz product differentiation<br/>and transposed weak derivatives"]
    first["ANALYSIS-TEMPERED-LEM-001<br/>directional Leibniz rule"]
    second["ANALYSIS-TEMPERED-LEM-002<br/>second derivative and factor two"]
    trace["Finite orthonormal-basis trace<br/>and linear multiplication"]
    lap["ANALYSIS-TEMPERED-LEM-003<br/>weak Laplacian product rule"]
    tests --> first
    first --> second
    second --> lap
    trace --> lap
```
-/

end ProjectKoios.TemperedDistribution
