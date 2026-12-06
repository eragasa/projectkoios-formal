/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
Formal proof completed: 2026-10-27
-/
module

public import Mathlib.Analysis.Matrix.Normed
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.UnitaryGroup
public import ProjectKoios.OperatorReduction.FrameRepresentation

/-!
# Finite frame-coordinate algebra

Exact matrix identities used after a scientific retained-state frame has been represented in coordinates.

## i. Overview

`ComplexFrame` is the established local name for rectangular complex matrix data. It does not by
itself identify model states, an independently selected subspace, or a frame of that subspace.
The semantic object now lives in `ProjectKoios.OperatorReduction.FiniteFrame`; its separate
coordinate consumer binds that object to a matrix. Existing names, source paths, propositions
and IDs here are preserved rather than silently converting the raw-matrix API into that object.

The matrix product `frame * frameᴴ` is Hermitian without orthonormality and is idempotent when
`frameᴴ * frame = 1`. Matrix compression is `frameᴴ * operator * frame`. Right multiplication
by a retained unitary changes coordinates while preserving the matrix projector product and
reconstructed operator. Physical meaning and actual array correspondence remain separate bindings.

## ii. Key results

- `frameProjector_isHermitian`, `compressOperator_isHermitian`: direct reuse of exact native
  Mathlib Hermiticity lemmas, not new mathematical discoveries.
- `frameProjector_mul_self`, `frameProjector_mul_frame`: consequences of exact column orthonormality.
- `compressOperator_rightUnitaryFrame`: right-action covariance of coordinate compression.
- `reconstructCompressedOperator_eq_projector_sandwich`: exact matrix reconstruction identity.
- `compressOperator_coordinateMatrix_eq_matrixElements`: actual state-frame/basis/operator inputs
  bind the existing matrix compression to intrinsic retained state matrix elements.

## iii. Table of contents

- A. Formal-library reuse and representation boundary
- B. Proof schematic

## iv. References

- Mathlib revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`,
  `LinearAlgebra/Matrix/Hermitian.lean`, `LinearAlgebra/UnitaryGroup.lean` and
  `Analysis/Matrix/Normed.lean`. The generic matrix mathematics is already Mathlib's semantic space;
  these established local conventions are not a competing projection framework or an upstream port.

## A. Formal-library reuse and representation boundary

`Matrix.isHermitian_mul_conjTranspose_self` and `Matrix.isHermitian_conjTranspose_mul_mul` already
prove the two required Hermiticity propositions without an orthonormality premise. The local
proofs only unfold notation and invoke them. The remaining identities use imported matrix and
unitary operations. Local implementation authorship does not assert originality of the mathematics.
No runtime array, numerical orthogonality, gauge selection, physical subspace or full spectral
claim is authenticated. Complete native-reuse companions remain under `BG-ALIGNMENT-THM-001`
and `BG-ALIGNMENT-THM-006`.

## B. Proof schematic

```mermaid
flowchart TD
    matrices["Legacy coordinate matrices F, H<br/>not scientific frame objects"]
    native["Mathlib product/adjoint identities<br/>Hermiticity reused directly"]
    ortho["Supplied exact FᴴF = I"]
    unitary["Supplied retained unitary U"]
    products["BG-ALIGNMENT-THM-001, 006, 007<br/>Hermiticity and reconstruction"]
    projector["BG-ALIGNMENT-THM-002, 009, 010<br/>idempotence and retained identities"]
    covariance["BG-ALIGNMENT-THM-003 to 005, 008<br/>right-action coordinate identities"]
    states["Actual state frame, finite ambient basis<br/>and everywhere-defined operator"]
    binding["BG-ALIGNMENT-LEM-020<br/>coordinate compression = state matrix elements"]
    states --> binding
    matrices --> native
    native --> products
    ortho --> projector
    matrices --> projector
    matrices --> covariance
    unitary --> covariance
    ortho --> covariance
