/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Mathematics.Analysis.InnerProductSpace.PiL2
public import ProjectKoios.Mathematics.Analysis.InnerProductSpace.Spectrum
public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.SineBasis
public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.RectangularProblem

/-!
# Spectral analysis of the constructed rectangular finite well

The prescribed full product basis diagonalizes the independently constructed Dirichlet parent.

## i. Overview

`RectangularProblem` owns grid, geometry and the actual axis-stencil sum. This separate spectral
layer owns actual product coefficients, normalization, full span, tagged energy values and their
eigen-equations. Existing `PIABND-RECT-*` declarations retain their exact namespaces, IDs,
propositions and proof bodies across this ownership split. It is not a second well construction. The adopted parent is first shown to act intrinsically
on actual product states, then the shared Mathlib-only eigenbasis bridge performs diagonal
coordinate representation and full reconstruction, without repeated model-specific entry expansion.

Generic finite product-vector geometry stays under the Mathlib-shaped `Mathematics` owner. Native
EuclideanSpace, OrthonormalBasis, basis matrices and linear-map representations are reused. Equal
total energies are permitted: tuple labels are not a sorted spectrum or a retained cutoff rule.

Prospective reusable placement is PhyslibAlpha,
`QuantumMechanics/InfiniteSquareWell/FiniteDifference/RectangularSpectrum.lean`, namespace
`QuantumMechanics.InfiniteSquareWell`; retained benchmark and SI audit bindings stay local. No
upstream contribution is performed by this source consolidation.

## ii. Key results

- `rectangularSine_spectralData`: complete actual normalized product eigenbasis.
- `RectangularDirichletGrid.hamiltonianMatrix_spectralDecomposition`: full reconstruction of the
  same adopted well's finite parent, rather than an unrelated parameterized Hamiltonian.

## iii. Table of contents

- A. Proof schematic
- B. Preserved actual product modes and basis
- C. Tagged finite energies and eigen-equations
- D. Full reconstruction of the adopted parent

## iv. References

- Original finite product extension `AUD-SRC-070` and unchanged one-dimensional sine/units APIs.
- Actual model/parameter consolidation `AUD-SRC-071`; complete finite spectral companions.

## A. Proof schematic

```mermaid
flowchart TD
    model["Existing adopted well and actual finite parent<br/>constructed independently of modes"]
    one["Proved actual 1D normalized modes and energy equations"]
    product["Finite product inner-product factorization"]
    basis["Prescribed complete orthonormal product basis"]
    eigen["Actual parent acts by the finite additive energies"]
    unitary["Full square unitary coordinate change U"]
    shared["MATH-EIGENBASIS-LEM-001/002/003<br/>Shared native coordinate representation"]
    reconstruction["The same actual H = U diag(E) Uᴴ"]
    one --> basis
    product --> basis
    model --> eigen
    basis --> eigen
    basis --> unitary
    eigen --> shared
    unitary --> shared
    shared --> reconstruction
```

The independent-axis rectangular model has no periodic wrapping or oblique mixed derivatives.
Energy coordinates use the stated common input/SI context; the actual tagged covariance is not
runtime unit authentication. Empty/zero algebraic cases are distinguished from physical
admissibility. These results prove no continuum tensor/state/measure/domain transport, numerical
convergence, native sorted-spectrum identity or degeneracy-cut policy. Full square U is not the
proper retained synthesis J; retained compression remains a third layer.

## B. Preserved actual product modes and basis
-/

@[expose] public section
open scoped BigOperators Matrix ComplexConjugate
open Dimension UnitDependent
open ProjectKoios.QuantumMechanics.Piab1d

namespace ProjectKoios.QuantumMechanics.PiabNd

variable {A : Type} [Fintype A] [DecidableEq A]


/--
Construct actual finite rectangular sine modes by multiplying the proved one-dimensional columns.

Project Koios declaration ID: `PIABND-RECT-DEF-003`.

