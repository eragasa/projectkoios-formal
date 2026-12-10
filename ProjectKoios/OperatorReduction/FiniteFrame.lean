/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Finite retained-state frames

A labelled orthonormal family represents a specified retained state subspace, not a matrix.

## i. Overview

A model supplies its ambient inner-product state space `H`, an independently specified retained
subspace `retainedSpace`, and a finite retained label type. A `FiniteFrame` supplies a native
Mathlib linear isometry from retained Euclidean coordinates into `H`, together with the exact
statement that its range is that selected subspace. Its states are images of the canonical
orthonormal coordinate basis. This is semantic model data: it is not an arbitrary array with a
frame-shaped name, nor a procedure for selecting a physically adequate subspace.

The ambient space need not be finite dimensional. Only the retained label inventory is finite;
the generic labels carry no implicit linear order. `Fin M` or an explicit enumeration supplies
an ordered source inventory; a `Fintype` instance does not authenticate runtime ordering. The
construction also permits the empty inventory, which forces a zero retained subspace; an
application needing positive rank must supply it. Hilbert completeness may come from the actual
state-space model and is not constructed or required by these finite-family identities.

This is the local `OperatorReduction` domain interface selected by the operator. Its mathematical
payload is Mathlib's existing `LinearIsometry`, `EuclideanSpace`, submodule and basis machinery.
Native `OrthonormalBasis Retained 𝕜 retainedSpace` carries the same geometric data. Explicit
conversions below preserve the states and round-trip in both directions; the original embedding
presentation remains available. A retained-coordinate linear isometry equivalence acts from the
right by precomposition, `J ↦ J ∘ G`. Any two frames of the same declared retained subspace have
a unique such gauge, constructed through that common subspace without finite-dimensional ambient
hypotheses. Retained finite-dimensionality is derived, not an ambient-space assumption. The
semantic subject is retained-state geometry alongside existing Physlib/Alpha quantum state/operator
models, with no competing Hilbert-space or Hamiltonian carrier.

## ii. Key results

- `FiniteFrame`, with `FiniteRealFrame` and `FiniteComplexFrame` specializations.
- `FiniteFrame.state_mem` and `FiniteFrame.orthonormal_state`: the named states belong to the
  selected subspace and are orthonormal in the ambient state space.
- `FiniteFrame.span_state` and `FiniteFrame.finrank_retainedSpace`: the states span exactly that
  subspace and its dimension is the retained label count.
- `FiniteFrame.ofOrthonormalBasis`, `toOrthonormalBasis`: state-preserving native interoperability
  with both round trips proved; `finiteDimensional_retainedSpace` supplies native instance evidence.
- `FiniteFrame.rightGauge`: matrix-free right action by a retained-coordinate linear isometry
  equivalence, preserving the embedding range.
- `FiniteFrame.gaugeBetween` and `existsUnique_gaugeBetween`: construction, existence, and
  uniqueness of the right gauge between frames of the same declared retained subspace.

## iii. Table of contents

- A. Source meaning and scope
- B. Proof schematic

## iv. References