```
-/

@[expose] public section

open scoped ComplexConjugate Matrix

namespace ProjectKoios.BandGauge.Alignment

variable {Ambient Retained : Type*}
  [Fintype Ambient] [DecidableEq Ambient]
  [Fintype Retained] [DecidableEq Retained]

/-- `BG-ALIGNMENT-DEF-001`: rectangular complex matrix representing a finite retained frame. -/
abbrev ComplexFrame (Ambient Retained : Type*) := Matrix Ambient Retained ℂ

/-- `BG-ALIGNMENT-DEF-002`: exact orthonormal-column condition for a finite complex frame. -/
def IsOrthonormalFrame (frame : ComplexFrame Ambient Retained) : Prop :=
  frameᴴ * frame = 1

/-- `BG-ALIGNMENT-DEF-003`: ambient-space projector represented by a finite frame. -/
def frameProjector (frame : ComplexFrame Ambient Retained) : Matrix Ambient Ambient ℂ :=
  frame * frameᴴ

/-- `BG-ALIGNMENT-DEF-004`: retained-coordinate change by right multiplication with a unitary. -/
def rightUnitaryFrame (frame : ComplexFrame Ambient Retained)
    (gauge : Matrix.unitaryGroup Retained ℂ) : ComplexFrame Ambient Retained :=
  frame * (gauge : Matrix Retained Retained ℂ)

/-- `BG-ALIGNMENT-DEF-005`: compression of an ambient operator into retained coordinates. -/
def compressOperator (frame : ComplexFrame Ambient Retained)
    (operator : Matrix Ambient Ambient ℂ) : Matrix Retained Retained ℂ :=
  frameᴴ * operator * frame

/-- `BG-ALIGNMENT-DEF-006`: reconstruction of a compressed operator in the ambient space. -/
def reconstructCompressedOperator (frame : ComplexFrame Ambient Retained)
    (operator : Matrix Ambient Ambient ℂ) : Matrix Ambient Ambient ℂ :=
  frame * compressOperator frame operator * frameᴴ

omit [Fintype Ambient] [DecidableEq Ambient] [DecidableEq Retained] in
/-- `BG-ALIGNMENT-THM-001`: every frame projector is Hermitian, without an orthonormality
premise. -/
theorem frameProjector_isHermitian (frame : ComplexFrame Ambient Retained) :
    (frameProjector frame).IsHermitian := by
  simpa only [frameProjector] using Matrix.isHermitian_mul_conjTranspose_self frame

omit [DecidableEq Ambient] in
/-- `BG-ALIGNMENT-THM-002`: an orthonormal frame defines an idempotent ambient projector. -/
theorem frameProjector_mul_self (frame : ComplexFrame Ambient Retained)
    (hframe : IsOrthonormalFrame frame) :
    frameProjector frame * frameProjector frame = frameProjector frame := by
  simp only [frameProjector, Matrix.mul_assoc]
  rw [← Matrix.mul_assoc frameᴴ frame frameᴴ, hframe]
  simp

omit [DecidableEq Ambient] in
/-- `BG-ALIGNMENT-THM-003`: right multiplication by a retained-space unitary preserves exact
frame orthonormality. -/
theorem rightUnitaryFrame_isOrthonormal (frame : ComplexFrame Ambient Retained)
    (gauge : Matrix.unitaryGroup Retained ℂ)
    (hframe : IsOrthonormalFrame frame) :
    IsOrthonormalFrame (rightUnitaryFrame frame gauge) := by
  have hunit : (gauge : Matrix Retained Retained ℂ)ᴴ *
      (gauge : Matrix Retained Retained ℂ) = 1 := by
    simpa only [Matrix.star_eq_conjTranspose] using
      Matrix.mem_unitaryGroup_iff'.mp gauge.property
  rw [IsOrthonormalFrame, rightUnitaryFrame, Matrix.conjTranspose_mul]
  simp only [Matrix.mul_assoc]
  rw [← Matrix.mul_assoc frameᴴ frame (gauge : Matrix Retained Retained ℂ), hframe]
  simpa only [Matrix.one_mul] using hunit

omit [Fintype Ambient] [DecidableEq Ambient] in
/-- `BG-ALIGNMENT-THM-004`: a retained-space unitary coordinate change leaves the ambient
projector unchanged. -/
theorem frameProjector_rightUnitaryFrame (frame : ComplexFrame Ambient Retained)
    (gauge : Matrix.unitaryGroup Retained ℂ) :
    frameProjector (rightUnitaryFrame frame gauge) = frameProjector frame := by
  have hunit : (gauge : Matrix Retained Retained ℂ) *
      (gauge : Matrix Retained Retained ℂ)ᴴ = 1 :=
    Matrix.mem_unitaryGroup_iff.mp gauge.property
  rw [frameProjector, rightUnitaryFrame, Matrix.conjTranspose_mul]
  calc
    (frame * (gauge : Matrix Retained Retained ℂ)) *
        ((gauge : Matrix Retained Retained ℂ)ᴴ * frameᴴ) =
      frame * ((gauge : Matrix Retained Retained ℂ) *
        (gauge : Matrix Retained Retained ℂ)ᴴ) * frameᴴ := by
          simp only [Matrix.mul_assoc]
    _ = frame * frameᴴ := by rw [hunit]; simp
    _ = frameProjector frame := rfl

omit [DecidableEq Ambient] in
/-- `BG-ALIGNMENT-THM-005`: compression in right-unitarily changed frame coordinates is unitary
conjugation of the original compressed operator. -/
theorem compressOperator_rightUnitaryFrame (frame : ComplexFrame Ambient Retained)
    (gauge : Matrix.unitaryGroup Retained ℂ)
    (operator : Matrix Ambient Ambient ℂ) :
    compressOperator (rightUnitaryFrame frame gauge) operator =
      (gauge : Matrix Retained Retained ℂ)ᴴ *
        compressOperator frame operator *
          (gauge : Matrix Retained Retained ℂ) := by
  simp only [compressOperator, rightUnitaryFrame, Matrix.conjTranspose_mul]
  simp only [Matrix.mul_assoc]

omit [DecidableEq Ambient] [Fintype Retained] [DecidableEq Retained] in
/-- `BG-ALIGNMENT-THM-006`: compression by any finite frame preserves Hermiticity. -/
theorem compressOperator_isHermitian (frame : ComplexFrame Ambient Retained)
    (operator : Matrix Ambient Ambient ℂ)
    (hoperator : operator.IsHermitian) :
    (compressOperator frame operator).IsHermitian := by
  simpa only [compressOperator] using Matrix.isHermitian_conjTranspose_mul_mul frame hoperator

omit [DecidableEq Ambient] [DecidableEq Retained] in
/-- `BG-ALIGNMENT-THM-007`: reconstructing a compressed operator is exactly the ambient-projector
sandwich of that operator. -/
theorem reconstructCompressedOperator_eq_projector_sandwich
    (frame : ComplexFrame Ambient Retained)
    (operator : Matrix Ambient Ambient ℂ) :
    reconstructCompressedOperator frame operator =
      frameProjector frame * operator * frameProjector frame := by
  simp only [reconstructCompressedOperator, compressOperator, frameProjector]
  simp only [Matrix.mul_assoc]

omit [DecidableEq Ambient] in
/-- `BG-ALIGNMENT-THM-008`: right-unitary frame changes leave the reconstructed compressed
ambient operator unchanged. -/
theorem reconstructCompressedOperator_rightUnitaryFrame
    (frame : ComplexFrame Ambient Retained)
    (gauge : Matrix.unitaryGroup Retained ℂ)
    (operator : Matrix Ambient Ambient ℂ) :
    reconstructCompressedOperator (rightUnitaryFrame frame gauge) operator =
      reconstructCompressedOperator frame operator := by
  rw [reconstructCompressedOperator_eq_projector_sandwich,
    reconstructCompressedOperator_eq_projector_sandwich,
    frameProjector_rightUnitaryFrame]

omit [DecidableEq Ambient] in
/-- `BG-ALIGNMENT-THM-009`: the projector of an orthonormal frame fixes the frame columns. -/
theorem frameProjector_mul_frame (frame : ComplexFrame Ambient Retained)
    (hframe : IsOrthonormalFrame frame) :
    frameProjector frame * frame = frame := by
  rw [frameProjector]
  calc
    (frame * frameᴴ) * frame = frame * (frameᴴ * frame) := by
      simp only [Matrix.mul_assoc]
    _ = frame := by rw [hframe]; simp

omit [DecidableEq Ambient] in
/-- `BG-ALIGNMENT-THM-010`: compressing an orthonormal frame projector recovers the retained
identity. -/
theorem compressOperator_frameProjector (frame : ComplexFrame Ambient Retained)
    (hframe : IsOrthonormalFrame frame) :
    compressOperator frame (frameProjector frame) = 1 := by
  rw [compressOperator, frameProjector]
  calc
    frameᴴ * (frame * frameᴴ) * frame =
        (frameᴴ * frame) * (frameᴴ * frame) := by
          simp only [Matrix.mul_assoc]
    _ = 1 := by rw [hframe]; simp

/--
Compatible coordinates bind the established compression API to actual retained state matrix elements.

Project Koios declaration ID: `BG-ALIGNMENT-LEM-020`.

A finite ambient orthonormal basis supplies the needed dimension evidence; the selected frame and
operator remain explicit model inputs. This is not a subspace-selection or runtime-array certificate.
-/
lemma compressOperator_coordinateMatrix_eq_matrixElements
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {retainedSpace : Submodule ℂ H}
    (frame : ProjectKoios.OperatorReduction.FiniteComplexFrame retainedSpace Retained)
    (ambientBasis : OrthonormalBasis Ambient ℂ H) (operator : H →ₗ[ℂ] H) :
    compressOperator (frame.coordinateMatrix ambientBasis)
      (LinearMap.toMatrix ambientBasis.toBasis ambientBasis.toBasis operator) =
        frame.operatorMatrixElements operator := by
  let := ambientBasis.toBasis.finiteDimensional_of_finite
  exact (frame.retainedOperatorMatrix_eq_coordinate_compression ambientBasis operator).symm.trans
    (frame.retainedOperatorMatrix_eq_operatorMatrixElements operator)

end ProjectKoios.BandGauge.Alignment
