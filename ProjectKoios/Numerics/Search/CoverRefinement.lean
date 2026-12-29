/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Data.Set.Image
public import Mathlib.Logic.Relation
public import Mathlib.Order.Bounds.Basic

/-!
# Sound cover refinement with an incumbent

A live frontier may shrink only by a proved cover replacement or a lower bound that
justifies discarding feasible points. A better feasible incumbent preserves past
pruning decisions.

## i. Overview

This is a Koios search specification using Mathlib sets, lower bounds and reflexive
transitive closure. The cost type is preordered and the tolerance is modeled by a
monotone allowance on objective values. Regions are arbitrary sets; replacement only
needs to cover the feasible part of the parent. Their order and overlap are immaterial
for this proof. The consumer is `Numerics.Pareto.Certification`, which specializes to
an additive spectral error tolerance under an operator cap. Frontier entries represent
logical unresolved regions, not physical queue or handoff copies. No splitter,
lower-bound producer, scheduler-to-frontier refinement or executable checker is assumed.

## ii. Key results

- `Step.preserves_sound`: every feasible point remains covered or has a justified
  objective-gap bound after any refinement step.
- `State.sound_of_reachable`: an initial full cover and feasible incumbent suffice for
  this invariant along an arbitrary finite valid refinement sequence.

## iii. Table of contents

- A. Frontier and objectives
- B. Guarded steps and invariant
- C. Proof schematic

## iv. References

Mathlib `lowerBounds`, `List.Perm.mem_iff`, and `Relation.ReflTransGen`.

## C. Proof schematic

```mermaid
flowchart TD
    I[Feasible incumbent and full initial cover] --> H[Feasible points covered or already within the allowed gap]
    S[Split covers the feasible part of its parent] --> H
    P[Lower bound and incumbent inequality justify pruning] --> H
    U[Incumbent changes only to a no-worse feasible point] --> H
    R[Reordering does not change covered points] --> H
    H --> F[Invariant along every valid finite refinement]
```
-/

@[expose] public section

namespace ProjectKoios.Numerics.Search.CoverRefinement

variable {Point Cost : Type*}

/-! ### A. Frontier and objectives -/

/-- A point is covered when it is in some live frontier region. The frontier can have
repeated or overlapping regions and needs no decidable equality.

Project Koios declaration ID: `NUMERICS-COVER-DEF-001`. -/
def coveredBy (regions : List (Set Point)) : Set Point := {x | ∃ R ∈ regions, x ∈ R}

/-- The empty frontier covers no points.

Project Koios declaration ID: `NUMERICS-COVER-LEM-001`. -/
@[simp] lemma coveredBy_nil : coveredBy ([] : List (Set Point)) = ∅ := by
  ext x
  simp [coveredBy]

/-- Concatenating frontiers covers the union of the two sets of covered points.

Project Koios declaration ID: `NUMERICS-COVER-LEM-002`. -/
lemma coveredBy_append (left right : List (Set Point)) :
    coveredBy (left ++ right) = coveredBy left ∪ coveredBy right := by
  ext x
  constructor
  · rintro ⟨R, hR, hx⟩
    rcases List.mem_append.mp hR with hl | hr
    · exact Or.inl ⟨R, hl, hx⟩
    · exact Or.inr ⟨R, hr, hx⟩
  · rintro (⟨R, hl, hx⟩ | ⟨R, hr, hx⟩)
    · exact ⟨R, List.mem_append.mpr (Or.inl hl), hx⟩
    · exact ⟨R, List.mem_append.mpr (Or.inr hr), hx⟩

/-- Adding one region covers it as well as the prior frontier.

Project Koios declaration ID: `NUMERICS-COVER-LEM-003`. -/
lemma coveredBy_cons (R : Set Point) (regions : List (Set Point)) :
    coveredBy (R :: regions) = R ∪ coveredBy regions := by
  ext x
  constructor
  · rintro ⟨S, hS, hx⟩
    rcases List.mem_cons.mp hS with rfl | hS
    · exact Or.inl hx
    · exact Or.inr ⟨S, hS, hx⟩
  · rintro (hx | ⟨S, hS, hx⟩)
    · exact ⟨R, List.mem_cons_self, hx⟩
    · exact ⟨S, List.mem_cons_of_mem _ hS, hx⟩

/-- A cover-search snapshot consists of unresolved regions and a candidate incumbent.
Feasibility of that candidate is an invariant, not a condition on the carrier type.

Project Koios declaration ID: `NUMERICS-COVER-DEF-002`. -/
structure State (Point : Type*) where
  frontier : List (Set Point)
  incumbent : Point

variable [Preorder Cost]

/-- The incumbent is feasible, and any feasible point outside the live frontier
already satisfies the allowed comparison with that incumbent.

Project Koios declaration ID: `NUMERICS-COVER-DEF-003`.

For additive tolerance, `allowance c` is `c + ε`. The definition itself does not
assume that the incumbent is optimal or that the frontier is empty. -/
def State.Sound (feasible : Set Point) (loss : Point → Cost) (allowance : Cost → Cost)
    (s : State Point) : Prop :=
  s.incumbent ∈ feasible ∧ ∀ x ∈ feasible,
    x ∈ coveredBy s.frontier ∨ loss s.incumbent ≤ allowance (loss x)

