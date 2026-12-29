/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Mathematics.Topology.MetricSpace.Lipschitz.LowerBound
public import Mathlib.Order.Bounds.Basic

/-!
# Proof-carrying regional lower bounds from center enclosures

An absolute center-evaluation error and a Lipschitz variation allowance are both
subtracted before comparing a proposed regional lower bound.

## i. Overview

This Koios evidence boundary builds on `LipschitzOnWith.lower_bound_of_center` and
Mathlib closed balls and lower bounds. The modeled center value has a certified
absolute error; only feasible points within the region must lie in the stated ball
and the Lipschitz domain. The center itself need not be feasible. A proposed output
lower bound must be no greater than the exact real formula, allowing outward rounding
downward. `Numerics.Pareto.Certification` consumes the result for pruning. There is no
native evaluator, check of a floating enclosure or automatically derived Lipschitz constant.

## ii. Key results

- `LipschitzRegionBound.sound`: the proposed outward lower value bounds the loss
  throughout the feasible portion of a region.

## iii. Table of contents

- A. Evidence and regional soundness
- B. Proof schematic

## iv. References

`LipschitzOnWith.lower_bound_of_center`, `Metric.mem_closedBall`, and Mathlib
`lowerBounds` for membership in the set of lower bounds of objective values.

## B. Proof schematic

```mermaid
flowchart TD
    E[Absolute error enclosure at the center] --> C[Center estimate minus its error]
    H[Feasible region inside the ball and Lipschitz domain] --> V[Variation bounded by constant times radius]
    C --> L[Exact real lower formula]
    V --> L
    O[Proposed lower value rounded downward] --> S[Valid lower bound on the feasible region]
    L --> S
```
-/

@[expose] public section

namespace ProjectKoios.Numerics.Search

/-! ### A. Evidence and regional soundness -/

/-- Evidence for a regional lower bound from a single enclosed center evaluation.
`estimate` is not presumed to equal the loss. `lower` is the value to be used by
the consumer, and may be weaker than the exact formula.

Project Koios declaration ID: `NUMERICS-REGION-LIP-DEF-001`.

The Lipschitz and radius hypotheses refer to the same metric. The center is in the
Lipschitz domain, which can be larger than the feasible set. All scalar comparisons
are exact real statements, not claims about a rounding implementation. -/
structure LipschitzRegionBound {X : Type*} [PseudoMetricSpace X] (loss : X → ℝ)
    (feasible region : Set X) (lower : ℝ) where
  domain : Set X
  center : X
  radius : ℝ
  lipschitzConstant : NNReal
  estimate : ℝ
  error : ℝ
  lipschitz : LipschitzOnWith lipschitzConstant loss domain
  center_mem : center ∈ domain
  covers : feasible ∩ region ⊆ domain ∩ Metric.closedBall center radius
  evaluation_error : |estimate - loss center| ≤ error
  outward : lower ≤ estimate - error - (lipschitzConstant : ℝ) * radius

/-- An outward lower value satisfying the center, domain, radius and evaluation
conditions is a lower bound for all feasible objective values within the region.

Project Koios declaration ID: `NUMERICS-REGION-LIP-THM-001`. -/
theorem LipschitzRegionBound.sound {X : Type*} [PseudoMetricSpace X] {loss : X → ℝ}
    {feasible region : Set X} {lower : ℝ} (cert : LipschitzRegionBound loss feasible region lower) :
    lower ∈ lowerBounds (loss '' (feasible ∩ region)) := by
  intro value hvalue
  obtain ⟨x, hx, rfl⟩ := hvalue
  have hc : cert.estimate - cert.error ≤ loss cert.center :=
    sub_le_comm.mp ((le_abs_self _).trans cert.evaluation_error)
  obtain ⟨hdomain, hball⟩ := cert.covers hx
  exact cert.outward.trans (cert.lipschitz.lower_bound_of_center cert.center_mem hdomain
    (Metric.mem_closedBall.mp hball) hc)

end ProjectKoios.Numerics.Search
