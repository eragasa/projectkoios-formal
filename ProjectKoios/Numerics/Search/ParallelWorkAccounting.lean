/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Numerics.Search.BoundedParallel
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Multiset.UnionInter

/-!
# Logical work accounting for bounded parallel handoff

Physical copies used during transfer are not additional logical jobs. An admission
introduces one ticket; a completion retires one ticket from the live inventory.

## i. Overview

This local Koios refinement of `Search.BoundedParallel` uses Mathlib multisets and
finite sums. The ticket projection is supplied; equal payloads may have distinct
submission tickets. The unmodified scheduler permits repeated submissions, so explicit
freshness is required at admission, including against previously completed tickets.
The resulting finite-execution invariant does not say that any admitted task eventually
completes, that work generation partitions a cover, or that host operations are atomic.
A `finish` counts as logical retirement, not a successful numerical evaluation or a
commit to any external side effect.

## ii. Key results

- `Step.exists_balanced_event`: each raw scheduler transition has a logical effect;
  copying and delivery conserve the live multiset.
- `ledger_invariant`: live tickets plus completed tickets equal admitted tickets, with
  no duplicate admissions under the freshness guard.
- `completed_nodup_disjoint_live`: a retired ticket is never again live along a
  freshness-guarded run, and no ticket can retire twice in such a run.

## iii. Table of contents

- A. Live inventory and transition effects
- B. Freshness-guarded history
- C. Proof schematic

## iv. References

Mathlib `Finset.sum_erase_add`, `Multiset.nodup_add`, and `Relation.ReflTransGen`.

## C. Proof schematic

```mermaid
flowchart TD
    Q[Ready jobs] --> L[Multiset of live tickets]
    F[One ticket per in-flight entry, even during copying] --> L
    W[At most one position per worker] --> L
    L --> B[Logical balance for each scheduler step]
    E[Fresh tickets admitted once] --> I[Live plus completed equals distinct admissions]
    B --> I
    I --> N[No previously retired ticket is live or can retire twice]
```
-/

@[expose] public section

namespace ProjectKoios.Numerics.Search.BoundedParallel

variable {Item Ticket : Type*} {P : ℕ}

/-! ### A. Live inventory and transition effects -/

/-- The same ticket identifies both phases of a handoff, regardless of copy count.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-DEF-010`. -/
def handoffTicket (ticket : Item → Ticket) : Handoff Item → Ticket
  | .source item | .copied item => ticket item

/-- An idle worker contributes no ticket; an occupied slot contributes exactly its
current ticket.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-DEF-011`. -/
def workerTickets (ticket : Item → Ticket) : Option Item → Multiset Ticket
  | none => 0
  | some item => {ticket item}

/-- Includes each ready ticket, one ticket per in-flight entry, and each occupied
worker's ticket. Unlike the memory projection, this does not charge a copy twice.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-DEF-001`. -/
def State.liveTickets (ticket : Item → Ticket) (s : State Item P) : Multiset Ticket :=
  (s.ready.map ticket : Multiset Ticket) + (s.inFlight.map (handoffTicket ticket) : Multiset Ticket) +
    ∑ w : Fin P, workerTickets ticket (s.workers w)

/-- The ticket-level effect of an atomic modeled transition. Dispatch, copying and
worker delivery are internal movements, not admissions or retirements.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-DEF-002`. -/
inductive WorkEvent (Ticket : Type*) where
  | submit (id : Ticket)
  | internal
  | retire (id : Ticket)

/-- Tickets introduced by a single event. Only admission increments this multiset.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-DEF-003`. -/
def WorkEvent.admissions : WorkEvent Ticket → Multiset Ticket
  | .submit id => {id}
  | _ => 0

/-- Tickets logically retired by a single event. This carries no result value.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-DEF-004`. -/
def WorkEvent.retirements : WorkEvent Ticket → Multiset Ticket
  | .retire id => {id}
  | _ => 0

/-- After the transition, live plus newly retired tickets must equal prior live plus
new admissions. Multiplicity is intentional, so duplicate tickets cannot be hidden.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-DEF-005`. -/
def WorkEvent.Balances (e : WorkEvent Ticket) (before after : Multiset Ticket) : Prop :=
  after + e.retirements = before + e.admissions

