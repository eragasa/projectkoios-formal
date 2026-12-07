/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import ProjectKoios.OperatorReduction.FiniteFrame

/-!
# Coordinates of retained-state frames

A chosen ambient basis represents a retained-state frame by a matrix without replacing the frame.

## i. Overview

`FiniteFrame` binds actual ambient state vectors to a specified retained subspace. This module is
its representation consumer: an additional finite ambient orthonormal basis gives a coordinate
matrix. Native Mathlib basis/adjoint/composition laws prove exact state synthesis, orthonormal
columns, the matrix right action `V ↦ VG`, and the matrix correspondence for retained operator
matrix elements. Intrinsic `operatorMatrixElements` are defined directly by state pairings without
an ambient basis or finite-dimensional ambient assumption. A native retained-coordinate gauge is
represented only after choosing the canonical retained basis; the unique gauge between two frames
then has matrix `VᴴW` in any common finite ambient orthonormal basis.

The ambient basis is extra representation data, not part of the scientific frame. A finite retained
family can exist in an infinite-dimensional state space; this module's finite ambient coordinate
representation is available only with its stated finite basis. The preserved adjoint construction
`retainedOperatorMatrix` uses a finite-dimensional ambient space and agrees with those intrinsic
entries. Both constructions take an everywhere-defined
linear operator; neither treats an unbounded continuum operator's domain as the whole state space.

Placement is the local `OperatorReduction` domain-to-coordinate binding. The generic mathematical
operations already belong to Mathlib's `Analysis/InnerProductSpace/Adjoint.lean` and
`LinearAlgebra/Matrix/ToLin.lean`; no second matrix, adjoint, norm or projection theory is added.
The semantic subject is retained-state/operator representation alongside Physlib/Alpha models.
The finite ambient basis already supplies native finite-dimensionality evidence when needed;
clients can introduce `ambientBasis.toBasis.finiteDimensional_of_finite` locally. Established
finite-case declarations and their exact propositions remain intact.

## ii. Key results

- `FiniteFrame.coordinateMatrix` and `coordinateMatrix_apply`: columns are coordinates of the
  specified state vectors in the separately supplied ambient basis.
- `FiniteFrame.toLin_coordinateMatrix`: native synthesis of the matrix recovers the state embedding.
- `FiniteFrame.coordinateMatrix_conjTranspose_mul_self`: the coordinate columns are orthonormal.
- `FiniteFrame.retainedGaugeMatrix` and `coordinateMatrix_rightGauge`: a native right gauge has a
  unitary matrix and acts on frame coordinates by right multiplication.
- `FiniteFrame.retainedGaugeMatrix_gaugeBetween`: the unique common-subspace gauge is `VᴴW`.
- `FiniteFrame.operatorMatrixElements`: intrinsic state/operator pairings in any ambient dimension.
- `FiniteFrame.retainedOperatorMatrix_eq_operatorMatrixElements`: the preserved finite adjoint
  construction is a specialization of those entries.
- `FiniteFrame.retainedOperatorMatrix_apply`: finite adjoint entries are state/operator pairings.
- `FiniteFrame.retainedOperatorMatrix_eq_coordinate_compression`: coordinate compression agrees
  with that retained state representation.

## iii. Table of contents

- A. Conventions and source scope
- B. Proof schematic

## iv. References

- Mathlib revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`:
  `LinearAlgebra/Matrix/ToLin.lean` (`toMatrix_comp`, `toLin_toMatrix`),
  `Analysis/InnerProductSpace/Adjoint.lean` (`toMatrix_adjoint`,
  `adjoint_inner_right`, `LinearIsometry.adjoint_comp_self'`) and
  `Analysis/InnerProductSpace/PiL2.lean` (native orthonormal basis coordinates).
- Koios working source, owner revision `4835e7bf9161729cc8f0537bcc13db083896a6ae`:
  `chapters/projection-and-retained-spaces.tex`, then-clean projection and compression sections;
  `chapters/finite-dimensional-foundations.tex`, retained frame and compression-covariance sections.
- Koios working monograph, branch `docs/composite-band-exposition`, HEAD
  `31b2f6fefff0bdff3fb16fecc181aafdf0918411`, dirty working-byte SHA-256
  `7928e2bda1f05940c88e1ba535f89b3e3006c00e8313904ae09afb06a40e5b2b`:
  `chapters/projection-and-retained-spaces.tex`, Definition 8.2 and the following `G = V†W`
  uniqueness discussion. The working source's distinction between selected states/subspace and
  matrix storage is made explicit here. No completed Saad reading, canonical source promotion or
  novelty is asserted.

## A. Conventions and source scope

