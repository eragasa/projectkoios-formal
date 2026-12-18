/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.OperatorReduction.FrameRepresentation
public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.SpectralDecomposition

/-!
# Concrete retained-state control for the eight-coordinate box

The first three actual source states determine a semantic frame and a commuting orthogonal projector.

## i. Overview

This model-specific binding fixes the source case `D = 8`, `M = 3`. It specifies the retained
subspace as the complex span of the first three explicit normalized sine states, constructs a
native basis of that actual span, and only then constructs `FiniteFrame`. The matrix representation
uses the canonical ambient coordinate basis. Its columns, native synthesis, identity Gram matrix
and exact selected range are proved. No final isometry, projection or invariance package is assumed.

The owning subject is `FiniteMatrix/QuantumMechanics/InfiniteSquareWell`; the established semantic
namespace `ProjectKoios.QuantumMechanics.Piab1d` remains unchanged. This is a local finite-model
retention control, not a generic basis library or an upstream contribution. The final specialization
identifies its parent with the adopted well's actual constructed eight-node Hamiltonian and its
columns with the first three columns of that same full square mode matrix.
Native Mathlib span bases, induced inner products, matrix/adjoint range algebra and the existing
`OperatorReduction` representation APIs perform the reusable geometry. No alternate state, frame,
subspace or scalar carrier is introduced.

## ii. Key results

- `boxRetainedFrame_state`: actual semantic states are the prescribed first three sine vectors.
- `boxRetainedProjector_range`: the projector's range is exactly the declared proper selected span.
- `boxRetainedMatrix_compression`: the retained operator is exactly the three-level energy diagonal.
- `boxRetainedFrame_operatorMatrixElements`: the same diagonal is intrinsic state/operator pairing.
- `boxRetainedProjector_invariant`: actual Hermitian, idempotent, exact-range, commuting projection.
- `boxRetainedMatrix_eq_fullModeMatrix_columns`: selected columns of the same full mode matrix.
- `boxControlHamiltonian_eq_adoptedHamiltonian`: actual adopted-parent parameter correspondence.

## iii. Table of contents

- A. Conventions and scope
- B. Proof schematic
- C. Selected states, native basis and semantic frame
- D. Ambient matrix and projector
- E. Actual finite parent and retained energy diagonal
- F. Same adopted model, full basis and retained columns

## iv. References

- Working monograph at owner commit `678aa63193ca3292eeba5a39c10257f1cfa29fbc`,
  `appendices/D-particle-in-a-box-residuals.tex`, lines 158–223 (retention, compression) and
  258–272 (commutation); `chapters/quantum-states-and-operators.tex`, lines 738–797 (sine family).
  Exact bytes and dirty-state limits: `AUD-SRC-069`, preserving `AUD-SRC-066/068`.
- Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`,
  `LinearAlgebra/Basis/Basic.lean`, `Analysis/InnerProductSpace/{Subspace,PiL2,Adjoint}.lean`:
  `Module.Basis.span`, `orthonormal_span`, native orthonormal basis conversion and
  `LinearMap.range_self_comp_adjoint`.
- Complete companion: `PIAB1D-RETAINED-THM-001-concrete-mode-retention.tex`.

## A. Conventions and scope

Retained labels `0,1,2 : Fin 3` select ambient sine labels `0,1,2 : Fin 8`, hence source modes
`1,2,3`. The span and state coefficients are complex, with standard conjugate-first counting inner
product. `J` has shape eight-by-three; `P = J Jᴴ` acts on ambient coordinates, while `D = Jᴴ H J`
acts on retained coordinates. Conjugate transpose is essential. The projector is dimensionless;
`H` and `D` are explicit numerical readouts of energy in the same supplied unit context.

The first-three choice is the source spectral oracle/control, not a new selection algorithm. Under
positive length, mass and action, the earlier strict-order lemma gives increasing physical source
levels. At zero or negative algebraic scale this remains a prescribed invariant sector, not an
unqualified lowest-energy assertion. The selected space always has dimension three and is proper;
no rank-three claim for the compressed Hamiltonian is made at zero energy scale.

The finite Hamiltonian is everywhere defined. The parameterized results leave action free; the
final adopted-well specialization explicitly binds it to the construction's existing SI scalar ℏ.
Neither authenticates runtime columns/words, identifies Mathlib's decreasing eigenvalue list,
defines a continuum spectral projection or transports partial operator domains. Later observable,
fitting, residual-adapter and scientific acceptance obligations remain separate.

## B. Proof schematic

```mermaid
flowchart TD
    sine["Proved explicit sine basis<br/>first three admissible states in C⁸"]
    span["DEF-002/003; LEM-001/002<br/>Actual selected span and native orthonormal basis"]
    frame["DEF-004; LEM-003/004/005<br/>Semantic frame, exact states, dimension 3, proper space"]
    matrix["DEF-005; LEM-006/007/008<br/>Prescribed columns, synthesis, JᴴJ = I"]
    proj["DEF-006; LEM-009/010/011<br/>Hermitian idempotent P with actual selected range"]
    eig["LEM-012/013/014<br/>Actual Hermitian H and D, HJ = JD"]
    retained["LEM-015/017/018<br/>Coordinate compression, embedded operator, intrinsic pairings"]
    spectral["LEM-016; THM-001<br/>Adjoint intertwining yields PH = HP<br/>Concrete commuting orthogonal retention"]
    adopted["DEF-009; LEM-019/020/021<br/>Same adopted parent; actual first-three columns of full U"]
    sine --> span
    span --> frame
    frame --> matrix
    matrix --> proj
    sine --> eig
    eig --> retained
    matrix --> retained
    eig --> spectral
    proj --> spectral
    matrix --> adopted
    eig --> adopted