- Mathlib, pinned revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`:
  `Analysis/InnerProductSpace/PiL2.lean`, `Orthonormal.lean`, and `Subspace.lean`;
  `LinearAlgebra/Span/Basic.lean` and `LinearAlgebra/Dimension/Finrank.lean`;
  `Analysis/Normed/Operator/LinearIsometry.lean` (`LinearIsometry.equivRange`) supplies native
  interoperability with `OrthonormalBasis.repr`.
- Koios working monograph, owner revision `4835e7bf9161729cc8f0537bcc13db083896a6ae`:
  `chapters/finite-dimensional-foundations.tex`, opening retained-frame definition;
  the then-clean projection and compression passages in
  `chapters/projection-and-retained-spaces.tex`.
- Koios working monograph, branch `docs/composite-band-exposition`, HEAD
  `31b2f6fefff0bdff3fb16fecc181aafdf0918411`, dirty working-byte SHA-256
  `7928e2bda1f05940c88e1ba535f89b3e3006c00e8313904ae09afb06a40e5b2b`:
  `chapters/projection-and-retained-spaces.tex`, Definition 8.2 and the immediately following
  existence/uniqueness discussion. The source defines the complex finite-matrix right action
  `V ↦ VG`; this module adapts it to native isometric embeddings and arbitrary ambient dimension.
  The real specialization is a mathematical real-inner-product model, not a claim that a complex
  quantum system has a real-state realization.

## A. Source meaning and scope

Subspace selection is supplied, not proved scientifically adequate. Orthogonality and full coverage
of that selected subspace are part of the frame contract. There is no parent spectral-selection
rule, Bloch smoothness or sewing condition, unit calibration, unbounded operator-domain bridge,
runtime array authentication, or numerical orthogonality claim. A raw matrix cannot construct this
object without an exact isometry and selected-range binding. The gauge is a coordinate change on one
fixed retained type and one fixed declared subspace; no Bloch periodicity, sewing, Procrustes
optimization, electromagnetic gauge field, or comparison of unequal ranges is included. The
coordinate representation lives separately in `OperatorReduction.FrameRepresentation`. Existing
BandGauge matrix APIs and IDs are not renamed or strengthened. Its established
`BG-ALIGNMENT-THM-004` remains the matrix projector-invariance result and is cross-referenced rather
than duplicated here. Full proof companions: `OPRED-REPR-LEM-005-state-coordinate-compression` and
`OPRED-FRAME-THM-001-retained-frame-gauge-uniqueness`.

## B. Proof schematic

```mermaid
flowchart TD
    selected["Model-supplied ambient state space<br/>and retained subspace S"]
    frame["OPRED-FRAME-DEF-001<br/>finite isometric state embedding, range = S"]
    states["OPRED-FRAME-DEF-004<br/>images of canonical coordinate states"]
    properties["OPRED-FRAME-LEM-001 to 003<br/>membership, orthonormality, unit norms"]
    coverage["OPRED-FRAME-LEM-004, 005, 007<br/>span exactly S and native finite dimension"]
    basis["OPRED-FRAME-DEF-005, 006<br/>native orthonormal basis of S"]
    interop["OPRED-FRAME-LEM-008 to 011<br/>same states and both round trips"]
    subspace["OPRED-FRAME-DEF-007<br/>coordinates ≃ᵢ retained subspace"]
    action["OPRED-FRAME-DEF-008<br/>right action J ↦ J ∘ G"]
    unique["OPRED-FRAME-DEF-009 / THM-001<br/>unique gauge through common S"]
    basis <--> frame
    basis --> interop
    frame --> interop
    selected --> frame
    frame --> states
    states --> properties
    frame --> coverage
    frame --> subspace
    subspace --> unique
    frame --> action
    action --> unique
