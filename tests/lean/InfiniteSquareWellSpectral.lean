import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.RetainedControl
import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.RectangularSpectrum
import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.TimeEvolution

/-! Exact construction/spectral/retained correspondences; no numerical or continuum experiment. -/
open scoped BigOperators Matrix ComplexConjugate
open Dimension
open ProjectKoios.QuantumMechanics.InfiniteSquareWell
open ProjectKoios.QuantumMechanics.Piab1d
open ProjectKoios.QuantumMechanics.PiabNd
namespace InfiniteSquareWellSpectralControls

noncomputable def shiftedWell : QuantumMechanics.InfiniteSquareWell 1 where
  m := 2
  hm := by norm_num
  lower := fun _ => -2
  upper := fun _ => 5
  h_bounds := by intro a; norm_num

abbrev smallGrid : DirichletGrid shiftedWell := ⟨3, by decide⟩

example : (sideLengthSI shiftedWell 0).val = 7 := by norm_num [sideLengthSI, shiftedWell]
example : (massSI shiftedWell).val = 2 := rfl
example : actionSI.val = (Constants.ℏ : ℝ) := rfl
example : smallGrid.interiorPoint 0 = -(1 / 4 : ℝ) := by
  norm_num [DirichletGrid.interiorPoint, DirichletGrid.spacing, shiftedWell]
example : smallGrid.interiorPoint 0 = shiftedWell.lower 0 +
    (sideLengthSI shiftedWell 0).val * (1 / 4 : ℝ) := by
  convert smallGrid.interiorPoint_eq_sideLengthSI 0 using 1; norm_num
example : ((dirichletHamiltonianWithUnits 3 (sideLengthSI shiftedWell 0)
    (massSI shiftedWell) actionSI).val.map Complex.ofReal) = smallGrid.hamiltonianMatrix :=
  smallGrid.typedHamiltonian_eq_hamiltonianMatrix
example (k : Fin 3) : (dirichletEnergyLevelWithUnits 3 (sideLengthSI shiftedWell 0)
    (massSI shiftedWell) actionSI k).val = smallGrid.modeEnergy k :=
  smallGrid.typedEnergy_eq_modeEnergy k
example (k : Fin 3) : (dirichletSineMode 3 k).ofLp =
    (Real.sqrt (2 / ((3 : ℝ) + 1)) : ℂ) • smallGrid.mode k :=
  smallGrid.normalizedSineMode_eq_smul_mode k
example (k : Fin 3) : smallGrid.mode k ≠ 0 := smallGrid.mode_ne_zero k
example (k : Fin 3) : smallGrid.hamiltonianMatrix.toEuclideanLin (dirichletSineMode 3 k) =
    (smallGrid.modeEnergy k : ℂ) • dirichletSineMode 3 k :=
  smallGrid.hamiltonianMatrix_apply_normalizedSineMode k
example : smallGrid.modeMatrix ∈ Matrix.unitaryGroup (Fin 3) ℂ := smallGrid.modeMatrix_mem_unitaryGroup
example : smallGrid.modeMatrix * smallGrid.modeMatrixᴴ = 1 :=
  Matrix.mem_unitaryGroup_iff.mp smallGrid.modeMatrix_mem_unitaryGroup
example : smallGrid.modeMatrixᴴ * smallGrid.modeMatrix = 1 :=
  Matrix.mem_unitaryGroup_iff'.mp smallGrid.modeMatrix_mem_unitaryGroup
example : smallGrid.hamiltonianMatrix = smallGrid.modeMatrix *
    Matrix.diagonal (fun k => (smallGrid.modeEnergy k : ℂ)) * smallGrid.modeMatrixᴴ :=
  smallGrid.hamiltonianMatrix_spectralDecomposition
example : True := by
  fail_if_success have _ : WithDim M𝓭 ℝ := sideLengthSI shiftedWell 0
  trivial

example : boxControlHamiltonian (sideLengthSI shiftedWell 0) (massSI shiftedWell) actionSI =
    (boxDirichletGrid shiftedWell).hamiltonianMatrix :=
  boxControlHamiltonian_eq_adoptedHamiltonian shiftedWell
example : boxRetainedMatrix = (boxDirichletGrid shiftedWell).modeMatrix.submatrix id
    (Fin.castLE (show 3 ≤ 8 by decide)) := boxRetainedMatrix_eq_fullModeMatrix_columns shiftedWell
example : boxRetainedMatrixᴴ * (boxDirichletGrid shiftedWell).hamiltonianMatrix * boxRetainedMatrix =
    boxRetainedEnergyMatrix (sideLengthSI shiftedWell 0) (massSI shiftedWell) actionSI :=
  boxRetainedMatrix_compression_adopted shiftedWell
example : boxRetainedSpace ≠ ⊤ := boxRetainedSpace_ne_top
example : (boxDirichletGrid shiftedWell).evolutionMatrix 0 = 1 :=
  (boxDirichletGrid shiftedWell).evolutionMatrix_zero