```

All abbreviated IDs have prefix `PIAB1D-RETAINED-`.

## C. Selected states, native basis and semantic frame
-/

@[expose] public section

open scoped BigOperators Matrix ComplexConjugate
open ProjectKoios.OperatorReduction

namespace ProjectKoios.QuantumMechanics.Piab1d

/--
Select exactly the first three prescribed sine states in the eight-coordinate box.

Project Koios declaration ID: `PIAB1D-RETAINED-DEF-001`.

A retained label `i : Fin 3` selects the ambient sine label with the same natural value, hence
source mode `i.val+1`. This is the source spectral oracle/control, not a runtime selection
algorithm.
-/
noncomputable def boxRetainedMode (i : Fin 3) : EuclideanSpace ℂ (Fin 8) :=
  dirichletSineMode 8 (i.castLE (by decide))
/--
The selected three actual source states are orthonormal.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-001`.

The proof restricts the already proved full sine family along the injective first-three index
inclusion; no Gram identity is supplied as an assumption.
-/
lemma orthonormal_boxRetainedMode : Orthonormal ℂ boxRetainedMode :=
  (orthonormal_dirichletSineMode 8).comp (Fin.castLE (by decide)) (Fin.castLE_injective _)
/--
Specify the selected subspace as the complex span of the actual first-three source states.

Project Koios declaration ID: `PIAB1D-RETAINED-DEF-002`.

This is the independently declared target range of the semantic frame, rather than a subspace
inferred from arbitrary matrix data.
-/
noncomputable def boxRetainedSpace : Submodule ℂ (EuclideanSpace ℂ (Fin 8)) := Submodule.span ℂ (Set.range boxRetainedMode)
/--
Construct a native orthonormal basis of the actual selected span.

Project Koios declaration ID: `PIAB1D-RETAINED-DEF-003`.

Native `Module.Basis.span` uses the proved linear independence, and the induced subspace inner
product preserves orthonormality. The full ambient basis is not passed off as a proper retained
basis.
-/
noncomputable def boxRetainedBasis : OrthonormalBasis (Fin 3) ℂ boxRetainedSpace :=
  (Module.Basis.span orthonormal_boxRetainedMode.linearIndependent).toOrthonormalBasis (by
    change Orthonormal ℂ (fun i => Module.Basis.span orthonormal_boxRetainedMode.linearIndependent i)
    simpa only [Module.Basis.span_apply] using orthonormal_span orthonormal_boxRetainedMode)
