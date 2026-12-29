/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Algebra.Order.BigOperators.Group.List
public import Mathlib.Logic.Function.Basic
public import Mathlib.Logic.Relation
import Mathlib.Algebra.Order.Group.Nat

/-!
# Bounded ready queue and parallel handoff

A handoff remains one logical job while it may occupy both a source and a destination
record. The ready queue and handoff table have separate admission guards.

## i. Overview

This local Koios model uses Mathlib lists, finite worker indices and reflexive transitive
closure. It models interleaved transitions on arbitrary work items, not host threads or a
network. Enqueuing consumes a ready permit. Dispatch takes the FIFO head and transfers
its existing record into a free handoff entry. Copying leaves both source and destination
records live without charging a second logical handoff. Delivery removes that entry and
installs the item in an empty worker slot. The consumer is `Numerics.Pareto.ParallelMemory`.
No fairness, progress, native atomicity, or coverage of an optimization domain is asserted.

## ii. Key results

- `reachable_queue_record_bounds`: the ready and handoff admission limits imply a bound
  on physical record copies in the logical model, including the copy interval.

## iii. Table of contents

- A. States and transitions
- B. Reachable-storage invariant
- C. Proof schematic

## iv. References

Mathlib `Relation.ReflTransGen`, `Function.update`, and `List.sum_le_length_nsmul`.

## C. Proof schematic

```mermaid
flowchart TD
    E[Empty ready queue and handoff table] --> I[Ready and handoff limits hold]
    Q[Enqueue only with ready capacity] --> I
    D[Dispatch only with free handoff entry] --> I
    C[Copy preserves entry count and adds one record] --> I
    W[Deliver to empty worker and remove the handoff entry] --> I
    I --> T[At most two records per in-flight entry]
    T --> M[Pending record bound is ready limit plus twice the handoff limit]
```
-/

@[expose] public section

namespace ProjectKoios.Numerics.Search.BoundedParallel

variable {Item : Type*} {P : ℕ}

/-! ### A. States and transitions -/

/-- A logical handoff before or after its destination copy is made. In the copied
state, the source still occupies a record until delivery completes.

Project Koios declaration ID: `NUMERICS-BPAR-DEF-001`. -/
inductive Handoff (Item : Type*) where
  | source (item : Item)
  | copied (item : Item)

/-- The number of simultaneously live records charged to a handoff.

Project Koios declaration ID: `NUMERICS-BPAR-DEF-002`. -/
def Handoff.recordCount : Handoff Item → ℕ
  | .source _ => 1
  | .copied _ => 2

/-- One shared ready queue, a bounded table of in-flight jobs, and at most one current
item in each of `P` worker slots. An idle worker's scratch may still be reserved.

Project Koios declaration ID: `NUMERICS-BPAR-DEF-003`. -/
structure State (Item : Type*) (P : ℕ) where
  ready : List Item
  inFlight : List (Handoff Item)
  workers : Fin P → Option Item

/-- Empty state before admitting work. The worker indices already exist.

Project Koios declaration ID: `NUMERICS-BPAR-DEF-004`. -/
def initial : State Item P := ⟨[], [], fun _ => none⟩

/-- Count ready work records and every live transfer copy, excluding worker-resident
items and fixed bookkeeping. This is not the number of logical jobs in the system.

Project Koios declaration ID: `NUMERICS-BPAR-DEF-005`. -/
def State.pendingRecordCount (s : State Item P) : ℕ :=
  s.ready.length + (s.inFlight.map Handoff.recordCount).sum

/-- Interleaved transitions of a shared FIFO with bounded handoffs. Enqueue admits
one externally supplied record; dispatch consumes the head of the ready queue.
Copying and delivery can select any in-flight entry. Delivery may not overwrite
an occupied worker slot.

Project Koios declaration ID: `NUMERICS-BPAR-DEF-006`.

