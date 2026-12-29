/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Algebra.BigOperators.Group.List.Basic
public import Mathlib.Logic.Relation

/-!
# Bounded-depth, bounded-branching depth-first scheduling

Keep one current work item and a stack of deferred sibling lists. A scheduler can
resume only the nearest ancestor's pending list; it pops an empty frame before
resuming an earlier one.

## i. Overview

This local Koios numerical execution model uses Mathlib list sums and reflexive
transitive closure. Work items may be regions or other data; no splitting rule or
loss is built in. A descent consumes one child immediately, pushes only its siblings,
and requires a depth and child-count guard. Completion and resumption preserve the
stack discipline. The consumer `ProjectKoios.Numerics.Pareto.DepthFirstMemory` charges
logical memory against the reachable-state bounds. This module does not prove that
any external splitter, pruning rule, or native allocation schedule implements the
transitions; it does not assert search coverage or termination.

## ii. Key results

- `reachable_depth_deferred_le`: depth bounds occupied frames, and every frame
  defers at most the branching limit minus one; this bounds the total deferred records.

## iii. Table of contents

- A. States and transitions
- B. Reachable-state bounds
- C. Proof schematic

## iv. References

Mathlib `Relation.ReflTransGen` for reachability and `List.sum` for separate frame charges.

## C. Proof schematic

```mermaid
flowchart TD
    R[Root focus and empty stack] --> I[Frame count and sibling count invariant]
    D[Descend to one child and defer the others within both guards] --> I
    F[Finish a focus] --> I
    S[Resume one sibling from the top or pop an empty frame] --> I
    I --> P[Invariant for every reachable state]
    P --> M[Sum per-frame sibling limits for the total pending bound]
```
-/

@[expose] public section

namespace ProjectKoios.Numerics.Search.DepthFirst

variable {Item : Type*}

/-! ### A. States and transitions -/

/-- One optional current item and a stack of deferred siblings, nearest ancestor first.
Empty frames still occupy depth until explicitly popped.

Project Koios declaration ID: `NUMERICS-DFS-DEF-001`. -/
structure State (Item : Type*) where
  focus : Option Item
  ancestors : List (List Item)

/-- The initial root is current with no deferred siblings.

Project Koios declaration ID: `NUMERICS-DFS-DEF-002`. -/
def initial (root : Item) : State Item := ⟨some root, []⟩

/-- Counts deferred work records, excluding the current item and the frame headers.

Project Koios declaration ID: `NUMERICS-DFS-DEF-003`. -/
def State.deferredCount (s : State Item) : ℕ := (s.ancestors.map List.length).sum

/-- A step of a sequential scheduler. The descent guard counts the immediate child as
well as every deferred sibling; a resumption never increases depth or forks a worker.

Project Koios declaration ID: `NUMERICS-DFS-DEF-004`.

`finish` permits processing or pruning the current item. It does not certify that a
pruned region need not be searched. Splitting and numerical comparisons are external. -/
inductive Step (depthLimit childLimit : ℕ) : State Item → State Item → Prop where
  | descend (current child : Item) (siblings : List Item) (parents : List (List Item))
      (depthOK : parents.length < depthLimit) (childrenOK : (child :: siblings).length ≤ childLimit) :
      Step depthLimit childLimit ⟨some current, parents⟩ ⟨some child, siblings :: parents⟩
  | finish (current : Item) (parents : List (List Item)) :
      Step depthLimit childLimit ⟨some current, parents⟩ ⟨none, parents⟩
  | resume (sibling : Item) (rest : List Item) (parents : List (List Item)) :
      Step depthLimit childLimit ⟨none, (sibling :: rest) :: parents⟩ ⟨some sibling, rest :: parents⟩
  | pop (parents : List (List Item)) :
      Step depthLimit childLimit ⟨none, [] :: parents⟩ ⟨none, parents⟩

/-- States reachable from the single initial root under the guarded steps.

Project Koios declaration ID: `NUMERICS-DFS-DEF-005`. -/
def Reachable (depthLimit childLimit : ℕ) (root : Item) (s : State Item) : Prop :=
  Relation.ReflTransGen (Step depthLimit childLimit) (initial root) s

/-! ### B. Reachable-state bounds -/

private def WithinLimits (depthLimit childLimit : ℕ) (s : State Item) : Prop :=
  s.ancestors.length ≤ depthLimit ∧ ∀ siblings ∈ s.ancestors, siblings.length ≤ childLimit - 1

private lemma withinLimits_step {D B : ℕ} {s t : State Item}
    (hst : Step D B s t) (hs : WithinLimits D B s) : WithinLimits D B t := by
  cases hst with
  | descend _ _ siblings parents hdepth hchildren =>
    refine ⟨Nat.succ_le_iff.mpr hdepth, fun xs hx => ?_⟩
    rcases List.mem_cons.mp hx with rfl | hx
    · simp only [List.length_cons] at hchildren
      omega
    · exact hs.2 xs hx
  | finish _ _ => exact hs
  | resume sibling rest parents =>
    have hrest : rest.length ≤ B - 1 := by
      have h := hs.2 (sibling :: rest) List.mem_cons_self
      simp only [List.length_cons] at h
      omega
    refine ⟨hs.1, fun xs hx => ?_⟩
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hrest
    · exact hs.2 _ (List.mem_cons_of_mem _ hx)
  | pop parents =>
    have hd : parents.length + 1 ≤ D := hs.1
    refine ⟨?_, fun xs hx => hs.2 xs (List.mem_cons_of_mem _ hx)⟩
    change parents.length ≤ D
    omega

private lemma length_sum_le (frames : List (List Item)) (limit : ℕ)
    (h : ∀ xs ∈ frames, xs.length ≤ limit) : (frames.map List.length).sum ≤ frames.length * limit := by
  induction frames with
  | nil => simp
  | cons xs rest ih =>
    have hhead := h xs List.mem_cons_self
    have htail := ih fun ys hy => h ys (List.mem_cons_of_mem _ hy)
    simpa only [List.map_cons, List.sum_cons, List.length_cons, Nat.succ_mul, Nat.add_comm] using
      Nat.add_le_add hhead htail

/-- Every state reachable under the guards uses at most `depthLimit` ancestor frames
and at most `depthLimit * (childLimit - 1)` deferred records. The current item is
not a deferred record. Limits of zero need no special positive-depth premise.

Project Koios declaration ID: `NUMERICS-DFS-THM-001`.

The bound is on the modeled stack, not all implementation allocations during splitting. -/
theorem reachable_depth_deferred_le {D B : ℕ} {root : Item} {s : State Item}
    (h : Reachable D B root s) : s.ancestors.length ≤ D ∧ s.deferredCount ≤ D * (B - 1) := by
  have hlim : WithinLimits D B s := by
    unfold Reachable at h
    induction h with
    | refl => simp [WithinLimits, initial]
    | tail _ hstep ih => exact withinLimits_step hstep ih
  refine ⟨hlim.1, ?_⟩
  change (s.ancestors.map List.length).sum ≤ D * (B - 1)
  exact Nat.le_trans (length_sum_le s.ancestors _ hlim.2) (Nat.mul_le_mul_right _ hlim.1)

end ProjectKoios.Numerics.Search.DepthFirst
