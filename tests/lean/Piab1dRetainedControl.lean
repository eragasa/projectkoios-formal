import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.RetainedControl

open scoped Matrix ComplexConjugate
open Dimension UnitDependent
open ProjectKoios.QuantumMechanics.Piab1d

-- Prescribed source states, not arbitrary orthonormal matrix columns.
example : boxRetainedMode 0 = dirichletSineMode 8 0 := rfl
example : boxRetainedMode 2 = dirichletSineMode 8 2 := rfl
example (i : Fin 3) : boxRetainedFrame.state i = boxRetainedMode i :=
  boxRetainedFrame_state i
example (i : Fin 3) : ‖boxRetainedFrame.state i‖ = 1 :=
  boxRetainedFrame.norm_state i
example : boxRetainedFrame.embedding.toLinearMap.range = boxRetainedSpace :=
  boxRetainedFrame.range_eq
example : Module.finrank ℂ boxRetainedSpace = 3 := finrank_boxRetainedSpace
example : boxRetainedSpace ≠ ⊤ := boxRetainedSpace_ne_top
example (i : Fin 8) : boxRetainedMatrix i 2 = dirichletSineMode 8 2 i := by
  rw [boxRetainedMatrix_apply]
  rfl
example : boxRetainedMatrixᴴ * boxRetainedMatrix = 1 := boxRetainedMatrix_gram
example : boxRetainedMatrix.toEuclideanLin = boxRetainedFrame.embedding.toLinearMap :=
  toEuclideanLin_boxRetainedMatrix
example : boxRetainedProjector.IsHermitian := boxRetainedProjector_isHermitian
example : boxRetainedProjector * boxRetainedProjector = boxRetainedProjector :=
  boxRetainedProjector_idempotent
example : boxRetainedProjector.toEuclideanLin.range = boxRetainedSpace :=
  boxRetainedProjector_range
example : Module.finrank ℂ boxRetainedProjector.toEuclideanLin.range = 3 := by
  rw [boxRetainedProjector_range]
  exact finrank_boxRetainedSpace
example : boxRetainedProjector * boxRetainedMatrix = boxRetainedMatrix := by
  rw [boxRetainedProjector, Matrix.mul_assoc, boxRetainedMatrix_gram, Matrix.mul_one]
example : boxRetainedProjector ≠ 1 := by
  intro h
  have hr := boxRetainedProjector_range
  have ht : boxRetainedSpace = ⊤ := by simpa [h] using hr.symm
  exact boxRetainedSpace_ne_top ht
example : inner ℂ (boxRetainedMode 2) (dirichletSineMode 8 3) = 0 := by
  simpa [boxRetainedMode] using
    (orthonormal_iff_ite.mp (orthonormal_dirichletSineMode 8) (2 : Fin 8) (3 : Fin 8))

section PhysicalReadout
variable (L : WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (a : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ)
example : boxControlHamiltonian L m a * boxRetainedMatrix =
    boxRetainedMatrix * boxRetainedEnergyMatrix L m a :=
  boxControlHamiltonian_mul_boxRetainedMatrix L m a
example : boxRetainedMatrixᴴ * boxControlHamiltonian L m a * boxRetainedMatrix =
    boxRetainedEnergyMatrix L m a := boxRetainedMatrix_compression L m a
example : boxRetainedProjector * boxControlHamiltonian L m a =
    boxControlHamiltonian L m a * boxRetainedProjector := boxRetainedProjector_commute L m a
example : boxRetainedProjector * boxControlHamiltonian L m a * boxRetainedProjector =
    boxRetainedMatrix * boxRetainedEnergyMatrix L m a * boxRetainedMatrixᴴ :=
  boxRetainedProjector_compression L m a
example : boxRetainedFrame.operatorMatrixElements (boxControlHamiltonian L m a).toEuclideanLin =
    boxRetainedEnergyMatrix L m a := boxRetainedFrame_operatorMatrixElements L m a
example : boxRetainedFrame.operatorMatrixElements (boxControlHamiltonian L m a).toEuclideanLin 0 1 =
    0 := by
  rw [boxRetainedFrame_operatorMatrixElements]
  simp [boxRetainedEnergyMatrix]
example : boxRetainedEnergyMatrix L m a 2 2 =
    ((dirichletEnergyLevelWithUnits 8 L m a 2).val : ℂ) := by
  simp [boxRetainedEnergyMatrix]
example : boxRetainedProjector.IsHermitian ∧
    boxRetainedProjector * boxRetainedProjector = boxRetainedProjector ∧
    boxRetainedProjector.toEuclideanLin.range = boxRetainedSpace ∧
    boxRetainedProjector * boxControlHamiltonian L m a =
      boxControlHamiltonian L m a * boxRetainedProjector := boxRetainedProjector_invariant L m a
end PhysicalReadout

-- Zero action collapses energies, not the chosen state space or projector rank.
example : boxRetainedEnergyMatrix ⟨1⟩ ⟨1⟩ ⟨0⟩ = 0 := by
  ext i j
  simp [boxRetainedEnergyMatrix, dirichletEnergyLevelWithUnits_val, boxEnergyScale_val]
example : boxControlHamiltonian ⟨1⟩ ⟨1⟩ ⟨0⟩ = 0 := by
  ext i j
  simp [boxControlHamiltonian, dirichletHamiltonianWithUnits, boxEnergyScale_val]
example : True := by
  fail_if_success
    have _ : Matrix (Fin 8) (Fin 8) ℂ := boxRetainedEnergyMatrix ⟨1⟩ ⟨1⟩ ⟨1⟩
  trivial
