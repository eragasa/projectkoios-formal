/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Numerics.Resources.PeakMemory

/-!
# Modeled storage for Pareto cover search

A memory bound combines independently justified limits on pending work, live worker
storage, and buffered certificate records.

## i. Overview

This is a local Koios specialization of `Numerics.Resources.PeakMemory`, using Mathlib
finite sums. It does not implement a cover search or scheduling policy. Shared charges
may include the immutable input, model design and other fixed storage. Every pending
copy of a work record is counted, wherever it is queued. Worker counts are counts of
*live scratch bundles*, not scheduled CPU cores: a paused worker may still own memory.
A buffered record includes any stored or in-flight copy charged by the storage model.
A concrete execution needs a trace refinement that accounts for transfers, allocations,
allocator overhead and any backend workspace before logical charges imply a byte bound.

## ii. Key results

- `peakUnits_le_of_cover_limits`: independent pending, scratch and buffer limits give
  a bound on the modeled total peak.
- `no_peak_cap_from_worker_limit`: a worker limit alone cannot bound a positively
  charged pending queue in this resource model.

## iii. Table of contents

- A. Cover-search resource classes
- B. Strategy limits and missing-limit witness
- C. Proof schematic

## iv. References

`MemoryProfile.peakUnits_le_of_slot_bounds` for the reusable upper bound;
`MemoryProfile.peakUnits_le_iff` for the single-observation counterexample.

## C. Proof schematic

```mermaid
flowchart TD
    Q[Limit on pending work copies] --> L[Componentwise limits on live slots]
    W[Limit on allocated scratch bundles] --> L
    B[Limit on retained and in-flight certificate records] --> L
    L --> M[Charge each limit and add shared storage]
    M --> P[Upper bound on peak modeled memory]
    U[Fixed worker limit without a pending limit] --> X[One admissible observation with arbitrarily large pending count]
    X --> N[No uniform peak bound follows]
    H[Positive charge for a pending record] --> N
```
-/

@[expose] public section

namespace ProjectKoios.Numerics.Pareto

open ProjectKoios.Numerics.Resources

/-! ### A. Cover-search resource classes -/

/-- The separately charged live classes of a modeled cover search. The count of
worker scratch bundles need not equal the number of currently running workers.

Project Koios declaration ID: `NUMERICS-PARETO-MEM-DEF-001`. -/
inductive CoverSlot where
  | pending
  | workerScratch
  | certificate
  deriving DecidableEq

instance : Fintype CoverSlot where
  elems := {.pending, .workerScratch, .certificate}
  complete i := by cases i <;> simp

/-- Assign uniform per-slot charges for all three classes and one shared charge.
Actual layout, scratch-size and certificate-record bounds must be supplied separately.

Project Koios declaration ID: `NUMERICS-PARETO-MEM-DEF-002`. -/
def coverMemoryProfile (shared pending worker certificate : ℕ) : MemoryProfile CoverSlot where
  sharedUnits := shared
  unitsPerSlot
    | .pending => pending
    | .workerScratch => worker
    | .certificate => certificate

/-- Expanding the finite charge sum separates the queue, worker and certificate terms.

Project Koios declaration ID: `NUMERICS-PARETO-MEM-LEM-001`. -/
lemma coverMemoryProfile_liveUnits (shared pending worker certificate : ℕ) (slots : CoverSlot → ℕ) :
    (coverMemoryProfile shared pending worker certificate).liveUnits slots =
      shared + slots .pending * pending + slots .workerScratch * worker +
        slots .certificate * certificate := by
  have hall : (Finset.univ : Finset CoverSlot) = {.pending, .workerScratch, .certificate} := rfl
  rw [MemoryProfile.liveUnits, hall]
  simp [coverMemoryProfile, Nat.add_assoc]

/-! ### B. Strategy limits and missing-limit witness -/

/-- Any strategy satisfying the three live-count limits has the stated memory bound.
The limits do not require a particular traversal order or coinciding peaks.

Project Koios declaration ID: `NUMERICS-PARETO-MEM-THM-001`.

This is a bound on modeled observations, not a proof that a particular implementation
preserves these limits or reports all allocations. -/
theorem peakUnits_le_of_cover_limits (shared pending worker certificate : ℕ)
    (trace : List (CoverSlot → ℕ)) (Q P R : ℕ)
    (hQ : ∀ slots ∈ trace, slots .pending ≤ Q)
    (hP : ∀ slots ∈ trace, slots .workerScratch ≤ P)
    (hR : ∀ slots ∈ trace, slots .certificate ≤ R) :
    (coverMemoryProfile shared pending worker certificate).peakUnits trace ≤
      shared + Q * pending + P * worker + R * certificate := by
  let caps : CoverSlot → ℕ
    | .pending => Q
    | .workerScratch => P
    | .certificate => R
  have h := (coverMemoryProfile shared pending worker certificate).peakUnits_le_of_slot_bounds
    trace caps (fun slots hs i => by
      cases i
      · exact hQ slots hs
      · exact hP slots hs
      · exact hR slots hs)
  simpa only [coverMemoryProfile_liveUnits, caps] using h

/-- A worker-scratch cap does not alone bound modeled peak memory when pending work
records carry positive charge. This quantifies over supplied resource traces, not
traces reachable in any particular scheduler.

Project Koios declaration ID: `NUMERICS-PARETO-MEM-THM-002`. -/
theorem no_peak_cap_from_worker_limit (shared pending worker certificate P : ℕ) (hp : 0 < pending) :
    ¬ ∃ bound : ℕ, ∀ trace : List (CoverSlot → ℕ),
      (∀ slots ∈ trace, slots .workerScratch ≤ P) →
      (coverMemoryProfile shared pending worker certificate).peakUnits trace ≤ bound := by
  rintro ⟨bound, hbound⟩
  let slots : CoverSlot → ℕ
    | .pending => bound + 1
    | .workerScratch => 0
    | .certificate => 0
  have hworker : ∀ s ∈ [slots], s .workerScratch ≤ P := by
    intro s hs
    rcases List.mem_singleton.mp hs with rfl
    exact Nat.zero_le _
  have h := ((coverMemoryProfile shared pending worker certificate).peakUnits_le_iff [slots] bound).1
    (hbound [slots] hworker) slots (by simp)
  simp only [coverMemoryProfile_liveUnits, slots, Nat.zero_mul, Nat.add_zero] at h
  have hqueue : bound + 1 ≤ (bound + 1) * pending := Nat.le_mul_of_pos_right _ hp
  omega

end ProjectKoios.Numerics.Pareto
