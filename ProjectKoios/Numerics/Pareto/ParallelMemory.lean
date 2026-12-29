/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Numerics.Pareto.MemoryUse
public import ProjectKoios.Numerics.Search.BoundedParallel

/-!
# Peak modeled memory for a bounded parallel cover queue

Charge ready records, all live handoff copies, reserved scratch bundles and certificate
buffering. A transfer entry is not a single record when both copies remain live.

## i. Overview

This Koios specialization combines `Search.BoundedParallel` and `Pareto.MemoryUse`.
The modeled allocation reserves one scratch bundle per worker and one header per
handoff slot. The shared charge covers other fixed storage, including any reserved
ready-queue bookkeeping. Work records use a common per-copy charge; worker-resident
records are included in worker scratch, not charged again as pending. The certificate
count is supplied per observation, with its own cap. Observations are reachable states,
not a native trace or a proof about all chronological snapshots, hidden copies, or
backend memory.

## ii. Key results

- `peakUnits_le_of_boundedParallel`: the pending contribution is capped by `Q + 2 * T`,
  not by `Q + T`, and is separate from reserved worker scratch and buffering.

## iii. Table of contents

- A. Observations and charges
- B. Peak bound
- C. Proof schematic

## iv. References

`BoundedParallel.reachable_queue_record_bounds` and `peakUnits_le_of_cover_limits`.

## C. Proof schematic

```mermaid
flowchart TD
    R[Bounded ready admission] --> Q[Ready records plus both copies in a handoff]
    T[Bounded handoff slots and two-copy phase] --> Q
    Q --> P[Per-observation storage bound]
    H[Reserved handoff headers and other shared charges] --> P
    W[Reserved worker bundles] --> P
    B[Independent certificate buffer cap] --> P
    P --> M[Peak modeled memory]
```
-/

@[expose] public section

namespace ProjectKoios.Numerics.Pareto

open ProjectKoios.Numerics.Search

variable {Item : Type*} {P : ℕ}

/-! ### A. Observations and charges -/

/-- Both live handoff copies count as pending records. Each worker slot has a reserved
scratch bundle, so idle slots are not excluded from the charge.

Project Koios declaration ID: `NUMERICS-BPAR-MEM-DEF-001`. -/
def parallelCoverSlots (observation : BoundedParallel.State Item P × ℕ) : CoverSlot → ℕ
  | .pending => observation.1.pendingRecordCount
  | .workerScratch => P
  | .certificate => observation.2

/-! ### B. Peak bound -/

/-- The guarded ready cap `Q` and in-flight cap `T` imply a peak bound with capacity
for both copies of every handoff, `T` reserved headers, and `P` reserved workers.

Project Koios declaration ID: `NUMERICS-BPAR-MEM-THM-001`.

Prices and the certificate cap are supplied. Native buffers, work generation, and any
copy phase beyond the modeled two-copy transfer need separate correspondence proofs. -/
theorem peakUnits_le_of_boundedParallel (shared header record worker certificate Q T R : ℕ)
    (trace : List (BoundedParallel.State Item P × ℕ))
    (hstate : ∀ observation ∈ trace, BoundedParallel.Reachable Q T observation.1)
    (hcert : ∀ observation ∈ trace, observation.2 ≤ R) :
    (coverMemoryProfile (shared + T * header) record worker certificate).peakUnits
      (trace.map parallelCoverSlots) ≤
      shared + T * header + (Q + 2 * T) * record + P * worker + R * certificate := by
  apply peakUnits_le_of_cover_limits
  · intro slots hs
    obtain ⟨obs, hobs, rfl⟩ := List.mem_map.mp hs
    exact (BoundedParallel.reachable_queue_record_bounds (hstate obs hobs)).2.2
  · intro slots hs
    obtain ⟨_, _, rfl⟩ := List.mem_map.mp hs
    exact le_rfl
  · intro slots hs
    obtain ⟨obs, hobs, rfl⟩ := List.mem_map.mp hs
    exact hcert obs hobs

end ProjectKoios.Numerics.Pareto
