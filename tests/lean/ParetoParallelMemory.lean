import ProjectKoios.Numerics.Pareto.ParallelMemory

open ProjectKoios.Numerics.Pareto ProjectKoios.Numerics.Search.BoundedParallel

private def beforeCopy : State ℕ 1 := ⟨[2], [.source 1], fun _ => none⟩
private def overlap : State ℕ 1 := ⟨[2], [.copied 1], fun _ => none⟩
private def afterDelivery : State ℕ 1 :=
  { overlap with inFlight := [], workers := Function.update overlap.workers 0 (some 1) }

private lemma beforeCopy_reachable : Reachable 1 1 beforeCopy := by
  have h₀ : Reachable 1 1 (initial : State ℕ 1) := .refl
  have h₁ : Reachable 1 1 (⟨[1], [], fun _ => none⟩ : State ℕ 1) :=
    Relation.ReflTransGen.tail h₀ (.enqueue initial 1 (by decide))
  have h₂ : Reachable 1 1 (⟨[], [.source 1], fun _ => none⟩ : State ℕ 1) :=
    Relation.ReflTransGen.tail h₁ (.dispatch 1 [] [] _ (by decide))
  exact Relation.ReflTransGen.tail h₂ (.enqueue _ 2 (by decide))

private lemma overlap_reachable : Reachable 1 1 overlap :=
  Relation.ReflTransGen.tail beforeCopy_reachable (.copy beforeCopy 1 [] [] rfl)

private lemma delivery_reachable : Reachable 1 1 afterDelivery :=
  Relation.ReflTransGen.tail overlap_reachable (.deliver overlap 1 [] [] 0 rfl rfl)

-- Copy changes memory without changing the number of logical handoff entries.
example : Reachable 1 1 overlap ∧ beforeCopy.inFlight.length = overlap.inFlight.length ∧
    beforeCopy.pendingRecordCount = 2 ∧ overlap.pendingRecordCount = 3 :=
  ⟨overlap_reachable, rfl, rfl, rfl⟩

-- Delivering absorbs the item into the reserved worker rather than charging it twice.
example : Reachable 1 1 afterDelivery ∧ afterDelivery.workers 0 = some 1 ∧
    afterDelivery.pendingRecordCount = 1 :=
  ⟨delivery_reachable, by simp [afterDelivery], rfl⟩

-- Worker 0 can retain its work while another handoff delivers to worker 1.
example : ∃ s : State ℕ 2, Reachable 1 1 s ∧ s.workers 0 = some 1 ∧ s.workers 1 = some 2 := by
  let idle : Fin 2 → Option ℕ := fun _ => none
  let w₀ := Function.update idle (0 : Fin 2) (some 1)
  have h₀ : Reachable 1 1 (initial : State ℕ 2) := .refl
  have h₁ : Reachable 1 1 (⟨[1], [], idle⟩ : State ℕ 2) :=
    Relation.ReflTransGen.tail h₀ (.enqueue initial 1 (by decide))
  have h₂ : Reachable 1 1 (⟨[], [.source 1], idle⟩ : State ℕ 2) :=
    Relation.ReflTransGen.tail h₁ (.dispatch 1 [] [] idle (by decide))
  have h₃ : Reachable 1 1 (⟨[], [.copied 1], idle⟩ : State ℕ 2) :=
    Relation.ReflTransGen.tail h₂ (.copy _ 1 [] [] rfl)
  have h₄ : Reachable 1 1 (⟨[], [], w₀⟩ : State ℕ 2) :=
    Relation.ReflTransGen.tail h₃ (.deliver _ 1 [] [] 0 rfl rfl)
  have h₅ : Reachable 1 1 (⟨[2], [], w₀⟩ : State ℕ 2) :=
    Relation.ReflTransGen.tail h₄ (.enqueue _ 2 (by decide))
  have h₆ : Reachable 1 1 (⟨[], [.source 2], w₀⟩ : State ℕ 2) :=
    Relation.ReflTransGen.tail h₅ (.dispatch 2 [] [] w₀ (by decide))
  have h₇ : Reachable 1 1 (⟨[], [.copied 2], w₀⟩ : State ℕ 2) :=
    Relation.ReflTransGen.tail h₆ (.copy _ 2 [] [] rfl)
  let s : State ℕ 2 := ⟨[], [], Function.update w₀ 1 (some 2)⟩
  exact ⟨s, Relation.ReflTransGen.tail h₇ (.deliver _ 2 [] [] 1 rfl (by decide)),
    by decide, by decide⟩

-- Someone with a full handoff table cannot dispatch the next ready item into it.
example : ¬ Step 1 1 overlap (⟨[], [.source 2, .copied 1], fun _ => none⟩ : State ℕ 1) := by
  intro step
  have h := reachable_queue_record_bounds (Relation.ReflTransGen.tail overlap_reachable step)
  exact (by decide : ¬ 2 ≤ 1) h.2.1

-- In this reachable trace, the largest total occurs while both transfer copies are live.
private def observations : List (State ℕ 1 × ℕ) := [(beforeCopy, 2), (overlap, 2), (afterDelivery, 2)]

example : (coverMemoryProfile (10 + 1 * 5) 3 20 2).peakUnits
    (observations.map parallelCoverSlots) = 48 := by
  apply Nat.le_antisymm
  · apply peakUnits_le_of_boundedParallel 10 5 3 20 2 1 1 2 observations
    · intro obs hobs
      simp only [observations, List.mem_cons, List.not_mem_nil, or_false] at hobs
      rcases hobs with rfl | rfl | rfl
      · exact beforeCopy_reachable
      · exact overlap_reachable
      · exact delivery_reachable
    · intro obs hobs
      simp only [observations, List.mem_cons, List.not_mem_nil, or_false] at hobs
      rcases hobs with rfl | rfl | rfl <;> decide
  · decide

-- Keeping just one copy per handoff when budgeting this trace would claim 45 units.
example : ¬ (coverMemoryProfile (10 + 1 * 5) 3 20 2).peakUnits
    (observations.map parallelCoverSlots) ≤ 45 := by decide