Inner products are conjugate-linear in the first slot. Retained labels index the canonical
coordinate basis, while the ambient basis is independently supplied. Matrix entries are therefore
`inner state_i (operator state_j)`; in complex coordinates this is `Fᴴ A F`, with no
transpose-only substitution. State units and a physical Hamiltonian interpretation of the supplied
operator remain model inputs. Neither spectral invariance of the retained subspace nor equality
with the full parent spectrum follows. No runtime frame, eigensolver, Fourier gauge, Wannier calculation,
physical selection or numerical approximation is authenticated. The action is an ordinary unitary
change of retained coordinates, not electromagnetic gauge theory. The old BandGauge `ComplexFrame`
remains its established raw-matrix API; it is not renamed into this semantic object. Its
`BG-ALIGNMENT-THM-004` already proves projector invariance for the represented right-unitary action;
that result is cross-referenced rather than duplicated here.

The labelled frame fixes retained coordinates, not a total order on a generic `Retained` type.
Source ordering needs an explicit ordered index or enumeration at the application boundary.
Full proof companion: `OPRED-REPR-LEM-005-state-coordinate-compression`.

## B. Proof schematic

```mermaid
flowchart TD
    semantic["FiniteFrame<br/>states and selected subspace"]
    basis["Separately chosen finite<br/>ambient orthonormal basis"]
    coords["OPRED-REPR-DEF-001<br/>coordinate matrix"]
    refinement["OPRED-REPR-LEM-001 to 003<br/>state columns, synthesis, Gram identity"]
    gauge["OPRED-REPR-DEF-004 / LEM-007 to 009<br/>V ↦ VG and unique G = VᴴW"]
    operator["Supplied everywhere-defined operator<br/>any ambient dimension"]
    entries["OPRED-REPR-DEF-003<br/>intrinsic retained state pairings"]
    finite["Finite ambient dimension<br/>for the preserved adjoint construction"]
    retained["OPRED-REPR-DEF-002 / LEM-004, 006<br/>finite adjoint equals intrinsic entries"]
    compression["OPRED-REPR-LEM-005<br/>compatible matrix correspondence Fᴴ A F"]
    semantic --> coords
    basis --> coords
    coords --> refinement
    semantic --> gauge
    coords --> gauge
    semantic --> entries
    operator --> entries
    entries --> retained
    finite --> retained
    retained --> compression
    refinement --> compression
```
-/

@[expose] public section

open scoped InnerProductSpace Matrix ComplexConjugate

namespace ProjectKoios.OperatorReduction.FiniteFrame

variable {𝕜 H Retained : Type*} [RCLike 𝕜]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    {retainedSpace : Submodule 𝕜 H} [Fintype Retained]
    {Ambient : Type*} [Fintype Ambient] [DecidableEq Ambient] [DecidableEq Retained]

/--
Intrinsic retained state/operator matrix elements without an ambient coordinate basis.

Project Koios declaration ID: `OPRED-REPR-DEF-003`.

Only the retained inventory is finite. No ambient finite-dimensionality or completeness is needed.
The supplied linear operator is everywhere defined; partial operator-domain correspondence is
separate.
-/
noncomputable def operatorMatrixElements (frame : FiniteFrame 𝕜 retainedSpace Retained)
    (operator : H →ₗ[𝕜] H) : Matrix Retained Retained 𝕜 :=
  fun i j => inner 𝕜 (frame.state i) (operator (frame.state j))

/--
The canonical-basis matrix of a native retained-coordinate gauge.

Project Koios declaration ID: `OPRED-REPR-DEF-004`.

This represents the matrix-free `LinearIsometryEquiv` from `FiniteFrame.rightGauge`; it does not
infer a gauge from an unauthenticated array.
-/
noncomputable def retainedGaugeMatrix
    (gauge : EuclideanSpace 𝕜 Retained ≃ₗᵢ[𝕜] EuclideanSpace 𝕜 Retained) :
    Matrix Retained Retained 𝕜 :=
  gauge.toMatrix (EuclideanSpace.basisFun Retained 𝕜).toBasis
    (EuclideanSpace.basisFun Retained 𝕜).toBasis

/--
Coordinates of the retained state embedding in a separately supplied ambient orthonormal basis.

Project Koios declaration ID: `OPRED-REPR-DEF-001`.

The matrix is a representation of the frame; it is not the frame's semantic identity.
-/
noncomputable def coordinateMatrix
    (frame : FiniteFrame 𝕜 retainedSpace Retained)
    (ambientBasis : OrthonormalBasis Ambient 𝕜 H) : Matrix Ambient Retained 𝕜 :=
  LinearMap.toMatrix (EuclideanSpace.basisFun Retained 𝕜).toBasis
    ambientBasis.toBasis frame.embedding.toLinearMap

