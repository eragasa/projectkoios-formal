import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.RectangularSpectrum

open scoped BigOperators
open Dimension UnitDependent
open ProjectKoios.QuantumMechanics.Piab1d
open ProjectKoios.QuantumMechanics.PiabNd

-- Two and three Cartesian dimensions use native product indices, not periodic quotients.
example : Fintype.card (RectangularGrid (fun _ : Fin 2 => 2)) = 4 := by decide
example : Fintype.card (RectangularGrid (fun _ : Fin 3 => 2)) = 8 := by decide
example (N : Fin 2 → ℕ) (k : RectangularGrid N) :
    ‖rectangularSineMode N k‖ = 1 := (orthonormal_rectangularSineMode N).1 k
example (N : Fin 3 → ℕ) (k : RectangularGrid N) :
    rectangularSineMode N k ≠ 0 := (orthonormal_rectangularSineMode N).ne_zero k
example (N : Fin 3 → ℕ) : Submodule.span ℂ (Set.range (rectangularSineMode N)) = ⊤ :=
  span_rectangularSineMode N
example (x : EuclideanSpace ℂ (RectangularGrid (fun _ : Fin 2 => 2))) :
    (rectangularSineBasis _).repr.symm ((rectangularSineBasis _).repr x) = x :=
  (rectangularSineBasis _).repr.symm_apply_apply x
example : rectangularSineMode (fun _ : Fin 2 => 1) (fun _ => 0) (fun _ => 0) = 1 := by
  norm_num [rectangularSineMode_apply, dirichletSineMode, dirichletPhaseAngle]
example : (rectangularGridPosition (fun _ : Fin 2 => 3) (fun _ => ⟨2⟩) ![0, 2]).val 0 = 1 / 2 := by
  norm_num [rectangularGridPosition_apply]
example : (rectangularGridPosition (fun _ : Fin 2 => 3) (fun _ => ⟨2⟩) ![0, 2]).val 1 = 3 / 2 := by
  norm_num [rectangularGridPosition_apply]
example (N : Fin 3 → ℕ) (L : Fin 3 → WithDim L𝓭 ℝ) (hL : ∀ a, 0 < (L a).val)
    (j : RectangularGrid N) (a : Fin 3) :
    0 < (rectangularGridPosition N L j).val a ∧ (rectangularGridPosition N L j).val a < (L a).val :=
  ⟨rectangularGridPosition_pos N L hL j a, rectangularGridPosition_lt_length N L hL j a⟩

-- Identical axes give exact energy degeneracy despite different orthogonal product states.
example : rectangularEnergyLevel (fun _ : Fin 2 => 2) (fun _ => ⟨1⟩) ⟨1⟩ ⟨1⟩ ![0, 1] =
    rectangularEnergyLevel (fun _ : Fin 2 => 2) (fun _ => ⟨1⟩) ⟨1⟩ ⟨1⟩ ![1, 0] := by
  apply WithDim.ext
  simp [rectangularEnergyLevel_val, Fin.sum_univ_two, add_comm]
example : inner ℂ (rectangularSineMode (fun _ : Fin 2 => 2) ![0, 1])
    (rectangularSineMode (fun _ : Fin 2 => 2) ![1, 0]) = 0 := by
  simpa using orthonormal_iff_ite.mp (orthonormal_rectangularSineMode (fun _ : Fin 2 => 2))
    ![0, 1] ![1, 0]
example : (rectangularEnergyLevel (fun _ : Fin 2 => 3) (fun _ => ⟨1⟩) ⟨1⟩ ⟨1⟩ ![1, 0]).val <
    (rectangularEnergyLevel (fun _ : Fin 2 => 3) (fun _ => ⟨1⟩) ⟨1⟩ ⟨1⟩ ![0, 2]).val := by
  have h := dirichletEnergyLevelWithUnits_strictMono 3 ⟨1⟩ ⟨1⟩ ⟨1⟩
    (by norm_num) (by norm_num) (by norm_num) (show (1 : Fin 3) < 2 by decide)
  simpa [rectangularEnergyLevel_val, Fin.sum_univ_two, add_comm] using
    add_lt_add_left h (dirichletEnergyLevelWithUnits 3 ⟨1⟩ ⟨1⟩ ⟨1⟩ 0).val
