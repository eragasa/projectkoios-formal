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

Exact matrix identities used after a scientific retained-state frame has been represented
in coordinates.

## i. Overview

`ComplexFrame` is the established local name for rectangular complex matrix data. It does not by
itself identify model states, an independently selected subspace, or a frame of that subspace.
The semantic object now lives in `ProjectKoios.OperatorReduction.FiniteFrame`; its separate
coordinate consumer binds that object to a matrix. Existing names, source paths, propositions
and IDs here are preserved rather than silently converting the raw-matrix API into that object.

The ambient frame product `frame * frameᴴ` is Hermitian without orthonormality. The supplied
equation `frameᴴ * frame = 1` is sufficient for idempotence; it is not asserted necessary.
Compression is `frameᴴ * operator * frame` and is Hermitian when the ambient input is Hermitian,
without a condition on the columns. Right multiplication by a retained unitary preserves the
ambient frame product and reconstruction, again without orthonormality. Preserving the separate
orthonormality predicate additionally needs the original frame to satisfy it.

Each declaration introduces its own finite-contraction and label-equality instances. No shared
finite context silently restricts all statements:

| Construction or result | Finite labels | Decidable label equality |
|---|---|---|
| `ComplexFrame` | none | none |
| `IsOrthonormalFrame` | ambient | retained |
| `frameProjector`, BG001 | retained | none |
| `rightUnitaryFrame`, BG004 | retained | retained |
| `compressOperator`, BG006 | ambient | none |
| `reconstructCompressedOperator`, BG007 | ambient and retained | none |
| BG002, BG003, BG005, BG008, BG009, BG010 | ambient and retained | retained |

The final state-coordinate binding retains its established finite/equality instances on both label
types. Matrix Hermiticity with an arbitrary output label type is an entrywise equality, not an
automatically bounded operator on an infinite-dimensional Hilbert space. Physical meaning and
actual array correspondence remain separate bindings.

## ii. Key results

- `frameProjector_isHermitian`, `compressOperator_isHermitian`: direct reuse of exact native
  Mathlib Hermiticity lemmas, not new mathematical discoveries.
- `frameProjector_mul_self`, `frameProjector_mul_frame`: consequences of orthonormal columns.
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
%%{init: {"themeVariables": {"fontSize": "18px"}, "flowchart": {
  "padding": 8, "nodeSpacing": 12, "rankSpacing": 32, "wrappingWidth": 260
}}}%%
flowchart LR
    matrices["Complex matrices V, A<br/>finite contractions as listed above"]
    hoperator["Supplied A dagger = A"]
    ortho["Supplied V dagger V<br/>equals retained identity"]
    unitary["Supplied retained unitary U"]
    states["State frame, finite ambient basis<br/>and total linear operator"]
    products["BG-ALIGNMENT-THM-001, 007<br/>frame-product symmetry<br/>and sandwich identity"]
    compression["BG-ALIGNMENT-THM-006<br/>compression is Hermitian"]
    projector["BG-ALIGNMENT-THM-002, 009, 010<br/>idempotence and retained identities"]
    preserve["BG-ALIGNMENT-THM-003<br/>orthonormality is preserved"]
    action["BG-ALIGNMENT-THM-004, 005, 008<br/>right-unitary coordinate identities"]
    binding["BG-ALIGNMENT-LEM-020<br/>compression equals state matrix elements"]
    matrices --> products
    hoperator --> compression
    ortho --> projector
    ortho --> preserve
    unitary --> preserve
    unitary --> action
    states --> binding