/--
The subspace basis includes into the ambient space as the prescribed selected states.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-002`.

The native span construction preserves each column exactly, without rephasing or permutation.
-/
lemma boxRetainedBasis_coe (i : Fin 3) : (boxRetainedBasis i : EuclideanSpace ℂ (Fin 8)) = boxRetainedMode i := by
  change ((((Module.Basis.span orthonormal_boxRetainedMode.linearIndependent).toOrthonormalBasis _ : Fin 3 → boxRetainedSpace) i) :
    EuclideanSpace ℂ (Fin 8)) = boxRetainedMode i
  rw [Module.Basis.coe_toOrthonormalBasis]
  exact Module.Basis.coe_span_apply _ i
/--
Build the semantic three-state frame with its actual geometry and exact selected range.

Project Koios declaration ID: `PIAB1D-RETAINED-DEF-004`.

Native `FiniteFrame.ofOrthonormalBasis` consumes the proved basis of the proper selected span, not
an assumed final isometry or an unauthenticated array.
-/
noncomputable def boxRetainedFrame : FiniteFrame ℂ boxRetainedSpace (Fin 3) := FiniteFrame.ofOrthonormalBasis boxRetainedBasis
/--
Each semantic frame state is exactly the selected source sine vector.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-003`.

This binds the model's state identity before any ambient matrix representation is chosen.
-/
lemma boxRetainedFrame_state (i : Fin 3) : boxRetainedFrame.state i = boxRetainedMode i := by
  rw [boxRetainedFrame, FiniteFrame.state_ofOrthonormalBasis, boxRetainedBasis_coe]
/--
The selected subspace has complex dimension exactly three.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-004`.

The dimension follows from the actual isometric frame and finite label count, independently of
physical energy scale.
-/
lemma finrank_boxRetainedSpace : Module.finrank ℂ boxRetainedSpace = 3 := by
  simpa using boxRetainedFrame.finrank_retainedSpace
/--
The selected three-state space is genuinely proper in the eight-coordinate ambient space.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-005`.

The exact dimension mismatch rules out accidentally constructing a full ambient frame.
-/
lemma boxRetainedSpace_ne_top : boxRetainedSpace ≠ ⊤ := by
  intro h
  have hr := finrank_boxRetainedSpace
  rw [h, finrank_top] at hr
  norm_num at hr
/-! ## D. Ambient matrix and projector -/

/--
Represent the actual retained frame in the canonical ambient coordinate basis.

Project Koios declaration ID: `PIAB1D-RETAINED-DEF-005`.

The resulting eight-by-three matrix is a representation of the already selected semantic states,
not their defining identity.
-/
noncomputable def boxRetainedMatrix : Matrix (Fin 8) (Fin 3) ℂ :=
  boxRetainedFrame.coordinateMatrix (EuclideanSpace.basisFun (Fin 8) ℂ)
/--
The representation matrix has exactly the prescribed selected sine columns.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-006`.

Ambient and retained labels use the canonical coordinate conventions, fixing both phase and order.
-/
lemma boxRetainedMatrix_apply (i : Fin 8) (j : Fin 3) : boxRetainedMatrix i j = boxRetainedMode j i := by
  rw [boxRetainedMatrix, FiniteFrame.coordinateMatrix_apply, boxRetainedFrame_state]
  rfl
/--
The actual retained representation has identity complex Gram matrix.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-007`.

This is derived from the semantic isometry through native adjoint/basis correspondence, not
assumed from numerical columns.
-/
lemma boxRetainedMatrix_gram : boxRetainedMatrixᴴ * boxRetainedMatrix = 1 :=
  boxRetainedFrame.coordinateMatrix_conjTranspose_mul_self _
/--
Native synthesis of the coordinate matrix is the actual semantic state embedding.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-008`.

The equality binds matrix action and exact-range frame geometry in the fixed finite ambient basis.
-/
lemma toEuclideanLin_boxRetainedMatrix : boxRetainedMatrix.toEuclideanLin = boxRetainedFrame.embedding.toLinearMap := by
  rw [Matrix.toEuclideanLin_eq_toLin_orthonormal]
  exact boxRetainedFrame.toLin_coordinateMatrix _
/--
Construct the dimensionless ambient projector from the actual retained state matrix.

Project Koios declaration ID: `PIAB1D-RETAINED-DEF-006`.

The construction is `J Jᴴ`, with conjugate transpose and fixed source coordinates; orthogonal-
projector properties and its exact range are proved below.
-/
noncomputable def boxRetainedProjector : Matrix (Fin 8) (Fin 8) ℂ :=
  boxRetainedMatrix * boxRetainedMatrixᴴ
/--
The selected ambient projector is Hermitian.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-009`.

