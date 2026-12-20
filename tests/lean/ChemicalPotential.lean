import ProjectKoios.CondensedMatter.QuasiLocal.ChemicalPotential

/-! Exact controls for positive capacity, a zero-weight mode, and open endpoints. -/

open scoped BigOperators Matrix
open ProjectKoios.CondensedMatter.QuasiLocal

namespace ProjectKoios.Tests.ChemicalPotential

example (β e other : ℝ) :
    meanOccupationCount β (![e, other] : Fin 2 → ℝ) ![2, 0] e = 1 := by
  norm_num [meanOccupationCount, Fin.sum_univ_two, fermiOccupation]

example (kB : BoltzmannConstant) (T : Temperature) (hT : 0 < T.val) (e other : ℝ) :
    ∃! μ, meanOccupationCount (T.β kB : ℝ) (![e, other] : Fin 2 → ℝ) ![2, 0] μ = 1 := by
  apply existsUnique_chemicalPotential_atTemperature kB T hT
  · intro i
    fin_cases i <;> norm_num
  · norm_num [Fin.sum_univ_two]

example (β e : ℝ) (hβ : 0 < β) :
    ¬ ∃ μ, meanOccupationCount β (fun _ : Fin 1 => e) (fun _ => 1) μ = 0 := by
  have hr := meanOccupationCount_range β (fun _ : Fin 1 => e) (fun _ => 1) hβ
    (by norm_num) (by simp)
  rintro ⟨μ, hμ⟩
  have h : (0 : ℝ) ∈ Set.range (meanOccupationCount β (fun _ : Fin 1 => e) (fun _ => 1)) :=
    ⟨μ, hμ⟩
  rw [hr] at h
  exact (lt_irrefl (0 : ℝ)) h.1

example (β e : ℝ) (hβ : 0 < β) :
    ¬ ∃ μ, meanOccupationCount β (fun _ : Fin 1 => e) (fun _ => 1) μ = 1 := by
  have hr := meanOccupationCount_range β (fun _ : Fin 1 => e) (fun _ => 1) hβ
    (by norm_num) (by simp)
  rintro ⟨μ, hμ⟩
  have h : (1 : ℝ) ∈ Set.range (meanOccupationCount β (fun _ : Fin 1 => e) (fun _ => 1)) :=
    ⟨μ, hμ⟩
  rw [hr] at h
  have hu := h.2
  simp at hu

example (e μ : ℝ) :
    meanOccupationCount 0 (fun _ : Fin 1 => e) (fun _ => 2) μ = 1 := by
  norm_num [meanOccupationCount, fermiOccupation]

end ProjectKoios.Tests.ChemicalPotential
