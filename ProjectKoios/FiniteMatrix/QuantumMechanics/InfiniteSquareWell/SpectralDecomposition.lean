/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Mathematics.Analysis.InnerProductSpace.Spectrum
public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.WellParameters
public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.SineBasis

/-!
# Full spectral decomposition of the constructed finite well

The actual existing Hamiltonian is reconstructed from its complete normalized sine columns.

## i. Overview

`DirichletProblem` owns construction of the adopted well's finite Hamiltonian. This spectral layer
uses that exact object, not a second well model or an assumed diagonalization endpoint. The
previously proved normalized complete sine basis gives a square unitary change of coordinates.
Explicit parameter, energy and old-mode normalization correspondences connect all ingredients to
the existing `DirichletGrid`. The original unnormalized mode, energy and canonical eigen-equation
now belong to this analysis module with their exact names, IDs and proof bodies unchanged, so the
construction imports no local spectrum. Actual normalized action is established intrinsically
before shared native-basis matrix representation; no matrix-coordinate expansion is repeated here.

Prospective reusable placement is PhyslibAlpha,
`QuantumMechanics/InfiniteSquareWell/FiniteDifference/SpectralDecomposition.lean`, namespace
`QuantumMechanics.InfiniteSquareWell`; SI-specific Koios bindings remain local. No upstream port is
performed or authorized by that placement intent.

## ii. Key results

- `DirichletGrid.mode_ne_zero`, `hamiltonianMatrix_mulVec_mode`: preserved physical canonical modes.
- `DirichletGrid.typedEnergy_eq_modeEnergy`: the actual energy coordinates coincide.
- `DirichletGrid.hamiltonianMatrix_apply_normalizedSineMode`: actual intrinsic normalized action.
- `DirichletGrid.normalizedSineMode_eq_smul_mode`: the old sine mode's exact normalization factor.
- `DirichletGrid.modeMatrix_mem_unitaryGroup`: full square basis, not a tall retained frame.
- `DirichletGrid.hamiltonianMatrix_spectralDecomposition`: the actual construction is `U D Uᴴ`.

## iii. Table of contents

- A. Proof schematic
- B. Preserved physical canonical modes and eigen-equations
- C. Intrinsic normalized action and matrix representation

## iv. References

- Existing finite construction, `PIAB1D-SINE-THM-001` and native Mathlib basis matrices/unitarity.
- `AUD-SRC-071`; complete construction/spectral integration companion under this same owner.

## A. Proof schematic

```mermaid
flowchart TD
    construction["Existing adopted well and DirichletGrid Hamiltonian"]
    parameters["Proved actual parameter/matrix equality<br/>explicit SI specialization"]
    basis["Previously proved complete normalized sine basis"]
    energy["LEM-001/002<br/>Existing energy and old-mode normalization correspondence"]
    unitary["DEF-001; LEM-003/004<br/>Prescribed square unitary mode matrix"]
    intrinsic["LEM-006<br/>Actual intrinsic normalized action T(u_k) = E_k u_k"]
    shared["Shared MATH-EIGENBASIS-LEM-001/002/003<br/>Diagonal coordinates and native basis-change reconstruction"]
    eigen["LEM-005<br/>The same actual H satisfies HU = UD"]
    reconstruct["FM-ISW-SPECTRAL-THM-001<br/>The same constructed H = UDUᴴ"]
    construction --> parameters
    parameters --> energy
    basis --> unitary
    energy --> intrinsic
    construction --> intrinsic
    basis --> intrinsic
    intrinsic --> shared
    unitary --> shared
    shared --> eigen
    shared --> reconstruct
```

Abbreviated IDs have prefix `FM-ISW-SPECTRAL-`. Full reconstruction does not choose a retained
subset or identify a continuum operator, runtime eigensystem, sorted spectrum or spectral measure.
The construction's explicit SI interpretation is unchanged; legacy scalar constants are not
silently promoted to authenticated dimensionful/runtime data.
-/

@[expose] public section
open scoped BigOperators Matrix ComplexConjugate
open ProjectKoios.QuantumMechanics.Piab1d
open ProjectKoios.QuantumMechanics.FiniteDifference

namespace ProjectKoios.QuantumMechanics.InfiniteSquareWell.DirichletGrid
variable {Q : _root_.QuantumMechanics.InfiniteSquareWell 1} (G : DirichletGrid Q)

/-! ## B. Preserved physical canonical modes and eigen-equations -/

/-- Sampled sine mode with physical mode number `k.val + 1`; not normalized to unit norm.

