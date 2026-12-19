import ProjectKoios.BandGauge.Projection.CompressionEigenpairs

/-! Exact controls for an invariant retained coordinate and an eigenpair with leakage. -/

open scoped Matrix
open ProjectKoios.BandGauge.Alignment ProjectKoios.BandGauge.Projection

namespace ProjectKoios.Tests.CompressionEigenpairs

private def coordinate : ComplexFrame (Fin 2) (Fin 1) := !![1; 0]
private def swapHamiltonian : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]

private lemma coordinate_orthonormal : IsOrthonormalFrame coordinate := by
  apply Matrix.ext
  intro i j
  fin_cases i; fin_cases j
  simp [coordinate, Matrix.mul_apply, Fin.sum_univ_two]

private lemma swap_hermitian : swapHamiltonian.IsHermitian := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [swapHamiltonian]

-- A parent scalar operator restricts exactly, without any omitted action.
example : frameCompressionLeakage coordinate (1 : Matrix (Fin 2) (Fin 2) ℂ) = 0 := by
  apply (frameCompressionLeakage_eq_zero_iff_exists_retained_action
    coordinate _ coordinate_orthonormal).2
  exact ⟨1, by simp⟩

-- The first-coordinate compression has eigenvalue zero although the lifted vector is not
-- a zero eigenvector of the swap. The same nonzero leakage also rules out square preservation.
private lemma swap_compresses_to_zero : compressOperator coordinate swapHamiltonian = 0 := by
  apply Matrix.ext
  intro i j
  fin_cases i; fin_cases j
  simp [coordinate, swapHamiltonian, compressOperator, Matrix.mul_apply, Fin.sum_univ_two]

private lemma swap_leaks : frameCompressionLeakage coordinate swapHamiltonian ≠ 0 := by
  intro h
  rw [frameCompressionLeakage, swap_compresses_to_zero, Matrix.mul_zero, sub_zero] at h
  have hentry := congrArg (fun M : Matrix (Fin 2) (Fin 1) ℂ => M 1 0) h
  simp [coordinate, swapHamiltonian, Matrix.mul_apply, Fin.sum_univ_two] at hentry

example : compressOperator coordinate (swapHamiltonian * swapHamiltonian) ≠
    compressOperator coordinate swapHamiltonian * compressOperator coordinate swapHamiltonian :=
  fun h => swap_leaks ((compressOperator_sq_eq_sq_iff_leakage_eq_zero coordinate swapHamiltonian
    coordinate_orthonormal swap_hermitian).1 h)

example : swapHamiltonian *ᵥ (coordinate *ᵥ (fun _ => 1)) ≠ 0 := by
  intro h
  have hentry := congrFun h 1
  simp [swapHamiltonian, coordinate, Matrix.mulVec, dotProduct, Fin.sum_univ_two] at hentry

end ProjectKoios.Tests.CompressionEigenpairs