omit [DecidableEq Ambient] in
/--
Each coordinate column is the ambient-basis representation of the corresponding frame state.

Project Koios declaration ID: `OPRED-REPR-LEM-001`.
-/
lemma coordinateMatrix_apply (frame : FiniteFrame 𝕜 retainedSpace Retained)
    (ambientBasis : OrthonormalBasis Ambient 𝕜 H) (i : Ambient) (j : Retained) :
    frame.coordinateMatrix ambientBasis i j = ambientBasis.repr (frame.state j) i := by
  simp [coordinateMatrix, LinearMap.toMatrix_apply, state]

omit [DecidableEq Ambient] in
/--
Native matrix synthesis recovers the actual retained state embedding.

Project Koios declaration ID: `OPRED-REPR-LEM-002`.

This is the explicit representation relationship, not a choice of a retained subspace from data.
-/
lemma toLin_coordinateMatrix (frame : FiniteFrame 𝕜 retainedSpace Retained)
    (ambientBasis : OrthonormalBasis Ambient 𝕜 H) :
    Matrix.toLin (EuclideanSpace.basisFun Retained 𝕜).toBasis ambientBasis.toBasis
      (frame.coordinateMatrix ambientBasis) = frame.embedding.toLinearMap := by
  exact Matrix.toLin_toMatrix _ _ _

/--
The canonical matrix of a native retained-coordinate gauge is unitary.

Project Koios declaration ID: `OPRED-REPR-LEM-007`.

This is native Mathlib basis representation of a linear isometry equivalence, not a numerical
unitarity check.
-/
lemma retainedGaugeMatrix_mem_unitaryGroup
    (gauge : EuclideanSpace 𝕜 Retained ≃ₗᵢ[𝕜] EuclideanSpace 𝕜 Retained) :
    retainedGaugeMatrix gauge ∈ Matrix.unitaryGroup Retained 𝕜 := by
  exact gauge.toMatrix_mem_unitaryGroup (EuclideanSpace.basisFun Retained 𝕜)
    (EuclideanSpace.basisFun Retained 𝕜)

omit [DecidableEq Ambient] in
/--
A matrix-free right gauge acts on a finite ambient representation by `V ↦ VG`.

Project Koios declaration ID: `OPRED-REPR-LEM-008`.

The ambient and retained matrices use the supplied ambient basis and canonical retained basis,
respectively. This is the coordinate representation of precomposition, not a separate action.
-/
lemma coordinateMatrix_rightGauge (frame : FiniteFrame 𝕜 retainedSpace Retained)
    (ambientBasis : OrthonormalBasis Ambient 𝕜 H)
    (gauge : EuclideanSpace 𝕜 Retained ≃ₗᵢ[𝕜] EuclideanSpace 𝕜 Retained) :
    (frame.rightGauge gauge).coordinateMatrix ambientBasis =
      frame.coordinateMatrix ambientBasis * retainedGaugeMatrix gauge := by
  unfold coordinateMatrix retainedGaugeMatrix rightGauge
  rw [← LinearMap.toMatrix_comp]
  rfl

variable [FiniteDimensional 𝕜 H]

/--
The state frame's finite coordinate representation has orthonormal columns.

Project Koios declaration ID: `OPRED-REPR-LEM-003`.