Each axis uses its own grid count and admissible mode label. Coefficients are dimensionless
complex counting coordinates, not physical sampled wavefunction amplitudes.
-/
noncomputable def rectangularSineMode (N : A → ℕ) (k : RectangularGrid N) : EuclideanSpace ℂ (RectangularGrid N) :=
  ProjectKoios.EuclideanSpace.piProduct fun a => dirichletSineMode (N a) (k a)
omit [DecidableEq A] in
/--
Expose the prescribed product of actual one-dimensional source coefficients.

Project Koios declaration ID: `PIABND-RECT-LEM-004`.

No unspecified product basis or phase convention replaces this coefficient formula.
-/
lemma rectangularSineMode_apply (N : A → ℕ) (k j : RectangularGrid N) :
    rectangularSineMode N k j = ∏ a, dirichletSineMode (N a) (k a) (j a) := rfl
/--
The actual rectangular product modes are orthonormal.

Project Koios declaration ID: `PIABND-RECT-LEM-005`.

The generic finite inner-product factorization consumes the already proved one-dimensional
families; distinct total energies are not assumed.
-/
lemma orthonormal_rectangularSineMode (N : A → ℕ) : Orthonormal ℂ (rectangularSineMode N) :=
  ProjectKoios.EuclideanSpace.orthonormal_piProduct (fun a => dirichletSineMode (N a)) (fun a => orthonormal_dirichletSineMode (N a))
/--
The actual product modes span the complete finite coefficient space.

Project Koios declaration ID: `PIABND-RECT-LEM-006`.

Their label inventory is the same finite product type as the coordinates, so orthonormal
independence has the exact required complex cardinality.
-/
lemma span_rectangularSineMode (N : A → ℕ) : Submodule.span ℂ (Set.range (rectangularSineMode N)) = ⊤ :=
  (orthonormal_rectangularSineMode N).linearIndependent.span_eq_top_of_card_eq_finrank' (by simp)
/--
Package the proved product family as a native orthonormal basis.

Project Koios declaration ID: `PIABND-RECT-DEF-004`.

Actual orthonormality and full span populate the constructor. No final completeness or isometry
package is supplied as an input.
-/
noncomputable def rectangularSineBasis (N : A → ℕ) : OrthonormalBasis (RectangularGrid N) ℂ (EuclideanSpace ℂ (RectangularGrid N)) :=
  OrthonormalBasis.mk (orthonormal_rectangularSineMode N) (span_rectangularSineMode N).ge
/--
The native basis retains the prescribed product-mode columns exactly.

Project Koios declaration ID: `PIABND-RECT-LEM-007`.

Tuple labels are not silently sorted by total energy or rephased.
-/
lemma rectangularSineBasis_apply (N : A → ℕ) (k : RectangularGrid N) : rectangularSineBasis N k = rectangularSineMode N k :=
  congrFun (OrthonormalBasis.coe_mk _ _) k
/-! ## C. Tagged finite energies and eigen-equations -/

/--
Add the actual axis energy-tagged finite levels in their common energy dimension.

Project Koios declaration ID: `PIABND-RECT-DEF-007`.

These are finite sine-dispersion energies, not the continuum quantum-number-squared formula. Tuple
labels may have equal or non-lexicographically ordered energies.
-/
noncomputable def rectangularEnergyLevel (N : A → ℕ) (L : A → WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (act : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) (k : RectangularGrid N) :
    WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹ * T𝓭⁻¹) ℝ :=
  ∑ a, dirichletEnergyLevelWithUnits (N a) (L a) m act (k a)
/--
Numerical extraction of a tagged product-mode energy is the sum of axis coordinates.

Project Koios declaration ID: `PIABND-RECT-LEM-010`.

