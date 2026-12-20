import ProjectKoios.CondensedMatter.Bloch.ThermalDensity

/-! Exact controls for paired gauges and the fixed-count identity observable. -/

open scoped Matrix
open ProjectKoios.CondensedMatter.Bloch

namespace ProjectKoios.Tests.ThermalDensity

private def parent : Matrix (Fin 2) (Fin 2) ℂ := !![0, 0; 0, 2]
private def localObservable : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, 0]

private def swap : Matrix.unitaryGroup (Fin 2) ℂ :=
  ⟨!![0, 1; 1, 0], by
    rw [Matrix.mem_unitaryGroup_iff']
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]⟩

private lemma parent_hermitian : parent.IsHermitian := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [parent]

private def gauge (k : Bool) : Matrix.unitaryGroup (Fin 2) ℂ := if k then swap else 1

example (β μ : ℝ) :
    finiteMeshThermalExpectation β μ (fun k : Bool => if k then 2 else 1)
      (fun k => (gauge k : Matrix (Fin 2) (Fin 2) ℂ)ᴴ * parent *
        (gauge k : Matrix (Fin 2) (Fin 2) ℂ))
      (fun k => (gauge k : Matrix (Fin 2) (Fin 2) ℂ)ᴴ * localObservable *
        (gauge k : Matrix (Fin 2) (Fin 2) ℂ)) =
    finiteMeshThermalExpectation β μ (fun k : Bool => if k then 2 else 1)
      (fun _ => parent) (fun _ => localObservable) :=
  finiteMeshThermalExpectation_rightConjugation β μ _ _ _ (fun _ => parent_hermitian) gauge

-- A nonuniform occupation pairing can change if the observable is left in the old gauge.
example : Matrix.trace
    (((swap : Matrix (Fin 2) (Fin 2) ℂ)ᴴ * localObservable * (swap : Matrix (Fin 2) (Fin 2) ℂ)) *
      localObservable) ≠ Matrix.trace (localObservable * localObservable) := by
  norm_num [swap, localObservable, Matrix.trace, Matrix.mul_apply, Fin.sum_univ_two]

example (kB : BoltzmannConstant) (T : Temperature) (hT : 0 < T.val) :
    ∃! μ, finiteMeshThermalExpectation (T.β kB : ℝ) μ (fun _ : Fin 1 => 1)
        (fun _ => parent) (fun _ => 1) = 1 ∧
      finiteMeshThermalExpectation (T.β kB : ℝ) μ (fun _ : Fin 1 => 1)
        (fun _ => (swap : Matrix (Fin 2) (Fin 2) ℂ)ᴴ * parent * (swap : Matrix (Fin 2) (Fin 2) ℂ))
        (fun _ => 1) = 1 := by
  apply existsUnique_common_chemicalPotential_atTemperature kB T hT _ (fun _ => zero_le_one)
    _ (fun _ => parent_hermitian) (fun _ => swap)
  norm_num [Set.mem_Ioo]

end ProjectKoios.Tests.ThermalDensity