noncomputable def squareWell : QuantumMechanics.InfiniteSquareWell 2 where
  m := 2
  hm := by norm_num
  lower := ![-2, 1]
  upper := ![1, 4]
  h_bounds := by intro a; fin_cases a <;> norm_num
abbrev squareGrid : RectangularDirichletGrid squareWell := ⟨fun _ => 3, by intro a; decide⟩

example : Fintype.card (RectangularGrid squareGrid.interiorCount) = 9 := by decide
example : (squareGrid.interiorPositionSI (![0, 2] : Fin 2 → Fin 3)).val 0 = -(5 / 4 : ℝ) := by
  norm_num [RectangularDirichletGrid.interiorPositionSI, rectangularGridPosition_apply,
    sideLengthSI, squareWell]
example : (squareGrid.interiorPositionSI (![0, 2] : Fin 2 → Fin 3)).val 1 = 13 / 4 := by
  norm_num [RectangularDirichletGrid.interiorPositionSI, rectangularGridPosition_apply,
    sideLengthSI, squareWell]
example (j : RectangularGrid squareGrid.interiorCount) (a : Fin 2) :
    (squareGrid.interiorPositionSI j).val a = (squareGrid.axisGrid a).interiorPoint (j a) :=
  squareGrid.interiorPositionSI_eq_axisPoint j a
example (v : EuclideanSpace ℂ (RectangularGrid squareGrid.interiorCount))
    (j : RectangularGrid squareGrid.interiorCount) :
    squareGrid.hamiltonian v j = ∑ a, ∑ r : Fin (squareGrid.interiorCount a),
      (squareGrid.axisGrid a).hamiltonianMatrix (j a) r * v (Function.update j a r) :=
  squareGrid.hamiltonian_apply v j
example (v : EuclideanSpace ℂ (RectangularGrid squareGrid.interiorCount)) :
    squareGrid.hamiltonianMatrix *ᵥ v.ofLp = (squareGrid.hamiltonian v).ofLp :=
  squareGrid.hamiltonianMatrix_mulVec v
example : squareGrid.modeEnergy (![0, 1] : Fin 2 → Fin 3) =
    squareGrid.modeEnergy (![1, 0] : Fin 2 → Fin 3) := by
  norm_num [RectangularDirichletGrid.modeEnergy, rectangularEnergyLevel_val, Fin.sum_univ_two,
    sideLengthSI, squareWell]
  exact add_comm _ _
example : inner ℂ (rectangularSineMode squareGrid.interiorCount (![0, 1] : Fin 2 → Fin 3))
    (rectangularSineMode squareGrid.interiorCount (![1, 0] : Fin 2 → Fin 3)) = 0 := by
  exact (orthonormal_rectangularSineMode squareGrid.interiorCount).inner_eq_zero (by decide)
example (k : RectangularGrid squareGrid.interiorCount) :
    squareGrid.hamiltonian (rectangularSineMode squareGrid.interiorCount k) =
      ((rectangularEnergyLevel squareGrid.interiorCount (sideLengthSI squareWell)
        (massSI squareWell) actionSI k).val : ℂ) •
          rectangularSineMode squareGrid.interiorCount k :=
  squareGrid.hamiltonian_apply_sineMode k
example : squareGrid.modeMatrix ∈ Matrix.unitaryGroup (RectangularGrid squareGrid.interiorCount) ℂ :=
  squareGrid.modeMatrix_mem_unitaryGroup
example : squareGrid.hamiltonianMatrix = squareGrid.modeMatrix *
    Matrix.diagonal (fun k => (squareGrid.modeEnergy k : ℂ)) * squareGrid.modeMatrixᴴ :=
  squareGrid.hamiltonianMatrix_spectralDecomposition

noncomputable def cubeWell : QuantumMechanics.InfiniteSquareWell 3 where
  m := 1
  hm := by norm_num
  lower := ![-1, 0, 2]
  upper := ![1, 2, 4]
  h_bounds := by intro a; fin_cases a <;> norm_num
abbrev cubeGrid : RectangularDirichletGrid cubeWell := ⟨fun _ => 1, by intro a; decide⟩
example : Fintype.card (RectangularGrid cubeGrid.interiorCount) = 1 := by decide
example : cubeGrid.hamiltonianMatrix = cubeGrid.modeMatrix *
    Matrix.diagonal (fun k => (cubeGrid.modeEnergy k : ℂ)) * cubeGrid.modeMatrixᴴ :=
  cubeGrid.hamiltonianMatrix_spectralDecomposition
example (j : RectangularGrid cubeGrid.interiorCount) (a : Fin 3) :
    cubeWell.lower a < (cubeGrid.interiorPositionSI j).val a ∧
      (cubeGrid.interiorPositionSI j).val a < cubeWell.upper a :=
  cubeGrid.interiorPositionSI_between j a

end InfiniteSquareWellSpectralControls
