import ProjectKoios.BandGauge.Projection.CompressionFunctionalCalculus

/-! Exact controls: a strict occupation step on an invariant block and an omitted coupling. -/

open scoped Matrix
open ProjectKoios.BandGauge.Alignment ProjectKoios.BandGauge.Projection

namespace ProjectKoios.Tests.CompressionFunctionalCalculus

private def coordinate : ComplexFrame (Fin 2) (Fin 1) := !![1; 0]
private def separatedLevels : Matrix (Fin 2) (Fin 2) ℂ := !![0, 0; 0, 2]
private def coupledLevels : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 2]
private noncomputable def strictStep (e : ℝ) : ℝ := if e < 1 then 1 else 0

private lemma coordinate_orthonormal : IsOrthonormalFrame coordinate := by
  apply Matrix.ext
  intro i j
  fin_cases i; fin_cases j
  simp [coordinate, Matrix.mul_apply, Fin.sum_univ_two]

private lemma separated_hermitian : separatedLevels.IsHermitian := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [separatedLevels]

private lemma coupled_hermitian : coupledLevels.IsHermitian := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [coupledLevels]

example : compressOperator coordinate (cfc strictStep separatedLevels) = 1 := by
  have hzero : separatedLevels * coordinate = 0 := by
    ext i j
    fin_cases j; fin_cases i <;>
      simp [separatedLevels, coordinate, Matrix.mul_apply, Fin.sum_univ_two]
  have hleak : frameCompressionLeakage coordinate separatedLevels = 0 := by
    apply (frameCompressionLeakage_eq_zero_iff_exists_retained_action
      coordinate separatedLevels coordinate_orthonormal).2
    exact ⟨0, by rw [hzero, Matrix.mul_zero]⟩
  rw [compressOperator_cfc_of_leakage_eq_zero coordinate separatedLevels
      coordinate_orthonormal separated_hermitian hleak, compressOperator, Matrix.mul_assoc,
    hzero, Matrix.mul_zero]
  calc
    _ = cfc (fun _ : ℝ => 1) (0 : Matrix (Fin 1) (Fin 1) ℂ) := by
      apply cfc_congr
      intro e he
      rw [spectrum.zero_eq, Set.mem_singleton_iff] at he
      simp [strictStep, he]
    _ = 1 := cfc_one ℝ (0 : Matrix (Fin 1) (Fin 1) ℂ)

example : ¬ ∀ f : ℝ → ℝ,
    compressOperator coordinate (cfc f coupledLevels) =
      cfc f (compressOperator coordinate coupledLevels) := by
  intro h
  have hzero := (forall_compressOperator_cfc_eq_iff_leakage_eq_zero
    coordinate coupledLevels coordinate_orthonormal coupled_hermitian).1 h
  have hentry := congrArg (fun A : Matrix (Fin 2) (Fin 1) ℂ => A 1 0) hzero
  have hcompression : compressOperator coordinate coupledLevels = 0 := by
    ext i j
    fin_cases i; fin_cases j
    simp [compressOperator, coupledLevels, coordinate, Matrix.mul_apply, Fin.sum_univ_two]
  rw [frameCompressionLeakage, hcompression, Matrix.mul_zero, sub_zero] at hentry
  simp [coordinate, coupledLevels, Matrix.mul_apply, Fin.sum_univ_two] at hentry

end ProjectKoios.Tests.CompressionFunctionalCalculus
