import ProjectKoios.Numerics.Pareto.Certification
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith

open ProjectKoios.Numerics.Search.CoverRefinement ProjectKoios.Numerics.Pareto

private noncomputable def operatorLoss (x : ℝ) : ℝ := |x - 1 / 2|
private def spectralLoss (x : ℝ) : ℝ := x
private noncomputable def feasible : Set ℝ := {x | operatorLoss x ≤ 1 / 2}
private def rootRegion : Set ℝ := Set.Icc 0 1
private noncomputable def low : Set ℝ := Set.Icc 0 (1 / 2)
private noncomputable def high : Set ℝ := Set.Icc (1 / 2) 1
private noncomputable def start : State ℝ := ⟨[rootRegion], 3 / 4⟩
private noncomputable def closed : State ℝ := ⟨[], 1 / 4⟩

private lemma feasible_iff (x : ℝ) : x ∈ feasible ↔ 0 ≤ x ∧ x ≤ 1 := by
  change |x - 1 / 2| ≤ 1 / 2 ↔ _
  rw [abs_le]
  exact ⟨fun h => ⟨by linarith [h.1], by linarith [h.2]⟩,
    fun h => ⟨by linarith [h.1], by linarith [h.2]⟩⟩

private lemma start_feasible : operatorLoss start.incumbent ≤ 1 / 2 :=
  (feasible_iff _).2 (by norm_num [start])

private lemma full_cover : feasible ⊆ coveredBy start.frontier := by
  intro x hx
  exact ⟨rootRegion, List.mem_cons_self, (feasible_iff x).1 hx⟩

private lemma split_covers : feasible ∩ rootRegion ⊆ coveredBy [low, high] := by
  intro x hx
  obtain ⟨h₀, h₁⟩ := (feasible_iff x).1 hx.1
  by_cases h : x ≤ 1 / 2
  · exact ⟨low, List.mem_cons_self, h₀, h⟩
  · exact ⟨high, List.mem_cons_of_mem _ List.mem_cons_self, le_of_not_ge h, h₁⟩

private lemma finished_run : Relation.ReflTransGen
    (Step feasible spectralLoss (fun v => v + 1 / 4)) start closed := by
  have h₁ : Relation.ReflTransGen (Step feasible spectralLoss (fun v => v + 1 / 4))
      start ⟨[low, high], 3 / 4⟩ := .tail .refl (.split [] rootRegion [] [low, high] _ split_covers)
  have h₂ : Relation.ReflTransGen (Step feasible spectralLoss (fun v => v + 1 / 4))
      start ⟨[high, low], 3 / 4⟩ := .tail h₁ (.reorder _ _ _ (.swap high low []))
  have hhigh : (1 / 2 : ℝ) ∈ lowerBounds (spectralLoss '' (feasible ∩ high)) := by
    intro v hv
    obtain ⟨x, hx, rfl⟩ := hv
    exact hx.2.1
  have h₃ : Relation.ReflTransGen (Step feasible spectralLoss (fun v => v + 1 / 4))
      start ⟨[low], 3 / 4⟩ := .tail h₂ (.prune [] high [low] _ _ hhigh (by norm_num [spectralLoss]))
  have h₄ : Relation.ReflTransGen (Step feasible spectralLoss (fun v => v + 1 / 4))
      start ⟨[low], 1 / 4⟩ := .tail h₃
    (.improve _ _ _ ((feasible_iff _).2 (by norm_num)) (by norm_num [spectralLoss]))
  have hlow : (0 : ℝ) ∈ lowerBounds (spectralLoss '' (feasible ∩ low)) := by
    intro v hv
    obtain ⟨x, hx, rfl⟩ := hv
    exact hx.2.1
  exact .tail h₄ (.prune [] low [] _ _ hlow (by norm_num [spectralLoss]))

-- Overlapping children are valid: the boundary is in both, and neither is required
-- to be a unique owner of the point.
example : (1 / 2 : ℝ) ∈ low ∧ (1 / 2 : ℝ) ∈ high := by
  constructor <;> norm_num [low, high, Set.mem_Icc]

-- A previous prune remains justified after an improved feasible candidate is accepted.
example : operatorLoss closed.incumbent ≤ 1 / 2 ∧
    ∀ x ∈ feasible, spectralLoss closed.incumbent ≤ spectralLoss x + 1 / 4 :=
  fixedCap_cover_certificate_sound operatorLoss spectralLoss (1 / 2) (1 / 4) start closed
    start_feasible full_cover finished_run rfl

-- No proof-carrying run can leave the unchanged incumbent while dropping the low region.
example : ¬ Relation.ReflTransGen (Step feasible spectralLoss (fun v => v + 1 / 4))
    start ⟨[high], 3 / 4⟩ := by
  intro h
  have ha : Monotone (fun v : ℝ => v + 1 / 4) := fun _ _ hle => add_le_add hle le_rfl
  have hinv := State.sound_of_reachable ha start_feasible full_cover h
  rcases hinv.2 0 ((feasible_iff 0).2 (by norm_num)) with hcov | hgap
  · have hz : (0 : ℝ) ∈ high := by simpa [coveredBy_cons] using hcov
    norm_num [high, Set.mem_Icc] at hz
  · norm_num [spectralLoss] at hgap

-- The same output cannot be certified at zero tolerance: the feasible point zero
-- is strictly better than the returned incumbent.
example : ¬ Relation.ReflTransGen (Step feasible spectralLoss (fun v => v + 0)) start closed := by
  intro h
  have hg := (fixedCap_cover_certificate_sound operatorLoss spectralLoss (1 / 2) 0 start closed
    start_feasible full_cover h rfl).2 0 ((feasible_iff 0).2 (by norm_num))
  norm_num [closed, spectralLoss] at hg