This models a two-copy handoff, not network retries, native memory ordering, or
work-generation and result semantics. -/
inductive Step (Q T : ℕ) : State Item P → State Item P → Prop where
  | enqueue (s : State Item P) (item : Item) (space : s.ready.length < Q) :
      Step Q T s { s with ready := s.ready ++ [item] }
  | dispatch (item : Item) (ready : List Item) (inFlight : List (Handoff Item))
      (workers : Fin P → Option Item) (space : inFlight.length < T) :
      Step Q T ⟨item :: ready, inFlight, workers⟩ ⟨ready, .source item :: inFlight, workers⟩
  | copy (s : State Item P) (item : Item) (before after : List (Handoff Item))
      (entry : s.inFlight = before ++ .source item :: after) :
      Step Q T s { s with inFlight := before ++ .copied item :: after }
  | deliver (s : State Item P) (item : Item) (before after : List (Handoff Item)) (w : Fin P)
      (entry : s.inFlight = before ++ .copied item :: after) (idle : s.workers w = none) :
      Step Q T s { s with inFlight := before ++ after, workers := Function.update s.workers w (some item) }
  | finish (s : State Item P) (w : Fin P) (item : Item) (busy : s.workers w = some item) :
      Step Q T s { s with workers := Function.update s.workers w none }

/-- States reachable from the empty state under the guarded interleaving.

Project Koios declaration ID: `NUMERICS-BPAR-DEF-007`. -/
def Reachable (Q T : ℕ) (s : State Item P) : Prop :=
  Relation.ReflTransGen (Step Q T) initial s

/-! ### B. Reachable-storage invariant -/

private lemma queue_limits_step {Q T : ℕ} {s t : State Item P}
    (h : Step Q T s t) (hq : s.ready.length ≤ Q) (ht : s.inFlight.length ≤ T) :
    t.ready.length ≤ Q ∧ t.inFlight.length ≤ T := by
  cases h with
  | enqueue s item space =>
    refine ⟨?_, ht⟩
    simpa using Nat.succ_le_iff.mpr space
  | dispatch item ready inFlight workers space =>
    exact ⟨(Nat.le_succ ready.length).trans hq, Nat.succ_le_iff.mpr space⟩
  | copy s item before after entry =>
    refine ⟨hq, ?_⟩
    change (before ++ Handoff.copied item :: after).length ≤ T
    simpa [entry] using ht
  | deliver s item before after w entry _ =>
    refine ⟨hq, ?_⟩
    change (before ++ after).length ≤ T
    simp only [entry, List.length_append, List.length_cons] at ht
    simp only [List.length_append]
    omega
  | finish s w item busy => exact ⟨hq, ht⟩

/-- Every reachable state satisfies the ready-queue cap `Q` and in-flight entry cap
`T`. Since an entry can hold two live copies, there are at most `Q + 2 * T` pending
records, separately from the current items in the reserved worker slots.

Project Koios declaration ID: `NUMERICS-BPAR-THM-001`.

The two-copy accounting applies to this handoff model only; native lifetime and
representation correspondence require separate evidence. -/
theorem reachable_queue_record_bounds {Q T : ℕ} {s : State Item P} (h : Reachable Q T s) :
    s.ready.length ≤ Q ∧ s.inFlight.length ≤ T ∧ s.pendingRecordCount ≤ Q + 2 * T := by
  have hlim : s.ready.length ≤ Q ∧ s.inFlight.length ≤ T := by
    unfold Reachable at h
    induction h with
    | refl => simp [initial]
    | tail _ hs ih => exact queue_limits_step hs ih.1 ih.2
  have hcount : (s.inFlight.map Handoff.recordCount).sum ≤ 2 * s.inFlight.length := by
    have hs := List.sum_le_length_nsmul (s.inFlight.map Handoff.recordCount) 2 (by
      intro n hn
      obtain ⟨packet, _, rfl⟩ := List.mem_map.mp hn
      cases packet <;> simp [Handoff.recordCount])
    simpa only [List.length_map, Nat.nsmul_eq_mul, Nat.mul_comm] using hs
  refine ⟨hlim.1, hlim.2, ?_⟩
  exact Nat.add_le_add hlim.1 (hcount.trans (Nat.mul_le_mul_left 2 hlim.2))

end ProjectKoios.Numerics.Search.BoundedParallel