```

All raw-matrix nodes use compatible matrix data and the finite instances listed above; arrows
highlight their additional hypotheses, not a literal Lean call graph. Only BG003 among the
right-action results consumes an orthonormality premise; BG004, BG005 and BG008 do not. BG006
uses the separate ambient Hermiticity premise. The proof of BG008 combines BG007 and BG004,
as explained in its declaration documentation.
-/

@[expose] public section

open scoped ComplexConjugate Matrix

namespace ProjectKoios.BandGauge.Alignment

variable {Ambient Retained : Type*}

/--
Rectangular complex matrix data, with ambient rows and retained columns.

Project Koios declaration ID: `BG-ALIGNMENT-DEF-001`.

Neither label type must be finite for the abbreviation itself. It carries no orthonormality,
independence or selected-subspace proof; `IsOrthonormalFrame` is a separate predicate.
-/
abbrev ComplexFrame (Ambient Retained : Type*) := Matrix Ambient Retained ℂ

/--
The exact retained Gram equation for orthonormal columns.

Project Koios declaration ID: `BG-ALIGNMENT-DEF-002`.

Ambient finiteness supplies the Gram contraction; retained-label equality supplies its identity
matrix. This proposition is an explicit hypothesis when used, not a computed orthogonality test.
-/
def IsOrthonormalFrame [Fintype Ambient] [DecidableEq Retained]
    (frame : ComplexFrame Ambient Retained) : Prop :=
  frameᴴ * frame = 1

/--
The ambient frame product `frame * frameᴴ`, without a projector premise.

Project Koios declaration ID: `BG-ALIGNMENT-DEF-003`.

Only the contracted retained labels must be finite. The product is always Hermitian; idempotence
is proved separately under `IsOrthonormalFrame`. The established function name is not a
certificate that arbitrary input columns define an idempotent matrix.
-/
def frameProjector [Fintype Retained]
    (frame : ComplexFrame Ambient Retained) : Matrix Ambient Ambient ℂ :=
  frame * frameᴴ

/--
Right multiplication by a bundled retained-coordinate unitary.

Project Koios declaration ID: `BG-ALIGNMENT-DEF-004`.

The retained label type supplies the finite contraction and unitary-group identity. The frame
matrix remains unrestricted; the gauge value, not the frame, carries the unitary membership proof.
-/
def rightUnitaryFrame [Fintype Retained] [DecidableEq Retained]
    (frame : ComplexFrame Ambient Retained)
    (gauge : Matrix.unitaryGroup Retained ℂ) : ComplexFrame Ambient Retained :=
  frame * (gauge : Matrix Retained Retained ℂ)

/--
The retained overlap matrix `frameᴴ * operator * frame`.

Project Koios declaration ID: `BG-ALIGNMENT-DEF-005`.

Both products contract ambient labels, so retained labels may be arbitrary. Neither input matrix
carries a geometric or Hermiticity certificate; such hypotheses belong to the results using them.
-/
def compressOperator [Fintype Ambient] (frame : ComplexFrame Ambient Retained)
    (operator : Matrix Ambient Ambient ℂ) : Matrix Retained Retained ℂ :=
  frameᴴ * operator * frame

/--
The ambient matrix obtained by lifting the retained compression through the same columns.

Project Koios declaration ID: `BG-ALIGNMENT-DEF-006`.

Both ambient and retained contractions occur. This construction is a frame-product sandwich,
not a claim that an arbitrary ambient operator is recovered in full.
-/
def reconstructCompressedOperator [Fintype Ambient] [Fintype Retained]
    (frame : ComplexFrame Ambient Retained)
    (operator : Matrix Ambient Ambient ℂ) : Matrix Ambient Ambient ℂ :=
  frame * compressOperator frame operator * frameᴴ

/--
Every ambient frame product is Hermitian.

Project Koios declaration ID: `BG-ALIGNMENT-THM-001`.

Only retained finiteness is used. Ambient labels may be arbitrary; no label-equality decision or
column condition is needed. This specializes the native rectangular-product Hermiticity result,
not an idempotence or bounded infinite-dimensional operator theorem.
-/
theorem frameProjector_isHermitian [Fintype Retained]
    (frame : ComplexFrame Ambient Retained) :
    (frameProjector frame).IsHermitian := by
  simpa only [frameProjector] using Matrix.isHermitian_mul_conjTranspose_self frame

/--
The ambient product of orthonormal columns is idempotent.

Project Koios declaration ID: `BG-ALIGNMENT-THM-002`.

Both finite contractions and the retained identity are needed. The supplied `hframe` is a
sufficient condition, not a claimed necessary condition or an ambient-completeness statement.
-/
theorem frameProjector_mul_self [Fintype Ambient] [Fintype Retained] [DecidableEq Retained]
    (frame : ComplexFrame Ambient Retained)
    (hframe : IsOrthonormalFrame frame) :
    frameProjector frame * frameProjector frame = frameProjector frame := by
  simp only [frameProjector, Matrix.mul_assoc]
  rw [← Matrix.mul_assoc frameᴴ frame frameᴴ, hframe]
  simp

/--
A retained unitary preserves a supplied orthonormal-column equation.

Project Koios declaration ID: `BG-ALIGNMENT-THM-003`.

Here `hframe` certifies the original Gram equation and `gauge` supplies unitary membership.
Unlike frame-product invariance, this conclusion genuinely assumes initial orthonormality.
-/
theorem rightUnitaryFrame_isOrthonormal
    [Fintype Ambient] [Fintype Retained] [DecidableEq Retained]
    (frame : ComplexFrame Ambient Retained)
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

/--
A retained unitary leaves the ambient frame product unchanged.

Project Koios declaration ID: `BG-ALIGNMENT-THM-004`.

Ambient labels may be arbitrary. Only retained contraction and unitary-group data are used;
no orthonormality of the frame or idempotence of its ambient product is assumed.
-/
theorem frameProjector_rightUnitaryFrame [Fintype Retained] [DecidableEq Retained]
    (frame : ComplexFrame Ambient Retained)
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

/--
A right-unitary coordinate change conjugates the retained compression.

Project Koios declaration ID: `BG-ALIGNMENT-THM-005`.

Both finite contraction types and retained unitary-group data occur. The frame and ambient
operator are unrestricted: neither column orthonormality nor input Hermiticity is assumed.
-/
theorem compressOperator_rightUnitaryFrame
    [Fintype Ambient] [Fintype Retained] [DecidableEq Retained]
    (frame : ComplexFrame Ambient Retained)
    (gauge : Matrix.unitaryGroup Retained ℂ)
    (operator : Matrix Ambient Ambient ℂ) :
    compressOperator (rightUnitaryFrame frame gauge) operator =
      (gauge : Matrix Retained Retained ℂ)ᴴ *
        compressOperator frame operator *
          (gauge : Matrix Retained Retained ℂ) := by
  simp only [compressOperator, rightUnitaryFrame, Matrix.conjTranspose_mul]
  simp only [Matrix.mul_assoc]

/--
Compression of a supplied Hermitian ambient matrix is Hermitian.

Project Koios declaration ID: `BG-ALIGNMENT-THM-006`.

Only ambient labels must be finite; retained labels may be arbitrary and neither equality
instance is needed. `hoperator` is the explicit input proof, with no orthonormality premise on
`frame`. The conclusion is entrywise matrix symmetry, not spectral or dynamical fidelity.
-/
theorem compressOperator_isHermitian [Fintype Ambient]
    (frame : ComplexFrame Ambient Retained)
    (operator : Matrix Ambient Ambient ℂ)
    (hoperator : operator.IsHermitian) :
    (compressOperator frame operator).IsHermitian := by
  simpa only [compressOperator] using Matrix.isHermitian_conjTranspose_mul_mul frame hoperator

/--
Lifting the retained compression is exactly the ambient frame-product sandwich.

Project Koios declaration ID: `BG-ALIGNMENT-THM-007`.

Both finite contractions are required, but no label-equality decisions, column condition,
unitary input or Hermiticity premise is used. The sandwich is not full recovery of the operator.
-/
theorem reconstructCompressedOperator_eq_projector_sandwich
    [Fintype Ambient] [Fintype Retained] (frame : ComplexFrame Ambient Retained)
    (operator : Matrix Ambient Ambient ℂ) :
    reconstructCompressedOperator frame operator =
      frameProjector frame * operator * frameProjector frame := by
  simp only [reconstructCompressedOperator, compressOperator, frameProjector]
  simp only [Matrix.mul_assoc]

/--
A retained unitary leaves the lifted compression unchanged in ambient coordinates.

Project Koios declaration ID: `BG-ALIGNMENT-THM-008`.

This combines the sandwich identity with frame-product invariance. No initial orthonormality or
input Hermiticity is assumed; both finite contractions and retained unitary-group data remain.
-/
theorem reconstructCompressedOperator_rightUnitaryFrame
    [Fintype Ambient] [Fintype Retained] [DecidableEq Retained]
    (frame : ComplexFrame Ambient Retained)
    (gauge : Matrix.unitaryGroup Retained ℂ)
    (operator : Matrix Ambient Ambient ℂ) :
    reconstructCompressedOperator (rightUnitaryFrame frame gauge) operator =
      reconstructCompressedOperator frame operator := by
  rw [reconstructCompressedOperator_eq_projector_sandwich,
    reconstructCompressedOperator_eq_projector_sandwich,
    frameProjector_rightUnitaryFrame]

/--
The ambient product of orthonormal columns fixes those columns.

Project Koios declaration ID: `BG-ALIGNMENT-THM-009`.

The supplied Gram equation reduces the middle factors to the retained identity. This fixes the
listed columns, not every ambient vector, and does not assert that the ambient product is `1`.
-/
theorem frameProjector_mul_frame [Fintype Ambient] [Fintype Retained] [DecidableEq Retained]
    (frame : ComplexFrame Ambient Retained)
    (hframe : IsOrthonormalFrame frame) :
    frameProjector frame * frame = frame := by
  rw [frameProjector]
  calc
    (frame * frameᴴ) * frame = frame * (frameᴴ * frame) := by
      simp only [Matrix.mul_assoc]
    _ = frame := by rw [hframe]; simp

/--
Compressing an orthonormal frame's ambient product gives the retained identity.

Project Koios declaration ID: `BG-ALIGNMENT-THM-010`.

The identity is indexed by retained labels, not ambient labels. Both finite contractions and the
retained identity machinery are needed, together with the explicit column-orthonormality proof.
-/
theorem compressOperator_frameProjector
    [Fintype Ambient] [Fintype Retained] [DecidableEq Retained]
    (frame : ComplexFrame Ambient Retained)
    (hframe : IsOrthonormalFrame frame) :
    compressOperator frame (frameProjector frame) = 1 := by
  rw [compressOperator, frameProjector]
  calc
    frameᴴ * (frame * frameᴴ) * frame =
        (frameᴴ * frame) * (frameᴴ * frame) := by
          simp only [Matrix.mul_assoc]
    _ = 1 := by rw [hframe]; simp

/--
Compatible coordinates bind the established compression API to actual retained state
matrix elements.

Project Koios declaration ID: `BG-ALIGNMENT-LEM-020`.

A finite ambient orthonormal basis supplies the needed dimension evidence; the selected frame and
operator remain explicit model inputs. This is not a subspace-selection or runtime-array
certificate.
-/
lemma compressOperator_coordinateMatrix_eq_matrixElements
    [Fintype Ambient] [DecidableEq Ambient] [Fintype Retained] [DecidableEq Retained]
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