example : (rectangularEnergyLevel (fun _ : Fin 2 => 1) (fun _ => ⟨1⟩) ⟨1⟩ ⟨1⟩ (fun _ => 0)).val = 8 := by
  norm_num [rectangularEnergyLevel_val, Fin.sum_univ_two, dirichletEnergyLevelWithUnits_val,
    boxEnergyScale_val, dirichletSineEigenvalue, dirichletPhaseAngle]
example : (rectangularEnergyLevel (fun _ : Fin 3 => 1) (fun _ => ⟨1⟩) ⟨1⟩ ⟨1⟩ (fun _ => 0)).val = 12 := by
  norm_num [rectangularEnergyLevel_val, Fin.sum_univ_three, dirichletEnergyLevelWithUnits_val,
    boxEnergyScale_val, dirichletSineEigenvalue, dirichletPhaseAngle]

example : rectangularHamiltonian (fun _ : Fin 2 => 1) (fun _ => ⟨1⟩) ⟨1⟩ ⟨1⟩
    (rectangularSineMode (fun _ : Fin 2 => 1) (fun _ => 0)) =
      (8 : ℂ) • rectangularSineMode (fun _ : Fin 2 => 1) (fun _ => 0) := by
  rw [rectangularHamiltonian_sineMode]
  norm_num [rectangularEnergyLevel_val, Fin.sum_univ_two, dirichletEnergyLevelWithUnits_val,
    boxEnergyScale_val, dirichletSineEigenvalue, dirichletPhaseAngle]

section Parent
variable {A : Type} [Fintype A] [DecidableEq A] (N : A → ℕ)
    (L : A → WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (act : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ)
example (a : A) (k : RectangularGrid N) :
    rectangularAxisHamiltonian N L m act a (rectangularSineMode N k) =
      ((dirichletEnergyLevelWithUnits (N a) (L a) m act (k a)).val : ℂ) •
        rectangularSineMode N k := rectangularAxisHamiltonian_sineMode N L m act a k
example (k : RectangularGrid N) :
    rectangularHamiltonian N L m act (rectangularSineMode N k) =
      ((rectangularEnergyLevel N L m act k).val : ℂ) • rectangularSineMode N k :=
  rectangularHamiltonian_sineMode N L m act k
example (u v : LTMCTUnitChoices) (k : RectangularGrid N) :
    rectangularEnergyLevel N (fun a => scaleUnit u v (L a)) (scaleUnit u v m) (scaleUnit u v act) k =
      scaleUnit u v (rectangularEnergyLevel N L m act k) :=
  rectangularEnergyLevel_scaleUnit u v N L m act k
example : Orthonormal ℂ (rectangularSineMode N) ∧
    Submodule.span ℂ (Set.range (rectangularSineMode N)) = ⊤ ∧
    ∀ k, rectangularHamiltonian N L m act (rectangularSineMode N k) =
      ((rectangularEnergyLevel N L m act k).val : ℂ) • rectangularSineMode N k :=
  rectangularSine_spectralData N L m act
end Parent

-- Algebraic edge cases are explicit, not physical zero-dimensional/empty boxes.
example : IsEmpty (RectangularGrid (fun _ : Fin 2 => 0)) := inferInstance
example : Fintype.card (RectangularGrid (fun _ : Fin 0 => 1)) = 1 := by decide
example (L : Fin 0 → WithDim L𝓭 ℝ) :
    rectangularHamiltonian (fun _ : Fin 0 => 1) L ⟨1⟩ ⟨1⟩ = 0 := by
  simp [rectangularHamiltonian]
example : (rectangularEnergyLevel (fun _ : Fin 2 => 2) (fun _ => ⟨1⟩) ⟨1⟩ ⟨0⟩ ![0, 1]).val = 0 := by
  simp [rectangularEnergyLevel_val, dirichletEnergyLevelWithUnits_val, boxEnergyScale_val]
example : True := by
  fail_if_success
    have _ : WithDim L𝓭 ℝ := rectangularEnergyLevel (fun _ : Fin 2 => 1)
      (fun _ => ⟨1⟩) ⟨1⟩ ⟨1⟩ (fun _ => 0)
  trivial