The proof uses the actual additive quantity structure; no unrelated real scalar is silently
promoted to an energy.
-/
lemma rectangularEnergyLevel_val (N : A → ℕ) (L : A → WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (act : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) (k : RectangularGrid N) :
    (rectangularEnergyLevel N L m act k).val = ∑ a, (dirichletEnergyLevelWithUnits (N a) (L a) m act (k a)).val := by
  have h (s : Finset A) : (∑ a ∈ s, dirichletEnergyLevelWithUnits (N a) (L a) m act (k a)).val =
      ∑ a ∈ s, (dirichletEnergyLevelWithUnits (N a) (L a) m act (k a)).val := by
    induction s using Finset.induction_on with
    | empty => simp
    | @insert a s ha ih => simp [ha, ih]
  exact h Finset.univ
omit [DecidableEq A] in
/--
Consistent conversion of all side lengths, common mass and action gives the energy conversion law.

Project Koios declaration ID: `PIABND-RECT-LEM-011`.

Native linear unit conversion commutes with the finite sum of the individually coherent axis
levels. This is not continuum coordinate or state transport.
-/
lemma rectangularEnergyLevel_scaleUnit (u v : LTMCTUnitChoices) (N : A → ℕ) (L : A → WithDim L𝓭 ℝ)
    (m : WithDim M𝓭 ℝ) (act : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) (k : RectangularGrid N) :
    rectangularEnergyLevel N (fun a => scaleUnit u v (L a)) (scaleUnit u v m) (scaleUnit u v act) k =
      scaleUnit u v (rectangularEnergyLevel N L m act k) := by
  unfold rectangularEnergyLevel
  simp_rw [dirichletEnergyLevelWithUnits_scaleUnit]
  exact (map_sum (LinearUnitDependent.scaleUnitLinear u v) _ _).symm
/-! Actual finite parent eigen-equations. -/

/--
Each actual product mode is an eigenvector of each lifted axis stencil.

Project Koios declaration ID: `PIABND-RECT-LEM-012`.

Separating the updated coordinate factors reduces the action to the proved one-dimensional unit-
aware eigen-equation, without division by mode entries.
-/
lemma rectangularAxisHamiltonian_sineMode (N : A → ℕ) (L : A → WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (act : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) (a : A) (k : RectangularGrid N) :
    rectangularAxisHamiltonian N L m act a (rectangularSineMode N k) =
      ((dirichletEnergyLevelWithUnits (N a) (L a) m act (k a)).val : ℂ) • rectangularSineMode N k := by
  ext j
  change (∑ r : Fin (N a),
    ((dirichletHamiltonianWithUnits (N a) (L a) m act).val.map Complex.ofReal) (j a) r *
      ProjectKoios.EuclideanSpace.piProduct (fun b => dirichletSineMode (N b) (k b)) (Function.update j a r)) = _
  simp_rw [ProjectKoios.EuclideanSpace.piProduct_update, ← mul_assoc]
  rw [← Finset.sum_mul]
  have h := congrFun (map_dirichletHamiltonianWithUnits_mulVec_dirichletSineMode
    (N a) (L a) m act (k a)) (j a)
  change (∑ r : Fin (N a), _ * _) = _ at h
  rw [h]
  change (_ * _) * _ = _ * ProjectKoios.EuclideanSpace.piProduct (fun b => dirichletSineMode (N b) (k b)) j
  simp only [ProjectKoios.EuclideanSpace.piProduct, WithLp.ofLp_toLp]
  rw [← Finset.mul_prod_erase Finset.univ
    (fun b => dirichletSineMode (N b) (k b) (j b)) (Finset.mem_univ a)]
  exact mul_assoc _ _ _
/--
The actual rectangular Hamiltonian acts on a product mode by the sum of its tagged axis energies.

Project Koios declaration ID: `PIABND-RECT-LEM-013`.

Linearity and the axis equations prove the full finite eigen-equation; no diagonalization endpoint
is assumed as the Hamiltonian definition.
-/
lemma rectangularHamiltonian_sineMode (N : A → ℕ) (L : A → WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (act : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) (k : RectangularGrid N) :
    rectangularHamiltonian N L m act (rectangularSineMode N k) = ((rectangularEnergyLevel N L m act k).val : ℂ) • rectangularSineMode N k := by
  simp only [rectangularHamiltonian, LinearMap.sum_apply, rectangularAxisHamiltonian_sineMode, rectangularEnergyLevel_val, Complex.ofReal_sum,
    Finset.sum_smul]
/--
The prescribed product modes form a complete orthonormal eigenbasis of the actual finite
rectangular parent.

Project Koios declaration ID: `PIABND-RECT-THM-001`.

The conclusion simultaneously gives orthonormality, actual full span and every additive-energy
eigen-equation. It permits algebraic empty/zero-scale cases, not physical admissibility or a
native ordered spectrum, degeneracy-cut rule, runtime result or continuum realization.
-/
theorem rectangularSine_spectralData (N : A → ℕ) (L : A → WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (act : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) :
    Orthonormal ℂ (rectangularSineMode N) ∧ Submodule.span ℂ (Set.range (rectangularSineMode N)) = ⊤ ∧
    ∀ k, rectangularHamiltonian N L m act (rectangularSineMode N k) = ((rectangularEnergyLevel N L m act k).val : ℂ) • rectangularSineMode N k :=
  ⟨orthonormal_rectangularSineMode N, span_rectangularSineMode N, rectangularHamiltonian_sineMode N L m act⟩

end ProjectKoios.QuantumMechanics.PiabNd

/-! ## D. Full reconstruction of the adopted parent -/
namespace ProjectKoios.QuantumMechanics.InfiniteSquareWell.RectangularDirichletGrid
open ProjectKoios.QuantumMechanics.PiabNd
variable {d : ℕ} {Q : _root_.QuantumMechanics.InfiniteSquareWell d}
    (G : RectangularDirichletGrid Q)

/-- The actual adopted rectangular parent acts intrinsically on its prescribed product states.

Project Koios declaration ID: `FM-ISW-RECT-LEM-008`.

This precedes coordinate representation: the independently constructed parent and exact additive
energy readout supply the same product eigen-equations, including energy degeneracy. -/
lemma hamiltonian_apply_sineMode (k : RectangularGrid G.interiorCount) :
    G.hamiltonian (rectangularSineMode G.interiorCount k) =
      ((rectangularEnergyLevel G.interiorCount (sideLengthSI Q) (massSI Q) actionSI k).val : ℂ) •
        rectangularSineMode G.interiorCount k :=
  rectangularHamiltonian_sineMode G.interiorCount (sideLengthSI Q) (massSI Q) actionSI k

/-- The canonical finite matrix representation of the independently constructed adopted parent.

Project Koios declaration ID: `FM-ISW-RECT-DEF-006`.

The product-grid labels are unchanged; no numerical flattening or desired diagonal is introduced. -/
noncomputable def hamiltonianMatrix :
    Matrix (RectangularGrid G.interiorCount) (RectangularGrid G.interiorCount) ℂ :=
  LinearMap.toMatrix (EuclideanSpace.basisFun (RectangularGrid G.interiorCount) ℂ).toBasis
    (EuclideanSpace.basisFun (RectangularGrid G.interiorCount) ℂ).toBasis G.hamiltonian

/-- The finite product-mode energies at this adopted well's actual bound parameters.

Project Koios declaration ID: `FM-ISW-RECT-DEF-007`.

These extracted SI energy coordinates are finite sine-dispersion sums, not continuum levels or
sorted tuple labels; the action and mass are the ones already used in the constructed parent. -/
noncomputable def modeEnergy (k : RectangularGrid G.interiorCount) : ℝ :=
  (rectangularEnergyLevel G.interiorCount (sideLengthSI Q) (massSI Q) actionSI k).val

/-- The entire prescribed orthonormal product basis in canonical interior-grid coordinates.

Project Koios declaration ID: `FM-ISW-RECT-DEF-008`.

This is a full square coordinate change, not a selected-column retained synthesis matrix. -/
noncomputable def modeMatrix :
    Matrix (RectangularGrid G.interiorCount) (RectangularGrid G.interiorCount) ℂ :=
  (EuclideanSpace.basisFun (RectangularGrid G.interiorCount) ℂ).toBasis.toMatrix
    (rectangularSineBasis G.interiorCount)

/-- The matrix readout acts exactly as the constructed operator on every finite state.

Project Koios declaration ID: `FM-ISW-RECT-LEM-003`.

This is native basis representation of the same parent, not merely agreement on requested energies. -/
lemma hamiltonianMatrix_mulVec (v : EuclideanSpace ℂ (RectangularGrid G.interiorCount)) :
    G.hamiltonianMatrix *ᵥ v.ofLp = (G.hamiltonian v).ofLp := by
  exact LinearMap.toMatrix_mulVec_repr
    (EuclideanSpace.basisFun (RectangularGrid G.interiorCount) ℂ).toBasis
    (EuclideanSpace.basisFun (RectangularGrid G.interiorCount) ℂ).toBasis G.hamiltonian v

/-- Every full mode-matrix column is the already proved actual normalized product vector.

Project Koios declaration ID: `FM-ISW-RECT-LEM-004`.

Its phase, coordinate slots and product labels are preserved; labels do not prescribe energy order. -/
lemma modeMatrix_apply (i j : RectangularGrid G.interiorCount) :
    G.modeMatrix i j = rectangularSineMode G.interiorCount j i := by
  rw [modeMatrix, Module.Basis.toMatrix_apply, rectangularSineBasis_apply]
  rfl

/-- The complete product-mode coordinate change is unitary, including at energy degeneracy.

Project Koios declaration ID: `FM-ISW-RECT-LEM-005`.

Square unitarity uses completeness and actual product orthonormality, not distinct energies or a
chosen order; it gives the ambient inverse that a proper retained frame does not have. -/
lemma modeMatrix_mem_unitaryGroup :
    G.modeMatrix ∈ Matrix.unitaryGroup (RectangularGrid G.interiorCount) ℂ :=
  (EuclideanSpace.basisFun (RectangularGrid G.interiorCount) ℂ).toMatrix_orthonormalBasis_mem_unitary _

/-- The actual adopted parent intertwines the full column matrix with its finite energy diagonal.

Project Koios declaration ID: `FM-ISW-RECT-LEM-006`.

The actual intrinsic product-state equation is transported by the shared native-basis bridge.
No different Hamiltonian or coordinate basis is selected after the spectrum. -/
lemma hamiltonianMatrix_mul_modeMatrix :
    G.hamiltonianMatrix * G.modeMatrix =
      G.modeMatrix * Matrix.diagonal (fun k => (G.modeEnergy k : ℂ)) := by
  simpa only [hamiltonianMatrix, modeMatrix, OrthonormalBasis.coe_toBasis] using
    ProjectKoios.Module.Basis.matrix_intertwining
      (EuclideanSpace.basisFun (RectangularGrid G.interiorCount) ℂ).toBasis
      (rectangularSineBasis G.interiorCount).toBasis G.hamiltonian (fun k => (G.modeEnergy k : ℂ))
      (fun k => by simpa only [OrthonormalBasis.coe_toBasis, rectangularSineBasis_apply, modeEnergy]
        using G.hamiltonian_apply_sineMode k)

/-- The same adopted rectangular finite Hamiltonian has its full prescribed unitary reconstruction.

Project Koios declaration ID: `FM-ISW-RECT-THM-001`.

This is an exact matrix equality for the independently constructed coordinate-update parent.
Degeneracy is allowed; no energy-sorted cutoff, retained reduction, continuum or runtime bridge is
asserted. The well's actual widths, mass and declared SI scalar action remain fixed throughout. -/
theorem hamiltonianMatrix_spectralDecomposition :
    G.hamiltonianMatrix = G.modeMatrix *
      Matrix.diagonal (fun k => (G.modeEnergy k : ℂ)) * G.modeMatrixᴴ := by
  simpa only [hamiltonianMatrix, modeMatrix] using
    ProjectKoios.OrthonormalBasis.toMatrix_eq_basisToMatrix_diagonal_conjTranspose_of_apply_eq_smul
      (EuclideanSpace.basisFun (RectangularGrid G.interiorCount) ℂ)
      (rectangularSineBasis G.interiorCount) G.hamiltonian (fun k => (G.modeEnergy k : ℂ))
      (fun k => by simpa only [rectangularSineBasis_apply, modeEnergy] using
        G.hamiltonian_apply_sineMode k)

end ProjectKoios.QuantumMechanics.InfiniteSquareWell.RectangularDirichletGrid
