/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Numerics.Pareto.MemoryUse
public import ProjectKoios.Numerics.Search.DepthFirst

/-!
# Memory bound for sequential depth-first cover search

Use the guarded depth-first transitions to discharge the pending-record and stack-depth
bounds rather than assuming a pending-queue limit.

## i. Overview

This Koios numerical-resource specialization combines `Search.DepthFirst` reachability
with `Pareto.MemoryUse`. It models a reserved stack of `D` frame headers and one reserved
worker bundle. Deferred regions carry separate charges; the current item belongs to the
worker bundle, not the pending records. Only the certificate buffer cap remains a
separate live-count assumption. Each observation supplies a reachable state and a
certificate count; the theorem does not verify the chronological order of observations.
A native implementation needs a refinement that accounts for child-generation workspace,
transient allocations and copies, as well as the actual record and header sizes. Logical
lists are not asserted to be the native layout.

## ii. Key results

- `peakUnits_le_of_depthFirst`: bounded descent and branching give a linear stack-depth
  bound, a depth-times-branching deferred-record bound, and a separate certificate term.

## iii. Table of contents

- A. Observations and storage charges
- B. Bound from reachability
- C. Proof schematic

## iv. References

`DepthFirst.reachable_depth_deferred_le` and `peakUnits_le_of_cover_limits`.

## C. Proof schematic

```mermaid
flowchart TD
    T[Guarded reachable depth-first state] --> Q[Bound on deferred sibling records]
    T --> D[Depth fits the reserved frame headers]
    W[One reserved worker bundle includes current item] --> P[Total charge bound]
    C[Independent certificate buffer cap] --> P
    Q --> P
    D --> P
    P --> M[Peak bound over supplied observations]
```
-/

@[expose] public section

namespace ProjectKoios.Numerics.Pareto

open ProjectKoios.Numerics.Search

variable {Item : Type*}

/-! ### A. Observations and storage charges -/

/-- Charge deferred records separately from the one reserved worker bundle. The second
observation component counts all charged certificate records. Frame headers are reserved
in the shared charge by the consumer, not reclassified as deferred items.

Project Koios declaration ID: `NUMERICS-DFS-MEM-DEF-001`. -/
def depthFirstCoverSlots (observation : DepthFirst.State Item × ℕ) : CoverSlot → ℕ
  | .pending => observation.1.deferredCount
  | .workerScratch => 1
  | .certificate => observation.2

/-! ### B. Bound from reachability -/

/-- With `D` reserved frame headers and one reserved worker bundle, every observation
of the guarded depth-first model fits the stated bound. The current item is charged
in the worker bundle. `B` counts all children of an expanded item, so only `B - 1`
can be deferred at each frame.

Project Koios declaration ID: `NUMERICS-DFS-MEM-THM-001`.

The input trace must consist of reachable modeled states and respect the separately
supplied certificate cap. This is not an allocator, performance or coverage guarantee. -/
theorem peakUnits_le_of_depthFirst (shared frame pending worker certificate D B R : ℕ)
    (root : Item) (trace : List (DepthFirst.State Item × ℕ))
    (hstate : ∀ observation ∈ trace, DepthFirst.Reachable D B root observation.1)
    (hcert : ∀ observation ∈ trace, observation.2 ≤ R) :
    (coverMemoryProfile (shared + D * frame) pending worker certificate).peakUnits
      (trace.map depthFirstCoverSlots) ≤
      shared + D * frame + D * (B - 1) * pending + worker + R * certificate := by
  have hqueue : ∀ slots ∈ trace.map depthFirstCoverSlots, slots .pending ≤ D * (B - 1) := by
    intro slots hs
    obtain ⟨obs, hobs, rfl⟩ := List.mem_map.mp hs
    exact (DepthFirst.reachable_depth_deferred_le (hstate obs hobs)).2
  have hworker : ∀ slots ∈ trace.map depthFirstCoverSlots, slots .workerScratch ≤ 1 := by
    intro slots hs
    obtain ⟨obs, _, rfl⟩ := List.mem_map.mp hs
    exact le_rfl
  have hbuffer : ∀ slots ∈ trace.map depthFirstCoverSlots, slots .certificate ≤ R := by
    intro slots hs
    obtain ⟨obs, hobs, rfl⟩ := List.mem_map.mp hs
    exact hcert obs hobs
  simpa only [Nat.one_mul] using peakUnits_le_of_cover_limits
    (shared + D * frame) pending worker certificate (trace.map depthFirstCoverSlots)
    (D * (B - 1)) 1 R hqueue hworker hbuffer

end ProjectKoios.Numerics.Pareto