Native conjugate-transpose algebra applies to the actual source-state matrix; no transpose-only
replacement is made.
-/
lemma boxRetainedProjector_isHermitian : boxRetainedProjector.IsHermitian := Matrix.isHermitian_mul_conjTranspose_self boxRetainedMatrix
/--
The selected ambient projector is idempotent.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-010`.

The proof uses the already derived identity Gram matrix, not an independent projection hypothesis.
-/
lemma boxRetainedProjector_idempotent : boxRetainedProjector * boxRetainedProjector = boxRetainedProjector := by
  simp only [boxRetainedProjector, Matrix.mul_assoc]
  rw [← Matrix.mul_assoc boxRetainedMatrixᴴ boxRetainedMatrix boxRetainedMatrixᴴ,
    boxRetainedMatrix_gram, Matrix.one_mul]
/--
The projector's native Euclidean linear-map range is exactly the declared selected span.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-011`.

Finite-dimensional adjoint range algebra and the proved state-embedding correspondence establish
actual range equality, not only containment or a matching dimension.
-/
lemma boxRetainedProjector_range : boxRetainedProjector.toEuclideanLin.range = boxRetainedSpace := by
  rw [boxRetainedProjector, Matrix.toLpLin_mul_same, Matrix.toEuclideanLin_conjTranspose_eq_adjoint,
    LinearMap.range_self_comp_adjoint, toEuclideanLin_boxRetainedMatrix]
  exact boxRetainedFrame.range_eq
/-! ## E. Actual finite parent and retained energy diagonal -/

open Dimension UnitDependent
/--
Extract and complexify the unit-aware eight-coordinate parent in one common unit context.

Project Koios declaration ID: `PIAB1D-RETAINED-DEF-007`.