/-- Prior and later live inventories determine the event whenever a single-event
balance holds. The change in cardinality distinguishes admission, internal movement
and retirement; cancellation identifies the ticket of a non-internal event.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-LEM-002`. -/
lemma WorkEvent.eq_of_balances {e f : WorkEvent Ticket} {before after : Multiset Ticket}
    (he : e.Balances before after) (hf : f.Balances before after) : e = f := by
  have hce := congrArg Multiset.card he
  have hcf := congrArg Multiset.card hf
  cases e <;> cases f
  all_goals simp only [WorkEvent.admissions, WorkEvent.retirements,
    Multiset.card_add, Multiset.card_zero, Multiset.card_singleton, Nat.add_zero] at hce hcf
  all_goals try first | rfl | omega
  · simp only [WorkEvent.Balances, WorkEvent.admissions, WorkEvent.retirements, add_zero] at he hf
    exact congrArg WorkEvent.submit (Multiset.singleton_inj.mp (add_left_cancel (he.symm.trans hf)))
  · simp only [WorkEvent.Balances, WorkEvent.admissions, WorkEvent.retirements, add_zero] at he hf
    exact congrArg WorkEvent.retire (Multiset.singleton_inj.mp (add_left_cancel (he.trans hf.symm)))

private lemma coe_cons_eq_add (id : Ticket) (tail : List Ticket) :
    (id :: tail : Multiset Ticket) = {id} + (tail : Multiset Ticket) := by
  rw [Multiset.singleton_add, Multiset.cons_coe]

private lemma worker_sum_split (ticket : Item → Ticket) (workers : Fin P → Option Item) (w : Fin P) :
    (∑ j : Fin P, workerTickets ticket (workers j)) =
      (∑ j ∈ Finset.univ.erase w, workerTickets ticket (workers j)) + workerTickets ticket (workers w) :=
  (Finset.sum_erase_add _ _ (Finset.mem_univ w)).symm

private lemma worker_sum_update (ticket : Item → Ticket) (workers : Fin P → Option Item) (w : Fin P)
    (v : Option Item) : (∑ j : Fin P, workerTickets ticket (Function.update workers w v j)) =
      (∑ j ∈ Finset.univ.erase w, workerTickets ticket (workers j)) + workerTickets ticket v := by
  rw [worker_sum_split ticket (Function.update workers w v) w, Function.update_self]
  congr 1
  exact Finset.sum_congr rfl fun i hi => by rw [Function.update_of_ne (Finset.ne_of_mem_erase hi)]

/-- Every raw scheduler step has the expected single-ticket balance. In particular,
copying a handoff has no ticket-level effect; delivery consumes the same ticket that
it installs in an idle worker. No ticket freshness or numerical assumptions are used.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-THM-001`. -/
theorem Step.exists_balanced_event (ticket : Item → Ticket) {Q T : ℕ} {s t : State Item P}
    (h : Step Q T s t) : ∃ e : WorkEvent Ticket, e.Balances (s.liveTickets ticket) (t.liveTickets ticket) := by
  cases h with
  | enqueue s item space =>
    refine ⟨.submit (ticket item), ?_⟩
    simp only [WorkEvent.Balances, WorkEvent.admissions, WorkEvent.retirements, State.liveTickets,
      List.map_append, List.map_cons, List.map_nil, ← Multiset.coe_add, Multiset.coe_singleton, add_zero]
    ac_rfl
  | dispatch item ready inFlight workers space =>
    refine ⟨.internal, ?_⟩
    simp only [WorkEvent.Balances, WorkEvent.admissions, WorkEvent.retirements, State.liveTickets,
      List.map_cons, handoffTicket, coe_cons_eq_add, add_zero]
    ac_rfl
  | copy s item before after entry =>
    exact ⟨.internal, by simp [WorkEvent.Balances, WorkEvent.admissions, WorkEvent.retirements,
      State.liveTickets, entry, handoffTicket]⟩
  | deliver s item before after w entry idle =>
    refine ⟨.internal, ?_⟩
    simp only [WorkEvent.Balances, WorkEvent.admissions, WorkEvent.retirements, State.liveTickets,
      entry, List.map_append, List.map_cons, handoffTicket, ← Multiset.coe_add,
      coe_cons_eq_add, add_zero]
    rw [worker_sum_update ticket s.workers w, worker_sum_split ticket s.workers w, idle]
    simp only [workerTickets, add_zero]
    ac_rfl
  | finish s w item busy =>
    refine ⟨.retire (ticket item), ?_⟩
    simp only [WorkEvent.Balances, WorkEvent.admissions, WorkEvent.retirements, State.liveTickets,
      add_zero]
    rw [worker_sum_update ticket s.workers w, worker_sum_split ticket s.workers w, busy]
    simp only [workerTickets, add_zero, add_assoc]

/-! ### B. Freshness-guarded history -/

/-- The scheduler snapshot and its logical history. History is proof data; these
multisets are not claimed to be stored by the runtime or included in the memory bound.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-DEF-006`. -/
structure LedgerState (Item Ticket : Type*) (P : ℕ) where
  scheduler : State Item P
  admitted : Multiset Ticket
  completed : Multiset Ticket

/-- The scheduler starts empty with no admissions or retirements.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-DEF-007`. -/
def initialLedger : LedgerState Item Ticket P := ⟨initial, 0, 0⟩

