import ProjectKoios.Numerics.Pareto.Certification
import ProjectKoios.BandGauge.Projection.ParetoLeakageExample

open ProjectKoios.Numerics.Search ProjectKoios.Numerics.Search.CoverRefinement
open ProjectKoios.Numerics.Pareto ProjectKoios.BandGauge.Projection.ParetoLeakageExample

private noncomputable def feasible : Set ℝ := {x | actionLossSq 10 x ≤ 5 / 8}
private noncomputable def region : Set ℝ := Set.Icc (1 / 4) (3 / 4)

private lemma radius_value : actionCapRadius (5 / 8) = 1 / 4 := by
  unfold actionCapRadius actionFloorSq
  rw [show ((5 / 8 : ℝ) - 1 / 2) / 2 = (1 / 4 : ℝ) ^ 2 by norm_num,
    Real.sqrt_sq_eq_abs, abs_of_nonneg (by norm_num)]

private lemma feasible_eq : feasible = region := by
  change actionAdmissibleAmplitudes 10 (5 / 8) = region
  rw [actionAdmissibleAmplitudes_eq_Icc 10 (by decide) (by norm_num [actionFloorSq]), radius_value]
  norm_num [actionCenter, region]

private lemma spectral_lipschitz : LipschitzWith 1 (spectralLoss 10) := by
  have h : spectralLoss 10 = fun x : ℝ => dist x 1 := by
    funext x
    rw [spectralLoss_eq 10 (by decide), Real.dist_eq]
  rw [h]
  exact LipschitzWith.dist_left 1

-- Deliberately overestimate the center value by 1/20. The raw lower formula is
-- 1/4 after the evaluation and variation allowances; report the weaker 6/25.
private noncomputable def enclosure : LipschitzRegionBound (spectralLoss 10) feasible region (6 / 25) where
  domain := Set.univ
  center := 0
  radius := 3 / 4
  lipschitzConstant := 1
  estimate := 21 / 20
  error := 1 / 20
  lipschitz := spectral_lipschitz.lipschitzOnWith
  center_mem := Set.mem_univ _
  covers := by
    intro x hx
    have h : 1 / 4 ≤ x ∧ x ≤ 3 / 4 := hx.2
    refine ⟨Set.mem_univ _, Metric.mem_closedBall.mpr ?_⟩
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (by linarith [h.1])]
    exact h.2
  evaluation_error := by norm_num [spectralLoss_eq 10 (by decide)]
  outward := by norm_num

-- A center outside the operator cap is usable in the larger Lipschitz domain.
example : (0 : ℝ) ∉ feasible ∧
    (6 / 25 : ℝ) ∈ lowerBounds (spectralLoss 10 '' (feasible ∩ region)) := by
  refine ⟨?_, enclosure.sound⟩
  rw [feasible_eq]
  norm_num [region, Set.mem_Icc]

-- Omitting the error term would report 3/10, which is not a valid lower bound.
example : (3 / 10 : ℝ) ∉ lowerBounds (spectralLoss 10 '' (feasible ∩ region)) := by
  intro h
  have hr : (3 / 4 : ℝ) ∈ region := by norm_num [region, Set.mem_Icc]
  have hf : (3 / 4 : ℝ) ∈ feasible := feasible_eq.symm ▸ hr
  have hbad := h (Set.mem_image_of_mem (spectralLoss 10) ⟨hf, hr⟩)
  norm_num [spectralLoss_eq 10 (by decide)] at hbad

-- A smaller claimed radius misses a feasible point and cannot justify the bound.
example : ¬ feasible ∩ region ⊆ Metric.closedBall (0 : ℝ) (1 / 2) := by
  intro h
  have hr : (3 / 4 : ℝ) ∈ region := by norm_num [region, Set.mem_Icc]
  have hf : (3 / 4 : ℝ) ∈ feasible := feasible_eq.symm ▸ hr
  have hmiss := Metric.mem_closedBall.mp (h ⟨hf, hr⟩)
  norm_num [Real.dist_eq] at hmiss

-- The available lower and incumbent upper enclosures do not justify a 1/100 gap.
example : ¬ (13 / 50 : ℝ) ≤ 6 / 25 + 1 / 100 := by norm_num

-- One certified prune closes the whole one-parameter example at retained rank ten.
-- The estimate error, downward lower rounding, and incumbent upper bound all appear.
example : actionLossSq 10 (3 / 4) ≤ 5 / 8 ∧
    ∀ x, actionLossSq 10 x ≤ 5 / 8 → spectralLoss 10 (3 / 4) ≤ spectralLoss 10 x + 1 / 50 := by
  let start : State ℝ := ⟨[region], 3 / 4⟩
  let done : State ℝ := ⟨[], 3 / 4⟩
  have hinc : actionLossSq 10 start.incumbent ≤ 5 / 8 := by
    norm_num [start, actionLossSq_eq 10 (by decide)]
  have hcover : feasible ⊆ coveredBy start.frontier := by
    rw [feasible_eq]
    intro x hx
    exact ⟨region, List.mem_cons_self, hx⟩
  have hprune : Step feasible (spectralLoss 10) (fun v => v + 1 / 50) start done :=
    fixedCap_prune_of_lipschitz (actionLossSq 10) (spectralLoss 10) (5 / 8) (1 / 50)
      [] region [] (3 / 4) enclosure
      (by norm_num [spectralLoss_eq 10 (by decide)] : spectralLoss 10 (3 / 4) ≤ 13 / 50)
      (by norm_num)
  exact fixedCap_cover_certificate_sound (actionLossSq 10) (spectralLoss 10) (5 / 8) (1 / 50) start done
    hinc hcover (.tail .refl hprune) rfl
