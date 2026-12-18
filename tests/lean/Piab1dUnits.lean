import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.Units

open Dimension UnitDependent
open ProjectKoios.QuantumMechanics.Piab1d

-- Dimension checking is not a positivity or unit-context assumption.
example : (boxEnergyScale ⟨1⟩ ⟨1⟩ ⟨1⟩).val = 1 := by
  norm_num [boxEnergyScale_val]

example : (boxEnergyScale ⟨2⟩ ⟨3⟩ ⟨4⟩).val = 4 / 3 := by
  norm_num [boxEnergyScale_val]

example : 0 < (boxEnergyScale ⟨2⟩ ⟨3⟩ ⟨4⟩).val := by
  exact boxEnergyScale_pos _ _ _ (by norm_num) (by norm_num) (by norm_num)

example : (boxEnergyScale ⟨0⟩ ⟨1⟩ ⟨1⟩).val = 0 := by
  norm_num [boxEnergyScale_val]

example : (boxEnergyScale ⟨1⟩ ⟨0⟩ ⟨1⟩).val = 0 := by
  norm_num [boxEnergyScale_val]

example : ¬(0 : ℝ) < (⟨-1⟩ : WithDim M𝓭 ℝ).val := by norm_num

-- Reject unlike dimensions and a wrong power without disabling any checks.
example (_length : WithDim L𝓭 ℝ) (_mass : WithDim M𝓭 ℝ) : True := by
  fail_if_success
    have _ := _length + _mass
  trivial

example (_action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) : True := by
  fail_if_success
    have _ : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹ * T𝓭⁻¹) ℝ := _action * _action
  trivial

example (u v : LTMCTUnitChoices)
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) :
    boxEnergyScale (scaleUnit u v length) (scaleUnit u v mass) (scaleUnit u v action) =
      scaleUnit u v (boxEnergyScale length mass action) :=
  boxEnergyScale_scaleUnit u v length mass action

example (length : Dimensionful (WithDim L𝓭 ℝ))
    (mass : Dimensionful (WithDim M𝓭 ℝ))
    (action : Dimensionful (WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ))
    (u : LTMCTUnitChoices) :
    boxEnergyQuantity length mass action u = boxEnergyScale (length u) (mass u) (action u) :=
  rfl

example (N : ℕ) (length : Dimensionful (WithDim L𝓭 ℝ))
    (mass : Dimensionful (WithDim M𝓭 ℝ))
    (action : Dimensionful (WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ))
    (u : LTMCTUnitChoices) :
    dirichletHamiltonianQuantity N length mass action u =
      dirichletHamiltonianWithUnits N (length u) (mass u) (action u) := rfl

-- Source D = 8 control: correct native negative kinetic prefactor.
example : (dirichletHamiltonianWithUnits 8 ⟨1⟩ ⟨1⟩ ⟨1⟩).val =
    dirichletHamiltonian 8 (1 / 9) (-1 / 2) := by
  convert dirichletHamiltonianWithUnits_val 8 ⟨1⟩ ⟨1⟩ ⟨1⟩
    (by norm_num) (by norm_num) using 1
  norm_num

example : (dirichletHamiltonianWithUnits 1 ⟨1⟩ ⟨1⟩ ⟨1⟩).val 0 0 = 4 := by
  norm_num [dirichletHamiltonianWithUnits, boxEnergyScale_val, dirichletHamiltonian,
    ProjectKoios.QuantumMechanics.FiniteDifference.centeredDirichletLaplacian1D]

example : dirichletHamiltonian 1 (1 / 2) (1 / 2) 0 0 = -4 := by
  norm_num [dirichletHamiltonian,
    ProjectKoios.QuantumMechanics.FiniteDifference.centeredDirichletLaplacian1D]

example : (dirichletHamiltonianWithUnits 2 ⟨1⟩ ⟨1⟩ ⟨1⟩).val 0 1 = -9 / 2 := by
  norm_num [dirichletHamiltonianWithUnits, boxEnergyScale_val, dirichletHamiltonian,
    ProjectKoios.QuantumMechanics.FiniteDifference.centeredDirichletLaplacian1D,
    ProjectKoios.QuantumMechanics.FiniteDifference.IsNearestNeighbor]

example : (dirichletHamiltonianWithUnits 2 ⟨1⟩ ⟨1⟩ ⟨0⟩).val = 0 := by
  simp [dirichletHamiltonianWithUnits, boxEnergyScale_val]

example (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) :
    (dirichletHamiltonianWithUnits 0 length mass action).val = 0 := by
  ext i j
  exact Fin.elim0 i

example (u v : LTMCTUnitChoices) (N : ℕ)
    (length : Dimensionful (WithDim L𝓭 ℝ))
    (mass : Dimensionful (WithDim M𝓭 ℝ))
    (action : Dimensionful (WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ)) :
    dirichletHamiltonianQuantity N length mass action v =
      scaleUnit u v (dirichletHamiltonianQuantity N length mass action u) := by
  simpa only [HasDim.scaleUnit_apply_units] using
    (dirichletHamiltonianQuantity N length mass action).property u v
