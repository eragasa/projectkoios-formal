import ProjectKoios.Numerics.Pareto.DepthFirstMemory

open ProjectKoios.Numerics.Pareto ProjectKoios.Numerics.Search.DepthFirst

private def full : State ℕ := ⟨some 4, [[5, 6], [2, 3]]⟩

private lemma full_reachable : Reachable 2 3 0 full := by
  have h₀ : Reachable 2 3 (0 : ℕ) (initial 0) := .refl
  have h₁ : Reachable 2 3 0 ⟨some 1, [[2, 3]]⟩ :=
    Relation.ReflTransGen.tail h₀ (.descend 0 1 [2, 3] [] (by decide) (by decide))
  exact Relation.ReflTransGen.tail h₁ (.descend 1 4 [5, 6] [[2, 3]] (by decide) (by decide))

-- The deferred-record bound is attained by two descents with three children each.
example : Reachable 2 3 0 full ∧ full.ancestors.length = 2 ∧ full.deferredCount = 4 :=
  ⟨full_reachable, rfl, rfl⟩

-- Finish, resume the nearest sibling, exhaust that frame, then pop it.
example : Reachable 2 3 (0 : ℕ) ⟨none, [[2, 3]]⟩ := by
  have h₀ : Reachable 2 3 0 ⟨none, [[5, 6], [2, 3]]⟩ :=
    Relation.ReflTransGen.tail full_reachable (.finish 4 [[5, 6], [2, 3]])
  have h₁ : Reachable 2 3 0 ⟨some 5, [[6], [2, 3]]⟩ :=
    Relation.ReflTransGen.tail h₀ (.resume 5 [6] [[2, 3]])
  have h₂ : Reachable 2 3 0 ⟨none, [[6], [2, 3]]⟩ :=
    Relation.ReflTransGen.tail h₁ (.finish 5 [[6], [2, 3]])
  have h₃ : Reachable 2 3 0 ⟨some 6, [[], [2, 3]]⟩ :=
    Relation.ReflTransGen.tail h₂ (.resume 6 [] [[2, 3]])
  have h₄ : Reachable 2 3 0 ⟨none, [[], [2, 3]]⟩ :=
    Relation.ReflTransGen.tail h₃ (.finish 6 [[], [2, 3]])
  exact Relation.ReflTransGen.tail h₄ (.pop [[2, 3]])

-- An otherwise plausible descent cannot push another frame at the depth limit.
example : ¬ Step 2 3 full ⟨some 7, [[], [5, 6], [2, 3]]⟩ := by
  intro h
  have hs := reachable_depth_deferred_le (Relation.ReflTransGen.tail full_reachable h)
  exact (by decide : ¬ 3 ≤ 2) hs.1

-- One child at a time uses no deferred records, even though frames can be occupied.
example {s : State ℕ} (h : Reachable 9 1 0 s) : s.deferredCount = 0 :=
  Nat.eq_zero_of_le_zero (reachable_depth_deferred_le h).2

-- The modeled peak charges both reserved headers, all four pending records,
-- one worker bundle and two records in the certificate buffer.
example : (coverMemoryProfile (10 + 2 * 5) 3 20 2).peakUnits
    ([(full, 2)].map depthFirstCoverSlots) = 56 := by
  apply Nat.le_antisymm
  · apply peakUnits_le_of_depthFirst 10 5 3 20 2 2 3 2 0 [(full, 2)]
    · intro obs hobs
      rcases List.mem_singleton.mp hobs with rfl
      exact full_reachable
    · intro obs hobs
      rcases List.mem_singleton.mp hobs with rfl
      exact le_rfl
  · decide
