/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.List.MinMax

/-!
# Peak modeled memory over a resource trace

Count live storage within an observation, then take the maximum over observations.

## i. Overview

This is a Koios numerical-resource accounting model, not a scheduler or a new arithmetic
carrier. It uses Mathlib natural-number sums and finite list maxima; its concrete consumer
is `ProjectKoios.Numerics.Pareto.MemoryUse`. A fixed profile charges shared storage once
per observation and a uniform cost per live slot in each supplied class. A trace producer
must count simultaneous lifetimes, including intermediate states where allocation may peak.
The model makes no inference about native heaps, process RSS, allocation overhead, or slot
sizes not included in the supplied charges. All charges use one common unit.

## ii. Key results

- `MemoryProfile.peakUnits_le_iff`: a peak cap holds exactly when every observation fits it.
- `MemoryProfile.peakUnits_le_of_slot_bounds`: per-class scheduler limits imply a weighted
  peak bound even when the individual class peaks do not coincide.

## iii. Table of contents

- A. Resource charges and trace peak
- B. Limits on modeled memory
- C. Proof schematic

## iv. References

Mathlib `Finset.sum_le_sum`, `List.max_le_of_forall_le`, and `List.le_max_of_le'`.

## C. Proof schematic

```mermaid
flowchart TD
    C[Fixed shared charge and per-class slot charges] --> T[Total live charge per observation]
    S[Simultaneously live slot counts] --> T
    T --> P[Maximum total charge over observations]
    B[Per-class caps from a strategy] --> M[Monotonicity of the weighted total]
    T --> M
    M --> U[Uniform upper bound on the trace peak]
    P --> U
```
-/

@[expose] public section

namespace ProjectKoios.Numerics.Resources

/-- Storage charges for a resource model, using one unit throughout.

Project Koios declaration ID: `NUMERICS-MEMORY-DEF-001`.

Shared storage is charged once; each live slot is charged separately within its class.
Include padding or workspace in the profile only when its size has been justified. -/
structure MemoryProfile (Slot : Type*) where
  sharedUnits : ℕ
  unitsPerSlot : Slot → ℕ

namespace MemoryProfile

variable {Slot : Type*} [Fintype Slot]

/-! ### A. Resource charges and trace peak -/

/-- Total modeled storage at one observation, using simultaneously live counts.

Project Koios declaration ID: `NUMERICS-MEMORY-DEF-002`. -/
def liveUnits (m : MemoryProfile Slot) (slots : Slot → ℕ) : ℕ :=
  m.sharedUnits + ∑ i, slots i * m.unitsPerSlot i

/-- Largest modeled total among the supplied observations. An empty trace has peak zero
because it contains no observation at which to charge anything.

Project Koios declaration ID: `NUMERICS-MEMORY-DEF-003`.

The sum is taken before the maximum: peaks of disjoint lifetimes need not coincide. -/
def peakUnits (m : MemoryProfile Slot) (trace : List (Slot → ℕ)) : ℕ :=
  (trace.map m.liveUnits).foldr max 0

/-! ### B. Limits on modeled memory -/

/-- Increasing counts componentwise cannot decrease the charge of a snapshot.

Project Koios declaration ID: `NUMERICS-MEMORY-LEM-001`. -/
lemma liveUnits_mono (m : MemoryProfile Slot) {slots caps : Slot → ℕ}
    (h : ∀ i, slots i ≤ caps i) : m.liveUnits slots ≤ m.liveUnits caps := by
  unfold liveUnits
  exact Nat.add_le_add_left (Finset.sum_le_sum fun i _ => Nat.mul_le_mul_right _ (h i)) _

/-- A trace cap holds if and only if every included observation fits the cap.

Project Koios declaration ID: `NUMERICS-MEMORY-LEM-002`.

This equivalence cannot establish completeness of the supplied observations. -/
lemma peakUnits_le_iff (m : MemoryProfile Slot) (trace : List (Slot → ℕ)) (bound : ℕ) :
    m.peakUnits trace ≤ bound ↔ ∀ slots ∈ trace, m.liveUnits slots ≤ bound := by
  constructor
  · intro h slots hs
    exact (List.le_max_of_le' 0 (List.mem_map_of_mem hs) le_rfl).trans h
  · intro h
    apply List.max_le_of_forall_le (trace.map m.liveUnits) bound
    intro units hu
    obtain ⟨slots, hs, rfl⟩ := List.mem_map.mp hu
    exact h slots hs

/-- Any valid coordinatewise limit on live counts bounds the total peak by the charge
of the limit vector. Distinct schedules may supply different limits for identical work.

Project Koios declaration ID: `NUMERICS-MEMORY-THM-001`.

The result is an upper bound, not an equality: the class limits might not be reached
or might be reached at different times. -/
theorem peakUnits_le_of_slot_bounds (m : MemoryProfile Slot) (trace : List (Slot → ℕ))
    (caps : Slot → ℕ) (h : ∀ slots ∈ trace, ∀ i, slots i ≤ caps i) :
    m.peakUnits trace ≤ m.liveUnits caps :=
  (m.peakUnits_le_iff trace _).2 fun slots hs => m.liveUnits_mono (h slots hs)

end MemoryProfile
end ProjectKoios.Numerics.Resources