Project Koios declaration ID: `FM-ISW-DEF-007`. -/
noncomputable def mode (k : Fin G.interiorCount) : Fin G.interiorCount → ℂ :=
  normalizedDirichletExponentialModeVector G.interiorCount
    (dirichletPhase G.interiorCount (k.val + 1))

/-- Exact discrete mode energy, in joules in SI. The physical mode number is `k.val + 1`.

Project Koios declaration ID: `FM-ISW-DEF-008`. -/
noncomputable def modeEnergy (k : Fin G.interiorCount) : ℝ :=
  (Constants.ℏ : ℝ) ^ 2 / (2 * Q.m) / G.spacing ^ 2 *
    (2 - 2 * Real.cos (dirichletPhaseAngle G.interiorCount (k.val + 1)))

/-- The allowed canonical modes are nonzero, without treating them as unit-normalized.

Project Koios declaration ID: `FM-ISW-LEM-004`.

The proved normalized sine state's nonvanishing and exact scaling identity already imply this;
no new exponential/trigonometric argument or nonzero scalar cancellation is needed. -/
lemma mode_ne_zero (k : Fin G.interiorCount) : G.mode k ≠ 0 := by
  intro h
  apply dirichletSineMode_ne_zero G.interiorCount k
  apply WithLp.ofLp_injective 2
  change (dirichletSineMode G.interiorCount k).ofLp = 0
  rw [dirichletSineMode_eq_smul_canonicalMode]
  change _ • G.mode k = 0
  rw [h, smul_zero]

/-- The exact finite Hamiltonian acts on the canonical mode by its discrete energy.

Project Koios declaration ID: `FM-ISW-THM-001`. No assertion about a continuum spectrum is made. -/
theorem hamiltonianMatrix_mulVec_mode (k : Fin G.interiorCount) :
    G.hamiltonianMatrix.mulVec (G.mode k) = (G.modeEnergy k : ℂ) • G.mode k := by
  rw [G.hamiltonianMatrix_eq_kineticMatrix]
  simpa only [kineticMatrix, mode, modeEnergy, neg_neg] using
    map_dirichletHamiltonian_mulVec_canonicalMode_cosine G.interiorCount (k.val + 1) G.spacing
      (-((Constants.ℏ : ℝ) ^ 2 / (2 * Q.m))) (ne_of_gt G.spacing_pos)


/-! ## C. Intrinsic normalized action and matrix representation -/

/-- The tagged finite level at the adopted parameters equals the constructed well's own energy.

Project Koios declaration ID: `FM-ISW-SPECTRAL-LEM-001`.

The exact width/spacing factor, mass and scalar reduced Planck constant match; no floating or
continuum spectrum correspondence is inferred. -/
lemma typedEnergy_eq_modeEnergy (k : Fin G.interiorCount) :
    (dirichletEnergyLevelWithUnits G.interiorCount (sideLengthSI Q 0) (massSI Q) actionSI k).val =
      G.modeEnergy k := by
  simp only [dirichletEnergyLevelWithUnits_val, boxEnergyScale_val, sideLengthSI, massSI, actionSI,
    modeEnergy, spacing, dirichletSineEigenvalue]
  field_simp

/-- The old constructed sine mode is multiplied by exactly the missing Euclidean normalizer.

Project Koios declaration ID: `FM-ISW-SPECTRAL-LEM-002`.

The established `mode` is not renamed or reinterpreted as unit-normalized; this proves its precise
relationship with the separately normalized full basis. -/
lemma normalizedSineMode_eq_smul_mode (k : Fin G.interiorCount) :
    (dirichletSineMode G.interiorCount k).ofLp =
      (Real.sqrt (2 / ((G.interiorCount : ℝ) + 1)) : ℂ) • G.mode k :=
  dirichletSineMode_eq_smul_canonicalMode G.interiorCount k

/-- The actual adopted parent acts intrinsically on each prescribed normalized sine state.

Project Koios declaration ID: `FM-ISW-SPECTRAL-LEM-006`.

The normalized states and actual parameter/energy correspondences are proved before introducing
matrix eigenbasis coordinates. The native linear map is everywhere defined on finite coefficients. -/
lemma hamiltonianMatrix_apply_normalizedSineMode (k : Fin G.interiorCount) :
    G.hamiltonianMatrix.toEuclideanLin (dirichletSineMode G.interiorCount k) =
      (G.modeEnergy k : ℂ) • dirichletSineMode G.interiorCount k := by
  apply WithLp.ofLp_injective 2
  change G.hamiltonianMatrix *ᵥ (dirichletSineMode G.interiorCount k).ofLp = _
  have h := map_dirichletHamiltonianWithUnits_mulVec_dirichletSineMode G.interiorCount
    (sideLengthSI Q 0) (massSI Q) actionSI k
  rw [G.typedHamiltonian_eq_hamiltonianMatrix, G.typedEnergy_eq_modeEnergy] at h
  exact h

