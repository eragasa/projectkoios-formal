/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Topology.MetricSpace.Lipschitz

/-!
# A pointwise lower bound from a Lipschitz center

A lower estimate at one point gives a lower estimate at nearby points, with a
subtraction proportional to distance.

## i. Overview

The real-valued function need only be Lipschitz on a set containing the center and
comparison point. The estimate uses their distance in the same pseudometric; it does not
require the domain to be a ball or the center lower estimate to be attained.

## ii. Key results

- `LipschitzOnWith.lower_bound_of_center`: move a lower estimate away from its
  center using an upper bound on the distance.

## iii. Table of contents

- A. Local estimate
- B. Proof schematic

## iv. References

Mathlib `LipschitzOnWith.dist_le_mul` and `Real.dist_eq`.

## B. Proof schematic

```mermaid
flowchart TD
    D[Distance at most the supplied radius] --> V[Lipschitz bound on the objective difference]
    C[Lower estimate at the center] --> L[Subtract the permitted variation]
    V --> L
    L --> X[Lower bound at the comparison point]
```
-/

@[expose] public section

namespace LipschitzOnWith

/-! ### A. Local estimate -/

/-- A lower estimate at the center minus the allowed Lipschitz variation is a
lower estimate at the comparison point.

Project Koios declaration ID: `MATH-METRIC-LIP-LEM-001`.

Both points belong to the Lipschitz domain; neither the center estimate nor the
supplied radius needs to be sharp. -/
lemma lower_bound_of_center {X : Type*} [PseudoMetricSpace X] {f : X → ℝ}
    {domain : Set X} {K : NNReal} (hf : LipschitzOnWith K f domain) {center x : X}
    (hc : center ∈ domain) (hx : x ∈ domain) {radius lower : ℝ}
    (hr : dist x center ≤ radius) (hlower : lower ≤ f center) : lower - (K : ℝ) * radius ≤ f x := by
  have hvariation : f center - f x ≤ (K : ℝ) * radius := calc
    _ ≤ dist (f center) (f x) := by rw [Real.dist_eq]; exact le_abs_self _
    _ ≤ (K : ℝ) * dist center x := hf.dist_le_mul center hc x hx
    _ ≤ _ := by rw [dist_comm center x]; exact mul_le_mul_of_nonneg_left hr K.coe_nonneg
  exact (sub_le_sub_right hlower _).trans (sub_le_comm.mp hvariation)

end LipschitzOnWith