```
-/

@[expose] public section

namespace ProjectKoios.OperatorReduction

/--
A labelled finite orthonormal state frame of an independently specified retained subspace.

Project Koios declaration ID: `OPRED-FRAME-DEF-001`.

## Value

The native isometric embedding supplies the states and their exact inner-product geometry.
`range_eq` binds their complete represented state space to the model's selected subspace.
Only the retained inventory is finite; the ambient space is not assumed finite dimensional.
This is a retained-state interface, not a general redundant-frame construction or a subspace
selection algorithm. Application-specific physical interpretation remains with the supplied model.
-/
structure FiniteFrame (𝕜 : Type*) [RCLike 𝕜]
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (retainedSpace : Submodule 𝕜 H) (Retained : Type*) [Fintype Retained] where
  /-- Exact state synthesis from retained orthonormal coordinates into the ambient state space. -/
  embedding : EuclideanSpace 𝕜 Retained →ₗᵢ[𝕜] H
  /-- The represented range is exactly the independently selected retained subspace. -/
  range_eq : embedding.toLinearMap.range = retainedSpace

/--
The real-inner-product specialization of the retained-state frame interface.

Project Koios declaration ID: `OPRED-FRAME-DEF-002`.

This does not assert that a complex quantum state space admits a physical real realization.
-/
abbrev FiniteRealFrame {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (retainedSpace : Submodule ℝ H) (Retained : Type*) [Fintype Retained] :=
  FiniteFrame ℝ retainedSpace Retained

/--
The complex-inner-product specialization of the retained-state frame interface.

Project Koios declaration ID: `OPRED-FRAME-DEF-003`.

The ambient state space and retained subspace remain explicit; no matrix basis is chosen here.
-/
abbrev FiniteComplexFrame {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (retainedSpace : Submodule ℂ H) (Retained : Type*) [Fintype Retained] :=
  FiniteFrame ℂ retainedSpace Retained

namespace FiniteFrame

variable {𝕜 H Retained : Type*} [RCLike 𝕜]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    {retainedSpace : Submodule 𝕜 H} [Fintype Retained]

/--
The labelled ambient state represented by a retained canonical coordinate vector.

Project Koios declaration ID: `OPRED-FRAME-DEF-004`.

This returns a state in the model's ambient space, not a column of an ambient coordinate matrix.
-/
noncomputable def state (frame : FiniteFrame 𝕜 retainedSpace Retained) (i : Retained) : H :=
  frame.embedding (EuclideanSpace.basisFun Retained 𝕜 i)

/--
Each frame state belongs to the independently selected retained subspace.

Project Koios declaration ID: `OPRED-FRAME-LEM-001`.
-/
lemma state_mem (frame : FiniteFrame 𝕜 retainedSpace Retained) (i : Retained) :
    frame.state i ∈ retainedSpace := by
  have hmem : frame.state i ∈ frame.embedding.toLinearMap.range :=
    ⟨EuclideanSpace.basisFun Retained 𝕜 i, rfl⟩
  exact frame.range_eq.le hmem

/--
The labelled retained states are orthonormal in the ambient inner product.

Project Koios declaration ID: `OPRED-FRAME-LEM-002`.

This reuses native orthonormality transport through the supplied linear isometry.
-/
lemma orthonormal_state (frame : FiniteFrame 𝕜 retainedSpace Retained) :
    Orthonormal 𝕜 frame.state := by
  exact (EuclideanSpace.basisFun Retained 𝕜).orthonormal.comp_linearIsometry frame.embedding

/--
Each represented state has unit norm.

Project Koios declaration ID: `OPRED-FRAME-LEM-003`.

This is exact mathematical normalization, not a numerical normalization check.
-/
lemma norm_state (frame : FiniteFrame 𝕜 retainedSpace Retained) (i : Retained) :
    ‖frame.state i‖ = 1 :=
  frame.orthonormal_state.norm_eq_one i

/--
The labelled states span exactly the selected retained subspace.

Project Koios declaration ID: `OPRED-FRAME-LEM-004`.

A range-binding premise is essential: orthonormality alone does not identify the model's selection.
-/
lemma span_state (frame : FiniteFrame 𝕜 retainedSpace Retained) :
    Submodule.span 𝕜 (Set.range frame.state) = retainedSpace := by
  change Submodule.span 𝕜 (Set.range
    (frame.embedding.toLinearMap ∘ (EuclideanSpace.basisFun Retained 𝕜))) = _
  rw [Set.range_comp, ← Submodule.map_span]
  have hspan : Submodule.span 𝕜 (Set.range (EuclideanSpace.basisFun Retained 𝕜)) = ⊤ := by
    simpa only [OrthonormalBasis.coe_toBasis] using
      (EuclideanSpace.basisFun Retained 𝕜).toBasis.span_eq
  rw [hspan, Submodule.map_top, frame.range_eq]

/--
The selected retained subspace has dimension equal to the finite state-label count.

Project Koios declaration ID: `OPRED-FRAME-LEM-005`.

No finite-dimensional ambient-space assumption is used. Empty retained inventory is included.
-/
lemma finrank_retainedSpace (frame : FiniteFrame 𝕜 retainedSpace Retained) :
    Module.finrank 𝕜 retainedSpace = Fintype.card Retained := by
  rw [← frame.range_eq, LinearMap.finrank_range_of_inj frame.embedding.injective,
    finrank_euclideanSpace]

/--
Two frames of the same selected subspace agree when their native state embeddings agree.

Project Koios declaration ID: `OPRED-FRAME-LEM-006`.

The range witnesses are propositions, not additional state data.
-/
@[ext] lemma ext_embedding {frame₁ frame₂ : FiniteFrame 𝕜 retainedSpace Retained}
    (h : frame₁.embedding = frame₂.embedding) : frame₁ = frame₂ := by
  cases frame₁
  cases frame₂
  cases h
  rfl

/--
Construct a retained-state frame from a native orthonormal basis of its selected subspace.

Project Koios declaration ID: `OPRED-FRAME-DEF-005`.

Synthesis is the native inverse coordinate isometry followed by the ambient subspace inclusion.
-/
noncomputable def ofOrthonormalBasis (b : OrthonormalBasis Retained 𝕜 retainedSpace) :
    FiniteFrame 𝕜 retainedSpace Retained where
  embedding := retainedSpace.subtypeₗᵢ.comp b.repr.symm.toLinearIsometry
  range_eq := by
    ext x
    constructor
    · rintro ⟨v, rfl⟩
      exact (b.repr.symm v).property
    · intro hx
      refine ⟨b.repr ⟨x, hx⟩, ?_⟩
      change (b.repr.symm (b.repr ⟨x, hx⟩) : H) = x
      simp

/--
Recover the native orthonormal basis of the selected retained subspace.

Project Koios declaration ID: `OPRED-FRAME-DEF-006`.

The embedding's native equivalence to its range is transported by the supplied range equality.
-/
noncomputable def toOrthonormalBasis (frame : FiniteFrame 𝕜 retainedSpace Retained) :
    OrthonormalBasis Retained 𝕜 retainedSpace := by
  let e : EuclideanSpace 𝕜 Retained ≃ₗᵢ[𝕜] retainedSpace := by
    rw [← frame.range_eq]
    exact frame.embedding.equivRange
  exact OrthonormalBasis.ofRepr e.symm

/--
The retained coordinates identified isometrically with the frame's declared retained subspace.

Project Koios declaration ID: `OPRED-FRAME-DEF-007`.

This factors the embedding through its exact range. It introduces no ambient coordinate basis and
requires no finite-dimensional ambient space.
-/
noncomputable def retainedSubspaceEquiv
    (frame : FiniteFrame 𝕜 retainedSpace Retained) :
    EuclideanSpace 𝕜 Retained ≃ₗᵢ[𝕜] retainedSpace := by
  rw [← frame.range_eq]
  exact frame.embedding.equivRange

/--
The matrix-free retained-coordinate right gauge action on a semantic frame.

Project Koios declaration ID: `OPRED-FRAME-DEF-008`.

The action direction is precomposition, `J ↦ J ∘ G`, corresponding to the manuscript's
column-frame convention `V ↦ VG`. The gauge is Mathlib's native linear isometry equivalence on the
Euclidean coordinate space. Its surjectivity preserves the embedding range exactly.
-/
noncomputable def rightGauge (frame : FiniteFrame 𝕜 retainedSpace Retained)
    (gauge : EuclideanSpace 𝕜 Retained ≃ₗᵢ[𝕜] EuclideanSpace 𝕜 Retained) :
    FiniteFrame 𝕜 retainedSpace Retained where
  embedding := frame.embedding.comp gauge.toLinearIsometry
  range_eq := by
    change (frame.embedding.toLinearMap.comp gauge.toLinearEquiv.toLinearMap).range = retainedSpace
    rw [LinearMap.range_comp_of_range_eq_top _ gauge.toLinearEquiv.range]
    exact frame.range_eq

/--
The canonical retained-coordinate gauge carrying `frame` to `other` through their common subspace.

Project Koios declaration ID: `OPRED-FRAME-DEF-009`.

The composite first synthesizes with `other` into the declared retained subspace, then applies
`frame`'s inverse subspace equivalence. Thus `frame.embedding ∘ gaugeBetween = other.embedding`.
-/
noncomputable def gaugeBetween (frame other : FiniteFrame 𝕜 retainedSpace Retained) :
    EuclideanSpace 𝕜 Retained ≃ₗᵢ[𝕜] EuclideanSpace 𝕜 Retained :=
  other.retainedSubspaceEquiv.trans frame.retainedSubspaceEquiv.symm

/--
The selected retained space is finite dimensional even when its ambient space is not.

Project Koios declaration ID: `OPRED-FRAME-LEM-007`.

Use this evidence locally for native finite-dimensional/subspace APIs; no global instance is added.
-/
lemma finiteDimensional_retainedSpace (frame : FiniteFrame 𝕜 retainedSpace Retained) :
    FiniteDimensional 𝕜 retainedSpace := by
  rw [← frame.range_eq]
  infer_instance

/--
Constructing a frame from a native basis preserves its actual ambient state vectors.

Project Koios declaration ID: `OPRED-FRAME-LEM-008`.
-/
lemma state_ofOrthonormalBasis (b : OrthonormalBasis Retained 𝕜 retainedSpace) (i : Retained) :
    (ofOrthonormalBasis b).state i = (b i : H) := by
  classical
  simp [state, ofOrthonormalBasis, EuclideanSpace.basisFun_apply]

/--
The recovered native basis represents exactly the original ambient frame states.

Project Koios declaration ID: `OPRED-FRAME-LEM-009`.
-/
lemma toOrthonormalBasis_apply (frame : FiniteFrame 𝕜 retainedSpace Retained) (i : Retained) :
    (frame.toOrthonormalBasis i : H) = frame.state i := by
  cases frame with
  | mk J h =>
    subst retainedSpace
    classical
    simp [toOrthonormalBasis, state, EuclideanSpace.basisFun_apply,
      OrthonormalBasis.coe_ofRepr]

/--
Native basis to frame to native basis is the identity.

Project Koios declaration ID: `OPRED-FRAME-LEM-010`.
-/
lemma toOrthonormalBasis_ofOrthonormalBasis (b : OrthonormalBasis Retained 𝕜 retainedSpace) :
    (ofOrthonormalBasis b).toOrthonormalBasis = b := by
  apply DFunLike.coe_injective
  funext i
  apply Subtype.ext
  rw [toOrthonormalBasis_apply, state_ofOrthonormalBasis]

/--
Frame to native basis to frame is the identity.

Project Koios declaration ID: `OPRED-FRAME-LEM-011`.
-/
lemma ofOrthonormalBasis_toOrthonormalBasis (frame : FiniteFrame 𝕜 retainedSpace Retained) :
    ofOrthonormalBasis frame.toOrthonormalBasis = frame := by
  have he : (ofOrthonormalBasis frame.toOrthonormalBasis).embedding = frame.embedding := by
    apply LinearIsometry.toLinearMap_injective
    apply (EuclideanSpace.basisFun Retained 𝕜).toBasis.ext
    intro i
    change (ofOrthonormalBasis frame.toOrthonormalBasis).state i = frame.state i
    rw [state_ofOrthonormalBasis, toOrthonormalBasis_apply]
  exact ext_embedding he

/--
The common-subspace equivalence includes into the ambient space as the original embedding.

Project Koios declaration ID: `OPRED-FRAME-LEM-012`.
-/
@[simp] lemma coe_retainedSubspaceEquiv
    (frame : FiniteFrame 𝕜 retainedSpace Retained) (x : EuclideanSpace 𝕜 Retained) :
    (frame.retainedSubspaceEquiv x : H) = frame.embedding x := by
  cases frame with
  | mk embedding range_eq =>
      subst retainedSpace
      rfl

/--
A retained-coordinate right gauge preserves the exact ambient embedding range.

Project Koios declaration ID: `OPRED-FRAME-LEM-013`.

This is the matrix-free range statement. Matrix projector invariance remains the established
`BG-ALIGNMENT-THM-004` and is not reproved here.
-/
lemma rightGauge_embedding_range (frame : FiniteFrame 𝕜 retainedSpace Retained)
    (gauge : EuclideanSpace 𝕜 Retained ≃ₗᵢ[𝕜] EuclideanSpace 𝕜 Retained) :
    (frame.rightGauge gauge).embedding.toLinearMap.range = frame.embedding.toLinearMap.range :=
  (frame.rightGauge gauge).range_eq.trans frame.range_eq.symm

/--
The identity retained-coordinate equivalence acts trivially.

Project Koios declaration ID: `OPRED-FRAME-LEM-014`.
-/
@[simp] lemma rightGauge_refl (frame : FiniteFrame 𝕜 retainedSpace Retained) :
    frame.rightGauge (LinearIsometryEquiv.refl 𝕜 (EuclideanSpace 𝕜 Retained)) = frame := by
  apply ext_embedding
  rfl

/--
Successive right gauges compose in right-action order.

Project Koios declaration ID: `OPRED-FRAME-LEM-015`.

Applying `gauge₁` and then `gauge₂` gives precomposition by `gauge₁ ∘ gauge₂`, represented
in Mathlib's forward `trans` notation as `gauge₂.trans gauge₁`.
-/
lemma rightGauge_trans (frame : FiniteFrame 𝕜 retainedSpace Retained)
    (gauge₁ gauge₂ :
      EuclideanSpace 𝕜 Retained ≃ₗᵢ[𝕜] EuclideanSpace 𝕜 Retained) :
    (frame.rightGauge gauge₁).rightGauge gauge₂ =
      frame.rightGauge (gauge₂.trans gauge₁) := by
  apply ext_embedding
  rfl

/--
The canonical common-subspace gauge carries the first embedding to the second.

Project Koios declaration ID: `OPRED-FRAME-LEM-016`.
-/
lemma embedding_gaugeBetween (frame other : FiniteFrame 𝕜 retainedSpace Retained) :
    other.embedding = frame.embedding.comp (frame.gaugeBetween other).toLinearIsometry := by
  apply LinearIsometry.ext
  intro x
  change other.embedding x =
    frame.embedding (frame.retainedSubspaceEquiv.symm (other.retainedSubspaceEquiv x))
  rw [← coe_retainedSubspaceEquiv frame, LinearIsometryEquiv.apply_symm_apply,
    coe_retainedSubspaceEquiv]

/--
Acting by the canonical common-subspace gauge gives the second semantic frame.

Project Koios declaration ID: `OPRED-FRAME-LEM-017`.
-/
@[simp] lemma rightGauge_gaugeBetween (frame other : FiniteFrame 𝕜 retainedSpace Retained) :
    frame.rightGauge (frame.gaugeBetween other) = other := by
  apply ext_embedding
  exact (embedding_gaugeBetween frame other).symm

/--
Two frames of the same declared retained subspace differ by a unique right gauge.

Project Koios declaration ID: `OPRED-FRAME-THM-001`.

The witness factors through the common retained subspace and uniqueness follows from injectivity of
the first embedding. No finite-dimensional ambient-space, completeness, Bloch-periodicity, sewing,
or optimization hypothesis is used. This is the native embedding form of the retained-frame gauge
statement following Definition 8.2 in the inspected working monograph; the source's positive complex
matrix dimensions are not needed for this exact common-subspace result.
-/
theorem existsUnique_gaugeBetween (frame other : FiniteFrame 𝕜 retainedSpace Retained) :
    ∃! gauge : EuclideanSpace 𝕜 Retained ≃ₗᵢ[𝕜] EuclideanSpace 𝕜 Retained,
      other.embedding = frame.embedding.comp gauge.toLinearIsometry := by
  refine ⟨frame.gaugeBetween other, embedding_gaugeBetween frame other, ?_⟩
  intro gauge hgauge
  apply LinearIsometryEquiv.ext
  intro x
  apply frame.embedding.injective
  have hgauge_x := congrArg (fun embedding => embedding x) hgauge
  have hcanonical_x := congrArg (fun embedding => embedding x)
    (embedding_gaugeBetween frame other)
  exact hgauge_x.symm.trans hcanonical_x

end FiniteFrame
end ProjectKoios.OperatorReduction