/-- The complete normalized mode basis represented in the actual canonical interior coordinates.

Project Koios declaration ID: `FM-ISW-SPECTRAL-DEF-001`.

This square matrix contains every mode, unlike a proper retained-state synthesis matrix. -/
noncomputable def modeMatrix : Matrix (Fin G.interiorCount) (Fin G.interiorCount) ℂ :=
  (EuclideanSpace.basisFun (Fin G.interiorCount) ℂ).toBasis.toMatrix
    (dirichletSineBasis G.interiorCount)

/-- Every square mode-matrix column is the prescribed normalized sine vector.

Project Koios declaration ID: `FM-ISW-SPECTRAL-LEM-003`.

Native basis coordinates preserve its exact phase and index convention. -/
lemma modeMatrix_apply (i j : Fin G.interiorCount) :
    G.modeMatrix i j = dirichletSineMode G.interiorCount j i := by
  rw [modeMatrix, Module.Basis.toMatrix_apply, dirichletSineBasis_apply]
  rfl

/-- The actual full mode matrix is unitary on both sides.

Project Koios declaration ID: `FM-ISW-SPECTRAL-LEM-004`.

The native change of complete orthonormal bases gives square unitarity; a retained rank-three
isometry alone would not justify the ambient inverse identity used in reconstruction. -/
lemma modeMatrix_mem_unitaryGroup : G.modeMatrix ∈ Matrix.unitaryGroup (Fin G.interiorCount) ℂ :=
  (EuclideanSpace.basisFun (Fin G.interiorCount) ℂ).toMatrix_orthonormalBasis_mem_unitary _

/-- The constructed parent acts on those same full columns by its own existing energy diagonal.

Project Koios declaration ID: `FM-ISW-SPECTRAL-LEM-005`.

The proved intrinsic normalized action and native shared eigenbasis representation give the
matrix intertwining. No independent Hamiltonian is substituted for `hamiltonianMatrix`. -/
lemma hamiltonianMatrix_mul_modeMatrix :
    G.hamiltonianMatrix * G.modeMatrix =
      G.modeMatrix * Matrix.diagonal (fun k => (G.modeEnergy k : ℂ)) := by
  simpa only [modeMatrix, OrthonormalBasis.coe_toBasis,
    Matrix.toEuclideanLin_eq_toLin_orthonormal, LinearMap.toMatrix_toLin] using
    ProjectKoios.Module.Basis.matrix_intertwining
      (EuclideanSpace.basisFun (Fin G.interiorCount) ℂ).toBasis
      (dirichletSineBasis G.interiorCount).toBasis
      G.hamiltonianMatrix.toEuclideanLin (fun k => (G.modeEnergy k : ℂ))
      (fun k => by simpa only [OrthonormalBasis.coe_toBasis, dirichletSineBasis_apply] using
        G.hamiltonianMatrix_apply_normalizedSineMode k)

/-- The actual adopted well's finite Hamiltonian has the full prescribed unitary reconstruction.

Project Koios declaration ID: `FM-ISW-SPECTRAL-THM-001`.

This is a finite equality for the constructed operator and its own energy values. It proves neither
continuum realization nor a retained truncation, ordering/data authentication or scientific claim. -/
theorem hamiltonianMatrix_spectralDecomposition :
    G.hamiltonianMatrix = G.modeMatrix *
      Matrix.diagonal (fun k => (G.modeEnergy k : ℂ)) * G.modeMatrixᴴ := by
  simpa only [modeMatrix, Matrix.toEuclideanLin_eq_toLin_orthonormal,
    LinearMap.toMatrix_toLin] using
    ProjectKoios.OrthonormalBasis.toMatrix_eq_basisToMatrix_diagonal_conjTranspose_of_apply_eq_smul
      (EuclideanSpace.basisFun (Fin G.interiorCount) ℂ) (dirichletSineBasis G.interiorCount)
      G.hamiltonianMatrix.toEuclideanLin (fun k => (G.modeEnergy k : ℂ))
      (fun k => by simpa only [dirichletSineBasis_apply] using
        G.hamiltonianMatrix_apply_normalizedSineMode k)

end ProjectKoios.QuantumMechanics.InfiniteSquareWell.DirichletGrid
