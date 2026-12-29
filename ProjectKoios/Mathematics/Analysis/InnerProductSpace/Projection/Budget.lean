/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Fixed-residual budgets in finite-dimensional prediction spaces

Orthogonal projection identifies what one budget permits; compactness gives an attained
optimum in a second continuous loss.

## i. Overview

The budget bounds the distance between a fixed target and a prediction in a real subspace.
The second loss may be nonlinear and need only be continuous on the subspace. Minimization is
on predictions in a finite-dimensional ambient space, not on a possibly unbounded parameter
preimage. The residual decomposition and floor criterion do not require finite dimension.

## ii. Key results

- `norm_sub_sq_eq_projection_residual_add_sq`: the squared residual splits around the closest
  prediction, giving the exact budget geometry.
- `normBudget_nonempty_iff`: reachability of the operator budget alone.
- `exists_lexicographic_minimum_on_normBudget`: feasibility for a second budget is decided
  by its attained minimum, with a Pareto-efficient choice among ties.

## iii. Table of contents

- A. Exact budget geometry
- B. Minimization inside one fixed budget
- C. Proof schematic

## iv. References

Mathlib `Submodule.starProjection_inner_eq_zero`, `Submodule.dist_starProjection_eq_infDist`,
and `IsCompact.exists_isMinOn` for the orthogonality, distance, and attainment steps.

## C. Proof schematic

```mermaid
flowchart TD
    P[Closest prediction by orthogonal projection] --> G[Residual square is floor plus prediction displacement squared]
    P --> N[Budget is nonempty at or above its floor]
    D[Finite-dimensional ambient space] --> C[Closed bounded prediction budget is compact]
    N --> L[Continuous secondary loss attains its minimum]
    C --> L
    L --> T[Closest point among tied minimizers]
    L --> F[Joint feasibility iff attained loss meets its budget]
    T --> E[No strict improvement in one objective without worsening the other]
```
-/

@[expose] public section

namespace Submodule

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-! ### A. Exact budget geometry -/

/-- At a candidate in the prediction space, the error above the residual floor is
exactly the squared displacement from the orthogonal projection of the target.

Project Koios declaration ID: `MATH-INNER-PROJ-THM-002`.

This is a statement in prediction coordinates; it does not require a parameterization
or its injectivity. -/
theorem norm_sub_sq_eq_projection_residual_add_sq (U : Submodule ℝ E)
    [U.HasOrthogonalProjection] (y : E) {x : E} (hx : x ∈ U) :
    ‖y - x‖ ^ 2 = ‖y - U.starProjection y‖ ^ 2 + ‖U.starProjection y - x‖ ^ 2 := by
  have hd : U.starProjection y - x ∈ U := U.sub_mem (U.starProjection_apply_mem y) hx
  have hs : y - x = (y - U.starProjection y) + (U.starProjection y - x) := by abel
  rw [hs]
  simpa only [pow_two] using
    norm_add_sq_eq_norm_sq_add_norm_sq_real (U.starProjection_inner_eq_zero y _ hd)

/-- A fixed operator budget is nonempty exactly when it reaches the projection residual.

Project Koios declaration ID: `MATH-INNER-PROJ-LEM-001`.

The boundary value is allowed and the orthogonal projection reaches it. -/
lemma normBudget_nonempty_iff (U : Submodule ℝ E) [U.HasOrthogonalProjection]
    (y : E) (b : ℝ) :
    ((U : Set E) ∩ Metric.closedBall y b).Nonempty ↔ dist y (U.starProjection y) ≤ b := by
  constructor
  · rintro ⟨x, hx, hball⟩
    rw [U.dist_starProjection_eq_infDist]
    exact (Metric.infDist_le_dist_of_mem hx).trans (dist_comm x y ▸ hball)
  · intro h
    exact ⟨U.starProjection y, U.starProjection_apply_mem y,
      Metric.mem_closedBall.mpr (dist_comm y _ ▸ h)⟩

/-! ### B. Minimization inside one fixed budget -/

/-- In finite-dimensional prediction space, a feasible distance cap has an attained
minimum of any continuous second loss. The closest minimizer is Pareto-efficient,
and yields a decision criterion for any cap on the second loss.

Project Koios declaration ID: `MATH-INNER-PROJ-THM-003`.

The argument uses compactness of the prediction budget, not convexity of the second
loss, smoothness, or boundedness of a redundant parameter preimage. The optimum is
an existence result, not a procedure or certificate for a numerical search. -/
theorem exists_lexicographic_minimum_on_normBudget [FiniteDimensional ℝ E]
    (U : Submodule ℝ E) (y : E) (b : ℝ) (f : E → ℝ)
    (h : dist y (U.starProjection y) ≤ b) (hf : ContinuousOn f (U : Set E)) :
    ∃ x ∈ U, dist y x ≤ b ∧
      (∀ c : ℝ, (∃ z ∈ U, dist y z ≤ b ∧ f z ≤ c) ↔ f x ≤ c) ∧
      (∀ z ∈ U, dist y z ≤ dist y x → f z ≤ f x → dist y z = dist y x ∧ f z = f x) := by
  let K := (U : Set E) ∩ Metric.closedBall y b
  have hc : IsCompact K := (isCompact_closedBall y b).inter_left U.isClosed_of_finiteDimensional
  have hne : K.Nonempty := (U.normBudget_nonempty_iff y b).2 h
  have hfK : ContinuousOn f K := hf.mono Set.inter_subset_left
  obtain ⟨q, hq, hmin⟩ := hc.exists_isMinOn hne hfK
  let J := K ∩ f ⁻¹' {f q}
  have hj : IsCompact J := hc.of_isClosed_subset
    (hfK.preimage_isClosed_of_isClosed hc.isClosed isClosed_singleton) Set.inter_subset_left
  have hqj : q ∈ J := ⟨hq, rfl⟩
  obtain ⟨x, hx, hnearest⟩ :=
    hj.exists_isMinOn ⟨q, hqj⟩ (continuous_const.dist continuous_id).continuousOn
  have hxb : dist y x ≤ b := (dist_comm x y) ▸ hx.1.2
  have hfx : f x = f q := hx.2
  refine ⟨x, hx.1.1, hxb, ?_, ?_⟩
  · intro c
    constructor
    · rintro ⟨z, hz, hzb, hzc⟩
      rw [hfx]
      exact (hmin ⟨hz, Metric.mem_closedBall.mpr ((dist_comm y z) ▸ hzb)⟩).trans hzc
    · intro hxc
      exact ⟨x, hx.1.1, hxb, hxc⟩
  · intro z hz hd hfz
    have hzk : z ∈ K := ⟨hz, Metric.mem_closedBall.mpr ((dist_comm y z) ▸ hd.trans hxb)⟩
    have hval : f z = f x := le_antisymm hfz (hfx ▸ hmin hzk)
    exact ⟨le_antisymm hd (hnearest ⟨hzk, hval.trans hfx⟩), hval⟩

end Submodule