This is the finite energy matrix's explicit numerical readout, not a new scalar field or continuum
operator. Supplied length, mass and action retain the earlier physical-admissibility and constant-
identity boundaries.
-/
noncomputable def boxControlHamiltonian (L : WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (a : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) : Matrix (Fin 8) (Fin 8) ℂ :=
  (dirichletHamiltonianWithUnits 8 L m a).val.map Complex.ofReal
/--
Read the first three energy-tagged source levels as a diagonal retained-coordinate matrix.

Project Koios declaration ID: `PIAB1D-RETAINED-DEF-008`.

All entries use the same physical inputs and unit context as the parent. The matrix is an energy-
coordinate readout, not a new coherent quantity construction.
-/
noncomputable def boxRetainedEnergyMatrix (L : WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (a : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) : Matrix (Fin 3) (Fin 3) ℂ :=
  Matrix.diagonal fun i => ((dirichletEnergyLevelWithUnits 8 L m a (i.castLE (by decide))).val : ℂ)
variable (L : WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (a : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ)
/--
The actual complexified finite parent is Hermitian at every algebraic scale.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-012`.

Real stencil symmetry survives real energy scaling and complexification; positivity is not needed
for this finite symmetry statement.
-/
lemma boxControlHamiltonian_isHermitian : (boxControlHamiltonian L m a).IsHermitian := by
  have hr : ((dirichletHamiltonianWithUnits 8 L m a).val).IsSymm := by
    change ((boxEnergyScale L m a).val • dirichletHamiltonian 8 (1 / (8 + 1)) (-1 / 2)).IsSymm
    exact (dirichletHamiltonian_isSymm 8 (1 / (8 + 1)) (-1 / 2)).smul _
  apply (Matrix.isHermitian_iff_isSymm.mpr hr).map Complex.ofReal
  intro x
  simp
/--
The retained diagonal energy readout is Hermitian.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-013`.

Its entries are explicitly complexified real energy coordinates, including algebraic zero or
negative scales.
-/
lemma boxRetainedEnergyMatrix_isHermitian : (boxRetainedEnergyMatrix L m a).IsHermitian := by
  apply Matrix.isHermitian_diagonal_iff.mpr
  intro i
  simp [IsSelfAdjoint]
/--
The parent intertwines the actual retained synthesis with the prescribed diagonal energies.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-014`.

This is the columnwise unit-aware sine eigen-equation assembled as `H J = J D`; it does not assume
invariance as a final field.
-/
lemma boxControlHamiltonian_mul_boxRetainedMatrix : boxControlHamiltonian L m a * boxRetainedMatrix = boxRetainedMatrix * boxRetainedEnergyMatrix L m a := by
  ext i j
  have hv := congrFun (map_dirichletHamiltonianWithUnits_mulVec_dirichletSineMode
    8 L m a (j.castLE (by decide))) i
  dsimp only [boxRetainedEnergyMatrix]
  rw [Matrix.mul_diagonal]
  simpa only [boxControlHamiltonian, Matrix.mul_apply, boxRetainedMatrix_apply, boxRetainedMode, Matrix.mulVec, dotProduct,
    Pi.smul_apply, smul_eq_mul, mul_comm] using hv
/--
Actual retained-coordinate compression equals the first-three energy diagonal.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-015`.

The identity follows from the proved intertwining and identity Gram matrix in the fixed source
frame.
-/
lemma boxRetainedMatrix_compression :
    boxRetainedMatrixᴴ * boxControlHamiltonian L m a * boxRetainedMatrix =
      boxRetainedEnergyMatrix L m a := by
  rw [Matrix.mul_assoc, boxControlHamiltonian_mul_boxRetainedMatrix, ← Matrix.mul_assoc,
    boxRetainedMatrix_gram, Matrix.one_mul]
/--
The actual selected projector commutes with the finite unit-aware parent.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-016`.

Hermitian adjoint intertwining proves the opposite block identity, so commutation is derived
rather than assumed from the word spectral.
-/
lemma boxRetainedProjector_commute : boxRetainedProjector * boxControlHamiltonian L m a = boxControlHamiltonian L m a * boxRetainedProjector := by
  have hadj := congrArg Matrix.conjTranspose (boxControlHamiltonian_mul_boxRetainedMatrix L m a)
  simp only [Matrix.conjTranspose_mul, (boxControlHamiltonian_isHermitian L m a).eq, (boxRetainedEnergyMatrix_isHermitian L m a).eq] at hadj
  calc
    boxRetainedProjector * boxControlHamiltonian L m a =
        boxRetainedMatrix * (boxRetainedMatrixᴴ * boxControlHamiltonian L m a) :=
      Matrix.mul_assoc _ _ _
    _ = boxRetainedMatrix * (boxRetainedEnergyMatrix L m a * boxRetainedMatrixᴴ) :=
      by rw [hadj]
    _ = (boxRetainedMatrix * boxRetainedEnergyMatrix L m a) * boxRetainedMatrixᴴ :=
      (Matrix.mul_assoc _ _ _).symm
    _ = (boxControlHamiltonian L m a * boxRetainedMatrix) * boxRetainedMatrixᴴ :=
      by rw [boxControlHamiltonian_mul_boxRetainedMatrix]
    _ = boxControlHamiltonian L m a * boxRetainedProjector := Matrix.mul_assoc _ _ _
/--
The embedded retained parent equals synthesis of the same three energy levels.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-017`.

Both sides act on eight ambient coordinates; the three-by-three retained diagonal is never
subtracted directly from the ambient operator.
-/
lemma boxRetainedProjector_compression :
    boxRetainedProjector * boxControlHamiltonian L m a * boxRetainedProjector =
      boxRetainedMatrix * boxRetainedEnergyMatrix L m a * boxRetainedMatrixᴴ := by
  calc
    boxRetainedProjector * boxControlHamiltonian L m a * boxRetainedProjector =
        boxRetainedMatrix * (boxRetainedMatrixᴴ * boxControlHamiltonian L m a *
          boxRetainedMatrix) * boxRetainedMatrixᴴ := by
      simp only [boxRetainedProjector, Matrix.mul_assoc]
    _ = boxRetainedMatrix * boxRetainedEnergyMatrix L m a * boxRetainedMatrixᴴ :=
      by rw [boxRetainedMatrix_compression]
/--
Intrinsic semantic state/operator pairings give the same diagonal retained operator.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-018`.

Native frame-to-matrix correspondence ties the actual states and everywhere-defined finite
operator to coordinate compression, without a partial-domain or runtime bridge.
-/
lemma boxRetainedFrame_operatorMatrixElements : boxRetainedFrame.operatorMatrixElements (boxControlHamiltonian L m a).toEuclideanLin = boxRetainedEnergyMatrix L m a := by
  rw [← boxRetainedFrame.retainedOperatorMatrix_eq_operatorMatrixElements,
    boxRetainedFrame.retainedOperatorMatrix_eq_coordinate_compression (EuclideanSpace.basisFun (Fin 8) ℂ)]
  change boxRetainedMatrixᴴ * _ * boxRetainedMatrix = _
  rw [Matrix.toEuclideanLin_eq_toLin_orthonormal, LinearMap.toMatrix_toLin]
  exact boxRetainedMatrix_compression L m a
/--
The concrete first-three-state projector is an exact-range commuting orthogonal projection.

Project Koios declaration ID: `PIAB1D-RETAINED-THM-001`.

Hermitian symmetry, idempotence, exact selected range and parent commutation are all supplied by
the constructed source states. At positive physical scale these are the first three increasing
source levels; no native spectral-measure/decreasing-list identity, runtime state authentication
or continuum projection is claimed.
-/
theorem boxRetainedProjector_invariant :
    boxRetainedProjector.IsHermitian ∧
    boxRetainedProjector * boxRetainedProjector = boxRetainedProjector ∧
    boxRetainedProjector.toEuclideanLin.range = boxRetainedSpace ∧
    boxRetainedProjector * boxControlHamiltonian L m a =
      boxControlHamiltonian L m a * boxRetainedProjector :=
  ⟨boxRetainedProjector_isHermitian, boxRetainedProjector_idempotent,
    boxRetainedProjector_range, boxRetainedProjector_commute L m a⟩

/-! ## F. Same adopted model, full basis and retained columns -/
open ProjectKoios.QuantumMechanics.InfiniteSquareWell

/-- The eight-interior-node representation of the adopted well for the established control.

Project Koios declaration ID: `PIAB1D-RETAINED-DEF-009`.

Only grid count is selected: mass, walls and scalar action remain in the same adopted model. -/
abbrev boxDirichletGrid (Q : _root_.QuantumMechanics.InfiniteSquareWell 1) : DirichletGrid Q where
  interiorCount := 8
  interiorCount_pos := by decide

/-- The old parameterized control parent equals the adopted well's actual eight-node Hamiltonian.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-019`.

The specialization fixes the exact SI width, adopted mass and existing scalar ℏ, not a runtime
unit convention inferred from untagged matrix shape or matching eigenvalue names. -/
lemma boxControlHamiltonian_eq_adoptedHamiltonian
    (Q : _root_.QuantumMechanics.InfiniteSquareWell 1) :
    boxControlHamiltonian (sideLengthSI Q 0) (massSI Q) actionSI =
      (boxDirichletGrid Q).hamiltonianMatrix :=
  (boxDirichletGrid Q).typedHamiltonian_eq_hamiltonianMatrix

/-- The retained matrix contains exactly the first three columns of the same full square mode matrix.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-020`.

This identifies the actual prescribed columns, not merely isomorphic three-dimensional ranges.
Full square unitarity and proper retained isometry remain different statements. -/
lemma boxRetainedMatrix_eq_fullModeMatrix_columns
    (Q : _root_.QuantumMechanics.InfiniteSquareWell 1) :
    boxRetainedMatrix = (boxDirichletGrid Q).modeMatrix.submatrix id
      (Fin.castLE (show 3 ≤ 8 by decide)) := by
  ext i j
  rw [Matrix.submatrix_apply, boxRetainedMatrix_apply, DirichletGrid.modeMatrix_apply]
  rfl

/-- Retained compression is for that same adopted physical finite Hamiltonian.

Project Koios declaration ID: `PIAB1D-RETAINED-LEM-021`.

This is `Jᴴ H J` with the already fixed J and actual constructed parent; no post-fit gauge,
redefined Hamiltonian, continuum approximation or scientific acceptance is introduced. -/
lemma boxRetainedMatrix_compression_adopted
    (Q : _root_.QuantumMechanics.InfiniteSquareWell 1) :
    boxRetainedMatrixᴴ * (boxDirichletGrid Q).hamiltonianMatrix * boxRetainedMatrix =
      boxRetainedEnergyMatrix (sideLengthSI Q 0) (massSI Q) actionSI := by
  rw [← boxControlHamiltonian_eq_adoptedHamiltonian]
  exact boxRetainedMatrix_compression _ _ _

end ProjectKoios.QuantumMechanics.Piab1d
