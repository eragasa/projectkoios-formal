import ProjectKoios.BandGauge.Projection.ParetoLeakageExample

open ProjectKoios.BandGauge.Decision ProjectKoios.BandGauge.Projection.ParetoLeakageExample

-- Ten retained levels: the two endpoint fits optimize different losses.
example : actionLossSq 10 (1 / 2) = 1 / 2 ∧ spectralLoss 10 (1 / 2) = 1 / 2 ∧
    actionLossSq 10 1 = 1 ∧ spectralLoss 10 1 = 0 := by
  rw [actionLossSq_eq 10 (by decide), spectralLoss_eq 10 (by decide),
    actionLossSq_eq 10 (by decide), spectralLoss_eq 10 (by decide)]
  norm_num

-- A strictly intermediate witness belongs to the actual continuum Pareto set.
example : ParetoEfficient (objectives 10) (3 / 4) :=
  (paretoEfficient_iff 10 (by decide) _).2 (by norm_num)

-- At the floor, the named interval collapses to its center.
example : actionAdmissibleAmplitudes 10 actionFloorSq = {actionCenter} := by
  rw [actionAdmissibleAmplitudes_eq_Icc 10 (by decide) le_rfl]
  simp [actionCapRadius]

-- The optimum at the boundary example is the clipped spectral center, not just an
-- existential witness. This is an exact scalar calculation, not a solver run.
example : budgetOptimalAmplitude (5 / 8) = 3 / 4 := by
  have h : actionCapRadius (5 / 8) = 1 / 4 := by
    unfold actionCapRadius actionFloorSq
    rw [show ((5 / 8 : ℝ) - 1 / 2) / 2 = (1 / 4 : ℝ) ^ 2 by norm_num,
      Real.sqrt_sq_eq_abs, abs_of_nonneg (by norm_num)]
  unfold budgetOptimalAmplitude spectralCenter actionCenter
  rw [h, min_eq_right (by norm_num)]
  norm_num

-- The same amplitude meets the two boundary caps; lowering only the spectral cap fails.
example : (∃ θ, actionLossSq 10 θ ≤ 5 / 8 ∧ spectralLoss 10 θ ≤ 1 / 4) ∧
    ¬ (∃ θ, actionLossSq 10 θ ≤ 5 / 8 ∧ spectralLoss 10 θ ≤ 1 / 5) := by
  have h : Real.sqrt (((5 / 8 : ℝ) - 1 / 2) / 2) = 1 / 4 := by
    rw [show ((5 / 8 : ℝ) - 1 / 2) / 2 = (1 / 4 : ℝ) ^ 2 by norm_num,
      Real.sqrt_sq_eq_abs, abs_of_nonneg (by norm_num)]
  simp only [jointly_feasible_iff 10 (by decide), h]
  norm_num

-- No spectral allowance can repair an action cap below the residual floor.
example : ¬ ∃ θ, actionLossSq 10 θ ≤ 2 / 5 ∧ spectralLoss 10 θ ≤ 100 := by
  rw [jointly_feasible_iff 10 (by decide)]
  norm_num
