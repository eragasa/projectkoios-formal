import ProjectKoios.CondensedMatter.QuasiLocal.FermiDirac

/-! Controls on native Gibbs expectations and the empty-mode partition. -/

open scoped Matrix
open CondensedMatter.QuasiLocal ProjectKoios.CondensedMatter.QuasiLocal

namespace ProjectKoios.Tests.FermiDirac

example (β μ other : ℝ) :
    grandCanonicalState β μ (independentModeEnergy (![μ, other] : Fin 2 → ℝ))
      totalNumber (independentModeEnergy_isHermitian _) (independentModeEnergy_isHermitian _)
      (modeNumber (0 : Fin 2)) = (1 / 2 : ℂ) := by
  rw [grandCanonicalState_modeNumber_eq]
  norm_num [fermiOccupation]

example (μ : ℝ) (kB : BoltzmannConstant) (T : Temperature) (hT : 0 < T.val) :
    grandCanonicalState (T.β kB : ℝ) μ (independentModeEnergy (fun _ : Fin 1 => μ))
      totalNumber (independentModeEnergy_isHermitian _) (independentModeEnergy_isHermitian _)
      (modeNumber (0 : Fin 1)) = (1 / 2 : ℂ) := by
  rw [grandCanonicalState_modeNumber_eq_atTemperature kB T hT]
  norm_num

example (β μ : ℝ) (ε : Fin 0 → ℝ) :
    partition (grandCanonicalOp β μ (independentModeEnergy ε) totalNumber) = 1 := by
  rw [independentMode_partition]
  simp

example (β μ : ℝ) :
    grandCanonicalState β μ (independentModeEnergy (fun _ : Fin 2 => μ))
      totalNumber (independentModeEnergy_isHermitian _) (independentModeEnergy_isHermitian _)
      totalNumber = 1 := by
  rw [grandCanonicalState_totalNumber_eq]
  norm_num [Fin.sum_univ_two, fermiOccupation]

-- A state above the chemical potential is less than half occupied when β is positive.
example {β μ e : ℝ} (hβ : 0 < β) (he : μ < e) : fermiOccupation β μ e < 1 / 2 := by
  have hex := Real.one_lt_exp_iff.mpr (mul_pos hβ (sub_pos.mpr he))
  rw [fermiOccupation, one_div]
  exact (inv_lt_inv₀ (by linarith) (by norm_num : (0 : ℝ) < 2)).2 (by linarith)

end ProjectKoios.Tests.FermiDirac
