import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.RectangularProblem

/-! Construction must expose actual geometry/Hermiticity without importing local spectral analysis. -/
open Lean Elab Command
open ProjectKoios.QuantumMechanics.InfiniteSquareWell

run_cmd do
  let env ← getEnv
  for name in #[`ProjectKoios.QuantumMechanics.FiniteDifference.exponentialMode,
      `ProjectKoios.QuantumMechanics.FiniteDifference.finiteAntisymmetricExponentialMode,
      `ProjectKoios.QuantumMechanics.Piab1d.map_dirichletHamiltonian_eq_smul_negativeDirichletDifferenceMatrix,
      `ProjectKoios.QuantumMechanics.Piab1d.periodicCornerCorrection_eq_map_cyclicCornerCoupling,
      `ProjectKoios.QuantumMechanics.InfiniteSquareWell.DirichletGrid.mode,
      `ProjectKoios.QuantumMechanics.InfiniteSquareWell.DirichletGrid.modeEnergy,
      `ProjectKoios.QuantumMechanics.InfiniteSquareWell.DirichletGrid.hamiltonianMatrix_mulVec_mode,
      `ProjectKoios.QuantumMechanics.Piab1d.dirichletSineBasis,
      `ProjectKoios.OrthonormalBasis.toMatrix_eq_diagonal_of_apply_eq_smul] do
    if env.contains name then
      throwError "Construction unexpectedly exposes spectral declaration {name}"
  logInfo "Construction-only import exposes no local mode/eigenbasis/spectral endpoint"

namespace InfiniteSquareWellConstructionControls
variable {Q : QuantumMechanics.InfiniteSquareWell 1} (G : DirichletGrid Q)

example : G.hamiltonianMatrix.IsHermitian := G.hamiltonianMatrix_isHermitian
example : 0 < G.spacing := G.spacing_pos
example (j : Fin G.interiorCount) :
    Q.lower 0 < G.interiorPoint j ∧ G.interiorPoint j < Q.upper 0 :=
  G.interiorPoint_between j
example : G.hamiltonianMatrix = G.kineticMatrix := G.hamiltonianMatrix_eq_kineticMatrix

end InfiniteSquareWellConstructionControls
