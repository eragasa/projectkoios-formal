import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.SineBasis

open scoped BigOperators
open Dimension UnitDependent
open ProjectKoios.QuantumMechanics.Piab1d
open ProjectKoios.QuantumMechanics.FiniteDifference

-- The generic finite norm sum supplies the actual normalization constant.
example : (∑ i ∈ Finset.range 3,
    Real.sin (((i : ℝ) + 1) * (Real.pi / 4)) ^ 2) = 2 := by
  convert ProjectKoios.Real.sum_range_sin_sq_dirichlet 3 1 (by decide) (by decide) using 1 <;>
    norm_num

example : (∑ i ∈ Finset.range 1,
    Real.cos (2 * (((i : ℝ) + 1) * (Real.pi / 2)))) = -1 := by
  convert ProjectKoios.Real.sum_range_cos_dirichlet 1 1 (by decide) (by decide) using 1
  norm_num

example : (∑ _i ∈ Finset.range 3, Real.sin (0 : ℝ) ^ 2) = 0 := by simp

-- Old unrestricted natural labels really do include zero modes.
example (N : ℕ) : normalizedDirichletExponentialModeVector N (dirichletPhase N 0) = 0 := by
  funext i
  rw [normalizedDirichletExponentialModeVector_eq_sin]
  simp [dirichletPhaseAngle]

example (N : ℕ) : normalizedDirichletExponentialModeVector N (dirichletPhase N (N + 1)) = 0 := by
  have ha : dirichletPhaseAngle N (N + 1) = Real.pi := by
    simp only [dirichletPhaseAngle, Nat.cast_add, Nat.cast_one]
    field_simp
  funext i
  rw [normalizedDirichletExponentialModeVector_eq_sin, ha]
  simp [add_mul, Real.sin_add, Real.sin_nat_mul_pi]

example : True := by
  fail_if_success
    have _ : Fin 0 := 0
  trivial

-- Explicit coefficients, not an assumed isometry or completeness field.
example : dirichletSineMode 1 0 0 = (1 : ℂ) := by
  norm_num [dirichletSineMode, dirichletPhaseAngle]

example (N : ℕ) (k : Fin N) (i : Fin N) : (dirichletSineMode N k i).im = 0 := by
  rfl

example (N : ℕ) (k : Fin N) : ‖dirichletSineMode N k‖ = 1 :=
  dirichletSineMode_norm N k

example (N : ℕ) (k : Fin N) : dirichletSineMode N k ≠ 0 :=
  dirichletSineMode_ne_zero N k

example : inner ℂ (dirichletSineMode 8 0) (dirichletSineMode 8 1) = 0 := by
  simpa using (orthonormal_iff_ite.mp (orthonormal_dirichletSineMode 8) 0 1)

example : Submodule.span ℂ (Set.range (dirichletSineMode 8)) = ⊤ :=
  (dirichletSineMode_basis_properties 8).2

example (x : EuclideanSpace ℂ (Fin 8)) :
    (dirichletSineBasis 8).repr.symm ((dirichletSineBasis 8).repr x) = x :=
  (dirichletSineBasis 8).repr.symm_apply_apply x

example : (dirichletSineBasis 0).repr (0 : EuclideanSpace ℂ (Fin 0)) = 0 := by simp

example (k : Fin 8) : dirichletSineBasis 8 k = dirichletSineMode 8 k :=
  dirichletSineBasis_apply 8 k

example : dirichletSineEigenvalue 2 0 = 1 := by
  norm_num [dirichletSineEigenvalue, dirichletPhaseAngle, Real.cos_pi_div_three]

example : dirichletSineEigenvalue 2 1 = 3 := by
  norm_num [dirichletSineEigenvalue, dirichletPhaseAngle]
  rw [show 2 * Real.pi / 3 = 2 * (Real.pi / 3) by ring,
    Real.cos_two_mul, Real.cos_pi_div_three]
  norm_num

example : dirichletSineEigenvalue 8 0 < dirichletSineEigenvalue 8 2 :=
  dirichletSineEigenvalue_strictMono 8 (by decide)

example (N : ℕ) (k : Fin N) : Module.End.HasEigenvector
    (negativeDirichletDifferenceMatrix N).toEuclideanLin
      (dirichletSineEigenvalue N k : ℂ) (dirichletSineMode N k) :=
  ⟨dirichletSineMode_mem_eigenspace N k, dirichletSineMode_ne_zero N k⟩

-- Physical levels retain the exact energy units and correct kinetic sign.
example : (dirichletEnergyLevelWithUnits 1 ⟨1⟩ ⟨1⟩ ⟨1⟩ 0).val = 4 := by
  norm_num [dirichletEnergyLevelWithUnits_val, boxEnergyScale_val,
    dirichletSineEigenvalue, dirichletPhaseAngle]

example : (dirichletEnergyLevelWithUnits 2 ⟨1⟩ ⟨1⟩ ⟨1⟩ 0).val = 9 / 2 := by
  norm_num [dirichletEnergyLevelWithUnits_val, boxEnergyScale_val,
    dirichletSineEigenvalue, dirichletPhaseAngle, Real.cos_pi_div_three]

example : (dirichletEnergyLevelWithUnits 2 ⟨1⟩ ⟨1⟩ ⟨0⟩ 0).val =
    (dirichletEnergyLevelWithUnits 2 ⟨1⟩ ⟨1⟩ ⟨0⟩ 1).val := by
  simp [dirichletEnergyLevelWithUnits_val, boxEnergyScale_val]

example (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ)
    (hL : 0 < length.val) (hm : 0 < mass.val) (ha : 0 < action.val) :
    (dirichletEnergyLevelWithUnits 8 length mass action 0).val <
      (dirichletEnergyLevelWithUnits 8 length mass action 2).val :=
  dirichletEnergyLevelWithUnits_strictMono 8 length mass action hL hm ha (by decide)

example (u v : LTMCTUnitChoices) (N : ℕ)
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) (k : Fin N) :
    dirichletEnergyLevelWithUnits N
        (scaleUnit u v length) (scaleUnit u v mass) (scaleUnit u v action) k =
      scaleUnit u v (dirichletEnergyLevelWithUnits N length mass action k) :=
  dirichletEnergyLevelWithUnits_scaleUnit u v N length mass action k

example (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) (k : Fin 8) :
    ((dirichletHamiltonianWithUnits 8 length mass action).val.map Complex.ofReal).mulVec
        (dirichletSineBasis 8 k).ofLp =
      ((dirichletEnergyLevelWithUnits 8 length mass action k).val : ℂ) •
        (dirichletSineBasis 8 k).ofLp := by
  simpa only [dirichletSineBasis_apply] using
    map_dirichletHamiltonianWithUnits_mulVec_dirichletSineMode 8 length mass action k
