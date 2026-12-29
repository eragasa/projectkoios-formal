/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Numerics.Search.CoverRefinement
public import ProjectKoios.Numerics.Search.LipschitzRegionBounds
public import Mathlib.Basic.Real.Basic

/-!
# A closed cover certifies a fixed-cap objective gap

A proof-carrying refinement sequence with no unresolved regions gives a global
one-sided spectral-loss bound on the feasible operator cap.

## i. Overview

This local Koios module specializes `Search.CoverRefinement` to real losses and
an additive tolerance. The initial incumbent and all its replacements meet the
operator cap. The initial regions must cover the whole feasible set, and all later
split and prune steps carry exact proofs. The conclusion compares the final incumbent
with every feasible point; if a minimizer is attained, it compares with that minimizer
in particular. No eigensolver result, floating-point enclosure, executable certificate
checker, or guarantee of completing the search is included.

## ii. Key results

- `fixedCap_prune_of_lipschitz`: a regional lower enclosure and an incumbent upper
  enclosure suffice for a sound prune.
- `fixedCap_cover_certificate_sound`: closing the frontier proves that the returned
  amplitude meets the operator cap and that no feasible amplitude improves its
  spectral loss by more than the stated tolerance.

## iii. Table of contents

- A. Pruning with enclosures
- B. Soundness for an empty frontier
- C. Proof schematic

## iv. References

`LipschitzRegionBound.sound` for regional lower bounds and
`CoverRefinement.State.sound_of_reachable` for propagation of cover and gap evidence.

## C. Proof schematic

```mermaid
flowchart TD
    A[Feasible incumbent and cover of the operator-admissible set] --> I[Cover-or-gap invariant]
    B[Regional lower enclosure and incumbent upper enclosure] --> R[Proof-carrying refinements with additive spectral allowance]
    R --> I
    I --> G[No feasible point beats the final incumbent by more than the tolerance]
    E[Supplied empty final frontier] --> G
```
-/

@[expose] public section

namespace ProjectKoios.Numerics.Pareto

open ProjectKoios.Numerics.Search ProjectKoios.Numerics.Search.CoverRefinement

/-! ### A. Pruning with enclosures -/

/-- A Lipschitz lower enclosure permits pruning once a certified upper value for
 the incumbent is at most that lower value plus the spectral allowance.

Project Koios declaration ID: `NUMERICS-PARETO-COVER-LEM-001`.

The lower enclosure covers the feasible part of the region under the same operator
cap. The incumbent's feasibility is carried by the cover invariant; this step only
validates dropping the region, not the initial cover or an evaluator. -/
lemma fixedCap_prune_of_lipschitz {X : Type*} [PseudoMetricSpace X]
    (operatorLoss spectralLoss : X → ℝ) (budget ε : ℝ) (left : List (Set X))
    (region : Set X) (right : List (Set X)) (incumbent : X) {lower upper : ℝ}
    (bound : LipschitzRegionBound spectralLoss {x | operatorLoss x ≤ budget} region lower)
    (incumbent_le : spectralLoss incumbent ≤ upper) (compare : upper ≤ lower + ε) :
    Step {x | operatorLoss x ≤ budget} spectralLoss (fun v => v + ε)
      ⟨left ++ region :: right, incumbent⟩ ⟨left ++ right, incumbent⟩ :=
  .prune left region right incumbent lower bound.sound (incumbent_le.trans compare)

/-! ### B. Soundness for an empty frontier -/

/-- An exhausted, sound cover proves a same-candidate joint bound: the final incumbent
is inside the operator budget and its spectral loss is at most any other admissible
loss plus the given additive allowance.

Project Koios declaration ID: `NUMERICS-PARETO-COVER-THM-001`.

The conclusion does not require existence of an optimizer, smoothness, or an algorithm
for checking the cover. The reachability proof supplies those split and prune obligations
for which a future executable checker would need independently checked evidence. -/
theorem fixedCap_cover_certificate_sound {X : Type*} (operatorLoss spectralLoss : X → ℝ)
    (budget ε : ℝ) (initial final : State X)
    (hinc : operatorLoss initial.incumbent ≤ budget)
    (hcover : {x | operatorLoss x ≤ budget} ⊆ coveredBy initial.frontier)
    (hr : Relation.ReflTransGen
      (Step {x | operatorLoss x ≤ budget} spectralLoss (fun v => v + ε)) initial final)
    (hclosed : final.frontier = []) :
    operatorLoss final.incumbent ≤ budget ∧
      ∀ x, operatorLoss x ≤ budget → spectralLoss final.incumbent ≤ spectralLoss x + ε := by
  have ha : Monotone (fun v : ℝ => v + ε) := fun _ _ h => add_le_add h le_rfl
  have hinv := State.sound_of_reachable ha hinc hcover hr
  refine ⟨hinv.1, fun x hx => ?_⟩
  have h := hinv.2 x hx
  rw [hclosed, coveredBy_nil] at h
  exact h.resolve_left (by simp)

end ProjectKoios.Numerics.Pareto