This follows from the native isometry/adjoint identity, with the finite ambient representation
hypotheses kept explicit. It does not certify approximate numerical columns.
-/
lemma coordinateMatrix_conjTranspose_mul_self
    (frame : FiniteFrame 𝕜 retainedSpace Retained)
    (ambientBasis : OrthonormalBasis Ambient 𝕜 H) :
    (frame.coordinateMatrix ambientBasis)ᴴ * frame.coordinateMatrix ambientBasis = 1 := by
  unfold coordinateMatrix
  rw [← LinearMap.toMatrix_adjoint (EuclideanSpace.basisFun Retained 𝕜) ambientBasis,
    ← LinearMap.toMatrix_comp (EuclideanSpace.basisFun Retained 𝕜).toBasis
      ambientBasis.toBasis (EuclideanSpace.basisFun Retained 𝕜).toBasis,
    LinearIsometry.adjoint_comp_self']
  rw [LinearMap.toMatrix_id]

omit [FiniteDimensional 𝕜 H] in
/--
The unique gauge between two common-subspace frames has matrix `VᴴW`.

Project Koios declaration ID: `OPRED-REPR-LEM-009`.

A supplied finite ambient orthonormal basis provides the needed finite-dimensional evidence. The
identity follows from `W = VG` and `VᴴV = I`; it neither compares unequal retained subspaces nor
reproves projector invariance (`BG-ALIGNMENT-THM-004`).
-/
lemma retainedGaugeMatrix_gaugeBetween
    (frame other : FiniteFrame 𝕜 retainedSpace Retained)
    (ambientBasis : OrthonormalBasis Ambient 𝕜 H) :
    retainedGaugeMatrix (frame.gaugeBetween other) =
      (frame.coordinateMatrix ambientBasis)ᴴ * other.coordinateMatrix ambientBasis := by
  let _ := ambientBasis.toBasis.finiteDimensional_of_finite
  have hother : other.coordinateMatrix ambientBasis =
      frame.coordinateMatrix ambientBasis * retainedGaugeMatrix (frame.gaugeBetween other) := by
    calc
      other.coordinateMatrix ambientBasis =
          (frame.rightGauge (frame.gaugeBetween other)).coordinateMatrix ambientBasis := by
            rw [frame.rightGauge_gaugeBetween other]
      _ = frame.coordinateMatrix ambientBasis *
          retainedGaugeMatrix (frame.gaugeBetween other) :=
            coordinateMatrix_rightGauge frame ambientBasis (frame.gaugeBetween other)
  rw [hother, ← Matrix.mul_assoc, frame.coordinateMatrix_conjTranspose_mul_self ambientBasis,
    Matrix.one_mul]

/--
Finite retained-coordinate representation of a supplied ambient linear operator.

Project Koios declaration ID: `OPRED-REPR-DEF-002`.

The operator is everywhere defined and the ambient space here is finite dimensional. This is
native adjoint compression of the state embedding, not an unbounded-operator domain construction.
-/
noncomputable def retainedOperatorMatrix
    (frame : FiniteFrame 𝕜 retainedSpace Retained) (operator : H →ₗ[𝕜] H) :
    Matrix Retained Retained 𝕜 :=
  LinearMap.toMatrix (EuclideanSpace.basisFun Retained 𝕜).toBasis
    (EuclideanSpace.basisFun Retained 𝕜).toBasis
    (frame.embedding.toLinearMap.adjoint.comp (operator.comp frame.embedding.toLinearMap))

/--
Retained operator entries are the actual pairings of the labelled model states with the operator.

Project Koios declaration ID: `OPRED-REPR-LEM-004`.

The first state occupies the conjugate-linear inner-product slot. No eigenstate or invariant-range
hypothesis is supplied or concluded.
-/
lemma retainedOperatorMatrix_apply (frame : FiniteFrame 𝕜 retainedSpace Retained)
    (operator : H →ₗ[𝕜] H) (i j : Retained) :
    frame.retainedOperatorMatrix operator i j =
      inner 𝕜 (frame.state i) (operator (frame.state j)) := by
  change LinearMap.toMatrixOrthonormal (EuclideanSpace.basisFun Retained 𝕜) _ i j = _
  rw [LinearMap.toMatrixOrthonormal_apply_apply]
  simp only [LinearMap.comp_apply, LinearMap.adjoint_inner_right, state]
  rfl

/--
The represented retained state operator is the coordinate sandwich of the compatible ambient matrix.

Project Koios declaration ID: `OPRED-REPR-LEM-005`.

The ambient matrix and frame matrix must use the same supplied orthonormal basis. This is an exact
representation bridge, not an assertion that an arbitrary pair of matrices encodes those objects.
-/
lemma retainedOperatorMatrix_eq_coordinate_compression
    (frame : FiniteFrame 𝕜 retainedSpace Retained)
    (ambientBasis : OrthonormalBasis Ambient 𝕜 H) (operator : H →ₗ[𝕜] H) :
    frame.retainedOperatorMatrix operator =
      (frame.coordinateMatrix ambientBasis)ᴴ *
        LinearMap.toMatrix ambientBasis.toBasis ambientBasis.toBasis operator *
        frame.coordinateMatrix ambientBasis := by
  unfold retainedOperatorMatrix coordinateMatrix
  rw [LinearMap.toMatrix_comp _ ambientBasis.toBasis _,
    LinearMap.toMatrix_adjoint (EuclideanSpace.basisFun Retained 𝕜) ambientBasis,
    LinearMap.toMatrix_comp _ ambientBasis.toBasis _, Matrix.mul_assoc]

/--
The existing finite adjoint compression agrees with the ambient-basis-free matrix elements.

Project Koios declaration ID: `OPRED-REPR-LEM-006`.

This preserves the useful finite-case API while connecting it to the more general state
construction.
-/
lemma retainedOperatorMatrix_eq_operatorMatrixElements
    (frame : FiniteFrame 𝕜 retainedSpace Retained) (operator : H →ₗ[𝕜] H) :
    frame.retainedOperatorMatrix operator = frame.operatorMatrixElements operator := by
  ext i j
  exact frame.retainedOperatorMatrix_apply operator i j

end ProjectKoios.OperatorReduction.FiniteFrame