/-- A genuine scheduler transition with a balanced event, and a freshness guard on
admission. Freshness is checked against the whole admitted history, not just live jobs.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-DEF-008`. -/
inductive LedgerStep (ticket : Item → Ticket) (Q T : ℕ) :
    LedgerState Item Ticket P → LedgerState Item Ticket P → Prop where
  | account (s : LedgerState Item Ticket P) (t : State Item P) (event : WorkEvent Ticket)
      (protocol : Step Q T s.scheduler t)
      (balance : event.Balances (s.scheduler.liveTickets ticket) (t.liveTickets ticket))
      (fresh : Disjoint s.admitted event.admissions) :
      LedgerStep ticket Q T s ⟨t, s.admitted + event.admissions, s.completed + event.retirements⟩

/-- A finite scheduler run that respects ticket freshness and the logical step balance.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-DEF-009`. -/
def LedgerReachable (ticket : Item → Ticket) (Q T : ℕ) (s : LedgerState Item Ticket P) : Prop :=
  Relation.ReflTransGen (LedgerStep ticket Q T) initialLedger s

/-- Forgetting the ticket ledger gives a run of the same bounded scheduler. Hence
its storage invariant applies without adding a storage charge for proof history.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-LEM-001`. -/
lemma LedgerReachable.scheduler_reachable {ticket : Item → Ticket} {Q T : ℕ} {s : LedgerState Item Ticket P}
    (h : LedgerReachable ticket Q T s) : Reachable Q T s.scheduler := by
  unfold LedgerReachable at h
  induction h with
  | refl => exact .refl
  | tail _ hs ih =>
    cases hs with
    | account _ _ protocol _ _ => exact Relation.ReflTransGen.tail ih protocol

/-- Every admitted ticket is represented exactly once, as either live work or a
completed job, along a freshness-guarded execution. This is a safety invariant;
queued or in-flight work is not promised eventual service.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-THM-002`. -/
theorem ledger_invariant {ticket : Item → Ticket} {Q T : ℕ} {s : LedgerState Item Ticket P}
    (h : LedgerReachable ticket Q T s) :
    s.scheduler.liveTickets ticket + s.completed = s.admitted ∧ s.admitted.Nodup := by
  unfold LedgerReachable at h
  induction h with
  | refl => simp [initialLedger, initial, State.liveTickets, workerTickets]
  | @tail s _ _ hs ih =>
    cases hs with
    | account t event _ hbal hfresh =>
      refine ⟨?_, Multiset.nodup_add.mpr ⟨ih.2, ?_, hfresh⟩⟩
      · change t.liveTickets ticket + (s.completed + event.retirements) = s.admitted + event.admissions
        calc
          _ = (t.liveTickets ticket + event.retirements) + s.completed := by ac_rfl
          _ = (s.scheduler.liveTickets ticket + event.admissions) + s.completed := by rw [hbal]
          _ = (s.scheduler.liveTickets ticket + s.completed) + event.admissions := by ac_rfl
          _ = _ := by rw [ih.1]
      · cases event <;> simp [WorkEvent.admissions]

/-- No ticket retires twice, and a completed ticket cannot still be queued, in flight,
or assigned to a worker in any reachable ledger snapshot.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-THM-003`.

This is at-most-once logical retirement, not a guarantee that arbitrary external
execution or side effects occur exactly once. -/
theorem completed_nodup_disjoint_live {ticket : Item → Ticket} {Q T : ℕ} {s : LedgerState Item Ticket P}
    (h : LedgerReachable ticket Q T s) :
    s.completed.Nodup ∧ Disjoint (s.scheduler.liveTickets ticket) s.completed := by
  obtain ⟨hb, hn⟩ := ledger_invariant h
  exact (Multiset.nodup_add.mp (hb ▸ hn)).2

/-- Logical retirements only accumulate under ledger transitions. This is an
invariant of proof history, not a requirement to keep an unbounded output buffer.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-LEM-003`. -/
lemma completed_le_of_continuation {ticket : Item → Ticket} {Q T : ℕ} {s t : LedgerState Item Ticket P}
    (h : Relation.ReflTransGen (LedgerStep ticket Q T) s t) : s.completed ≤ t.completed := by
  induction h with
  | refl => exact le_rfl
  | tail _ hs ih =>
    cases hs with
    | account _ event _ _ _ => exact ih.trans (Multiset.le_add_right _ event.retirements)

/-- Once a ticket has completed in a reachable ledger, no later state of the same
freshness-guarded run can have it live again. The statement does not constrain a
new independent run with a new ledger.

Project Koios declaration ID: `NUMERICS-BPAR-WORK-THM-004`. -/
theorem completed_not_live_after {ticket : Item → Ticket} {Q T : ℕ} {s t : LedgerState Item Ticket P}
    (hs : LedgerReachable ticket Q T s) (ht : Relation.ReflTransGen (LedgerStep ticket Q T) s t)
    {id : Ticket} (hc : id ∈ s.completed) : id ∉ t.scheduler.liveTickets ticket := by
  have hd := (completed_nodup_disjoint_live (Relation.ReflTransGen.trans hs ht)).2
  exact Multiset.disjoint_left.mp hd.symm (Multiset.mem_of_le (completed_le_of_continuation ht) hc)

end ProjectKoios.Numerics.Search.BoundedParallel