/-! ### B. Guarded steps and invariant -/

/-- Cover refinement permits four kinds of changes. Split needs a pointwise cover
inclusion on the feasible part of the replaced region. Prune needs a lower bound
on that same part and a comparison with the incumbent. Update the incumbent only
with a feasible point of no greater loss; permutation only changes traversal order.

Project Koios declaration ID: `NUMERICS-COVER-DEF-004`.

Processing or retiring a work ticket is not by itself permission to remove a region. -/
inductive Step (feasible : Set Point) (loss : Point → Cost) (allowance : Cost → Cost) :
    State Point → State Point → Prop where
  | split (left : List (Set Point)) (parent : Set Point) (right children : List (Set Point))
      (incumbent : Point) (cover : feasible ∩ parent ⊆ coveredBy children) :
      Step feasible loss allowance ⟨left ++ parent :: right, incumbent⟩
        ⟨left ++ children ++ right, incumbent⟩
  | prune (left : List (Set Point)) (parent : Set Point) (right : List (Set Point))
      (incumbent : Point) (lower : Cost) (bound : lower ∈ lowerBounds (loss '' (feasible ∩ parent)))
      (gap : loss incumbent ≤ allowance lower) :
      Step feasible loss allowance ⟨left ++ parent :: right, incumbent⟩ ⟨left ++ right, incumbent⟩
  | improve (frontier : List (Set Point)) (old new : Point) (mem : new ∈ feasible)
      (better : loss new ≤ loss old) :
      Step feasible loss allowance ⟨frontier, old⟩ ⟨frontier, new⟩
  | reorder (frontier reordered : List (Set Point)) (incumbent : Point) (perm : frontier.Perm reordered) :
      Step feasible loss allowance ⟨frontier, incumbent⟩ ⟨reordered, incumbent⟩

/-- Soundness is preserved by every guarded step. Monotonicity is used to transfer
a regional lower bound through the allowed objective comparison.

Project Koios declaration ID: `NUMERICS-COVER-THM-001`. -/
theorem Step.preserves_sound {feasible : Set Point} {loss : Point → Cost} {allowance : Cost → Cost}
    {s t : State Point} (hs : Step feasible loss allowance s t) (ha : Monotone allowance)
    (h : s.Sound feasible loss allowance) : t.Sound feasible loss allowance := by
  cases hs with
  | split left parent right children incumbent cover =>
    refine ⟨h.1, fun x hx => (h.2 x hx).imp_left ?_⟩
    intro hxcover
    change x ∈ coveredBy (left ++ parent :: right) at hxcover
    change x ∈ coveredBy (left ++ children ++ right)
    simp only [coveredBy_append, coveredBy_cons, Set.mem_union] at hxcover ⊢
    rcases hxcover with hp | hp | hs
    · exact Or.inl (Or.inl hp)
    · exact Or.inl (Or.inr (cover ⟨hx, hp⟩))
    · exact Or.inr hs
  | prune left parent right incumbent lower bound gap =>
    refine ⟨h.1, fun x hx => ?_⟩
    rcases h.2 x hx with hxcover | hxgap
    · change x ∈ coveredBy (left ++ parent :: right) at hxcover
      simp only [coveredBy_append, coveredBy_cons, Set.mem_union] at hxcover
      rcases hxcover with hp | hp | hs
      · exact Or.inl (by rw [coveredBy_append]; exact Or.inl hp)
      · exact Or.inr (gap.trans (ha (bound (Set.mem_image_of_mem loss ⟨hx, hp⟩))))
      · exact Or.inl (by rw [coveredBy_append]; exact Or.inr hs)
    · exact Or.inr hxgap
  | improve frontier old new mem better =>
    exact ⟨mem, fun x hx => (h.2 x hx).imp_right (fun hg => better.trans hg)⟩
  | reorder frontier reordered incumbent perm =>
    refine ⟨h.1, fun x hx => (h.2 x hx).imp_left ?_⟩
    rintro ⟨R, hR, hxR⟩
    exact ⟨R, perm.mem_iff.mp hR, hxR⟩

/-- A feasible initial incumbent and a frontier covering the feasible set give the
cover-or-gap invariant for every state reached by valid finite refinement.

Project Koios declaration ID: `NUMERICS-COVER-THM-002`.

Neither reachability of an empty frontier nor validity of a proposed numerical lower
bound is inferred without its own evidence. -/
theorem State.sound_of_reachable {feasible : Set Point} {loss : Point → Cost} {allowance : Cost → Cost}
    {initial final : State Point} (ha : Monotone allowance) (hinc : initial.incumbent ∈ feasible)
    (hcover : feasible ⊆ coveredBy initial.frontier)
    (hr : Relation.ReflTransGen (Step feasible loss allowance) initial final) :
    final.Sound feasible loss allowance := by
  induction hr with
  | refl => exact ⟨hinc, fun _ hx => Or.inl (hcover hx)⟩
  | tail _ hs ih => exact hs.preserves_sound ha ih

end ProjectKoios.Numerics.Search.CoverRefinement
