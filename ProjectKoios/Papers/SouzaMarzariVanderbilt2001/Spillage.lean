/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
Formal proof completed: 2026-12-07
-/
module

public import ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Definitions

import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.ProjectorDistance

/-!
# Souza--Marzari--Vanderbilt neighboring-subspace spillage

The finite weighted-spillage rewrite, single-link projector identity, pointwise-unitary gauge
invariance, local nonnegativity, and zero-spillage characterization from Sections III.A--III.B of
Souza, Marzari and Vanderbilt (2001).

## i. Overview

A frame field assigns an equal-rank rectangular complex frame to every momentum label. The
source-order module `Definitions.lean` supplies the overlap

`neighborOverlap frame k b = frame kᴴ * frame (k + b)`

and the finite weighted functional in equation (7). The local spillage subtracts the squared
entrywise power of this overlap from the retained rank. For orthonormal frames at the two endpoints,
it equals the real trace of the projector at `k` against the complementary projector at `k + b`.

This work-specific module consumes reusable matrix mathematics from
`Mathematics/ForMathlib/Analysis/Matrix/ProjectorDistance.lean` and the established BandGauge
column-frame/projector conventions. It owns the source momentum-neighbor binding, not a second
projector or Frobenius framework.

## ii. Key results

- `neighborSpillage`: the source-oriented local mismatch at `(k, b)`.
- `finiteGaugeInvariantSpread_eq_weighted_neighborSpillage`: Souza--Marzari--Vanderbilt
  equation (8).
- `neighborSpillage_eq_trace_projector_complement`: Souza--Marzari--Vanderbilt equation (9).
- `neighborSpillage_compositeGaugeAction`: local spillage is invariant under endpoint gauges.
- `finiteGaugeInvariantSpread_compositeGaugeAction`: the finite spread is pointwise-gauge invariant.
- `neighborSpillage_nonneg`: local orthonormal-frame spillage is nonnegative.
- `finiteGaugeInvariantSpread_nonneg`: nonnegative weights give a nonnegative finite spread.
- `neighborSpillage_eq_zero_iff_projector_eq`: zero spillage exactly means equal projectors.

## iii. Table of contents

- A. Source and convention boundary
- B. Weighted finite spread
- C. Neighboring-subspace identity
- D. Pointwise-unitary gauge invariance
- E. Nonnegativity
- F. Zero-spillage characterization
- G. Proof schematic

## iv. References

- I. Souza, N. Marzari and D. Vanderbilt, *Maximally localized Wannier functions for entangled
  energy bands*, Physical Review B **65**, 035109 (2001), DOI `10.1103/PhysRevB.65.035109`,
  arXiv `cond-mat/0108084v1`, Section III.B, equations (8)--(9), printed/PDF p. 4.

## A. Source and convention boundary

The inspected public arXiv PDF is `cond-mat/0108084v1`, SHA-256
`212c45940705cbff3609926b112e1223eae97dce26c5ca44fc416a862ddb5463`. The source uses
orthonormal Bloch-like states at `k` and `k + b`, equal rank `N`, overlap entries
`M_mn^(k,b) = <u_mk | u_n,k+b>`, projector `P_k`, and complement `Q_k = 1 - P_k`.

Lean represents the two frames as column matrices over `ℂ`. The overlap orientation is therefore
`frame kᴴ * frame (k + b)`, and the ambient projector is the established
`frameProjector frame = frame * frameᴴ`. The theorem is finite and exact. It neither identifies a
runtime mesh with the source mesh nor supplies an energy-window, band-ordering, Bloch-periodicity,
continuum-smoothness, or numerical-orthonormality certificate.

## B. Weighted finite spread

`Definitions.lean` records equation (7) with an explicit finite momentum type, displacement
inventory, weights, and cardinality normalization. The first lemma below formalizes equation (8) by
naming its parenthesized mismatch as the local spillage.

## C. Neighboring-subspace identity

The second lemma formalizes the single-link projector identity in equation (9).

## D. Pointwise-unitary gauge invariance

Equation (9) makes the local spillage depend only on the two endpoint projectors. The established
BandGauge right-unitary action preserves those projectors. The final two lemmas combine these facts
locally and then aggregate them through equation (8).

## E. Nonnegativity

The complementary projector in equation (9) is positive semidefinite. The reusable matrix lemma
turns this into nonnegativity of the projector-complement trace, and the paper adapter restores the
source momentum-neighbor labels. A second lemma aggregates the local inequality through equation
(8) when every supplied displacement weight is nonnegative.

## F. Zero-spillage characterization

For equal-rank orthonormal frames, vanishing local spillage is equivalent to equality of the two
ambient projector matrices. This is the exact finite-coordinate meaning of the source statement that
spillage vanishes when the neighboring retained spaces are identical.

## G. Proof schematic

```mermaid
flowchart TD
    field["Frame field F(k), momentum k, displacement b"]
    endpointOrtho["Exact F(k)-star F(k) = I<br/>and F(k+b)-star F(k+b) = I"]
    sourceOverlap["SMV2001-OVERLAP-DEF-001<br/>M(k,b) = F(k)-star F(k+b)"]
    generic["MATH-MATRIX-PROJECTOR-LEM-001<br/>generic equal-rank frame identity"]
    sourceDef["SMV2001-SPILLAGE-DEF-001<br/>T(k,b) = rank minus overlap-entry power"]
    globalDef["SMV2001-SPREAD-DEF-004<br/>finite weighted overlap-loss sum"]
    weightedLemma["SMV2001-SPREAD-LEM-001<br/>Omega_I = normalized weighted sum of T(k,b)"]
    projector["Established BandGauge projector<br/>P(F) = F F-star"]
    sourceLemma["SMV2001-SPILLAGE-LEM-001<br/>T(k,b) = re tr P(k)(I-P(k+b))"]
    gauge["SMV2001-GAUGE-DEF-002<br/>pointwise right-unitary frame action"]
    projectorInvariant["BG-ALIGNMENT-THM-004<br/>right-unitary action preserves P(F)"]
    localInvariant["SMV2001-SPILLAGE-LEM-002<br/>local spillage is gauge invariant"]
    globalInvariant["SMV2001-SPREAD-LEM-002<br/>finite spread is gauge invariant"]
    genericNonneg["MATH-MATRIX-PROJECTOR-LEM-002<br/>orthonormal-frame spillage is nonnegative"]
    sourceNonneg["SMV2001-SPILLAGE-LEM-003<br/>0 less than or equal to T(k,b)"]
    weightsNonneg["Explicit nonnegative weights<br/>on the displacement inventory"]
    globalNonneg["SMV2001-SPREAD-LEM-003<br/>0 less than or equal to finite Omega_I"]
    genericZero["MATH-MATRIX-PROJECTOR-LEM-003<br/>spillage = 0 iff projectors are equal"]
    sourceZero["SMV2001-SPILLAGE-LEM-004<br/>T(k,b) = 0 iff P(k) = P(k+b)"]

    field --> sourceOverlap
    sourceOverlap --> sourceDef
    sourceOverlap --> globalDef
    sourceDef --> weightedLemma
    globalDef --> weightedLemma
    endpointOrtho --> generic
    sourceDef --> sourceLemma
    generic --> sourceLemma
    projector --> sourceLemma
    gauge --> projectorInvariant
    sourceLemma --> localInvariant
    projectorInvariant --> localInvariant
    endpointOrtho --> localInvariant
    weightedLemma --> globalInvariant
    localInvariant --> globalInvariant
    endpointOrtho --> genericNonneg
    genericNonneg --> sourceNonneg
    sourceDef --> sourceNonneg
    sourceNonneg --> globalNonneg
    weightedLemma --> globalNonneg
    weightsNonneg --> globalNonneg
    endpointOrtho --> genericZero
    genericZero --> sourceZero
    sourceDef --> sourceZero
```
-/

@[expose] public section

open scoped BigOperators ComplexConjugate Matrix

namespace ProjectKoios.Papers.SouzaMarzariVanderbilt2001

open ProjectKoios.BandGauge.Alignment

variable {Momentum Ambient Retained : Type*} [Add Momentum]
  [Fintype Ambient] [DecidableEq Ambient]
  [Fintype Retained] [DecidableEq Retained]

/--
The local spillage between equal-rank frames at `k` and `k + b`.

Project Koios declaration ID: `SMV2001-SPILLAGE-DEF-001`.

## Mathematical statement

For a frame field `frame`, momentum `k`, and displacement `b`, the value is

`card Retained - ∑ m, ∑ n, ‖(frame kᴴ * frame (k + b)) m n‖²`.

## Conventions

Frames are column matrices, the displacement acts by `k + b`, and the overlap has the source
orientation `frame kᴴ * frame (k + b)`. No endpoint identification or reciprocal sewing is
inferred.

## Source

`[SouzaMarzariVanderbilt2001, Eqn. (9)]`, printed/PDF p. 4, defines `T_(k,b)`.
`[SouzaMarzariVanderbilt2001, Eqn. (8)]` supplies the normalized weighted sum.

## Scope

Orthonormality is not built into the value. It is supplied to the identity below, matching the
source's Bloch-like frames.
-/
noncomputable def neighborSpillage
    (frame : Momentum → ComplexFrame Ambient Retained) (k b : Momentum) : ℝ :=
  (Fintype.card Retained : ℝ) -
    ∑ m, ∑ n, ‖neighborOverlap frame k b m n‖ ^ 2

omit [DecidableEq Ambient] [DecidableEq Retained] in
/--
The finite gauge-invariant spread is the normalized weighted sum of local spillages.

Project Koios declaration ID: `SMV2001-SPREAD-LEM-001`.

## Mathematical statement

For an explicit finite momentum mesh, displacement inventory, and weight function,

`finiteGaugeInvariantSpread displacements weight frame`

is `(card Momentum)⁻¹` times the sum of
`weight b * neighborSpillage frame k b` over all mesh points `k` and supplied displacements `b`.

## Assumptions

No orthonormality, weight sign, mesh nonemptiness, periodic closure, or numerical authentication is
needed for this exact rewrite. Source-facing uses require a nonempty mesh so that the cardinality
normalization has its intended meaning.

## Source and proof ownership

This formalizes `[SouzaMarzariVanderbilt2001, Eqn. (8)]`, printed/PDF p. 4, using
`[SouzaMarzariVanderbilt2001, Eqn. (7)]`'s definition from `Definitions.lean`.
The source names the parenthesized overlap loss `T_(k,b)`. The proof is definitional
unfolding and introduces no additional mathematical assumption.

## Scope

The lemma does not prove nonnegativity, gauge invariance, equality with a continuum spread,
finite-difference consistency, minimization, or convergence.
-/
lemma finiteGaugeInvariantSpread_eq_weighted_neighborSpillage
    [Fintype Momentum]
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (frame : Momentum → ComplexFrame Ambient Retained) :
    finiteGaugeInvariantSpread displacements weight frame =
      (Fintype.card Momentum : ℝ)⁻¹ *
        ∑ momentum, ∑ displacement ∈ displacements,
          weight displacement * neighborSpillage frame momentum displacement := by
  rfl

/--
Neighboring equal-rank orthonormal-frame spillage is the projector-complement trace.

Project Koios declaration ID: `SMV2001-SPILLAGE-LEM-001`.

## Mathematical statement

With `P_k = frameProjector (frame k)`, the exact identity is

`neighborSpillage frame k b = re (trace (P_k * (1 - P_(k+b))))`.

## Assumptions

The frames at `k` and `k + b` have orthonormal columns and share the finite retained label type.
No invertibility or full-rank condition is imposed on their cross-overlap.

## Source

This formalizes `[SouzaMarzariVanderbilt2001, Eqn. (9)]`, printed/PDF p. 4.
`finiteGaugeInvariantSpread` supplies the
surrounding weighted-sum context from equations (7)--(8). The source prints the equality and its
mismatch interpretation; the reusable matrix module supplies the expanded trace proof.

## Scope

The conclusion is a single finite link. It does not prove nonnegativity, the source's zero-spillage
subspace characterization, minimization of the global functional, convergence of the iterative
algorithm, or any continuum or physical localization statement.
-/
lemma neighborSpillage_eq_trace_projector_complement
    (frame : Momentum → ComplexFrame Ambient Retained) (k b : Momentum)
    (hk : IsOrthonormalFrame (frame k))
    (hkb : IsOrthonormalFrame (frame (k + b))) :
    neighborSpillage frame k b =
      (Matrix.trace
        (frameProjector (frame k) * (1 - frameProjector (frame (k + b))))).re := by
  simpa only [neighborSpillage, neighborOverlap, ProjectKoios.Matrix.frameSpillage,
    frameProjector, IsOrthonormalFrame] using
    ProjectKoios.Matrix.frameSpillage_eq_re_trace_projector_mul_complement
      (frame k) (frame (k + b)) hk hkb

/--
Local spillage is invariant under independent right-unitary gauges at its two endpoints.

Project Koios declaration ID: `SMV2001-SPILLAGE-LEM-002`.

## Mathematical statement

If the original frames at `k` and `k + b` have orthonormal columns, then applying the pointwise
composite gauge to the entire frame field leaves `neighborSpillage frame k b` unchanged. The gauges
at the two endpoints may be different.

## Source and proof ownership

This derives finite local invariance from `[SouzaMarzariVanderbilt2001, Eqn. (9)]`
and `[SouzaMarzariVanderbilt2001, Eqn. (3)]`. The source states `Ω_I` is intrinsic to
the manifold of states: Souza, Marzari and Vanderbilt (2001), Section
III.A, printed/PDF p. 3. It is also the direct frame-invariance consequence of the projector formula
in Section III.B, equations (8)--(9), printed/PDF p. 4, together with the right-unitary gauge action
in equation (3), printed/PDF p. 2. The Lean proof is an independently checked reader expansion: use
equation (9), preserve endpoint orthonormality, and rewrite both transformed projectors by the
established BandGauge projector-invariance theorem.

## Scope

The lemma assumes exact endpoint orthonormality. It proves no regularity of the gauge field, sewing,
continuum gauge invariance, runtime-array correspondence, positivity, or zero-spillage criterion.
-/
lemma neighborSpillage_compositeGaugeAction
    (gauge : Momentum → Matrix.unitaryGroup Retained ℂ)
    (frame : Momentum → ComplexFrame Ambient Retained) (k b : Momentum)
    (hk : IsOrthonormalFrame (frame k))
    (hkb : IsOrthonormalFrame (frame (k + b))) :
    neighborSpillage (compositeGaugeAction gauge frame) k b =
      neighborSpillage frame k b := by
  rw [neighborSpillage_eq_trace_projector_complement
      (compositeGaugeAction gauge frame) k b
      (rightUnitaryFrame_isOrthonormal (frame k) (gauge k) hk)
      (rightUnitaryFrame_isOrthonormal (frame (k + b)) (gauge (k + b)) hkb),
    neighborSpillage_eq_trace_projector_complement frame k b hk hkb]
  simp only [compositeGaugeAction, frameProjector_rightUnitaryFrame]

/--
The finite gauge-invariant spread is invariant under a pointwise right-unitary frame gauge.

Project Koios declaration ID: `SMV2001-SPREAD-LEM-002`.

## Mathematical statement

For an orthonormal frame at every point of the finite momentum type, applying any pointwise
retained-space unitary field through `compositeGaugeAction` leaves
`finiteGaugeInvariantSpread displacements weight frame` unchanged.

## Assumptions

Every original frame has orthonormal columns. The gauge is only pointwise unitary; no continuity,
periodicity, sewing, or branch choice is required. The exact finite identity requires no weight-sign
condition or mesh nonemptiness, though source-facing use still requires a nonempty authenticated
mesh and intended finite-difference weights.

## Source and proof ownership

This is finite invariance of `[SouzaMarzariVanderbilt2001, Eqn. (7)]` using the gauge in
`[SouzaMarzariVanderbilt2001, Eqn. (3)]`. It formalizes the intrinsic-manifold statement
in Section III.A, printed/PDF p. 3. The Lean proof
aggregates the preceding local projector-invariance lemma through the equation (8) weighted-spillage
rewrite. The source does not print this finite-sum proof separately.

## Scope

The result concerns the exact finite equation (7) functional only. It does not establish equation
(6), invariance of `totalQuadraticSpread`, nonnegativity, finite-to-continuum consistency,
smoothness, localization, minimization, or numerical gauge invariance of runtime arrays.
-/
lemma finiteGaugeInvariantSpread_compositeGaugeAction
    [Fintype Momentum]
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (gauge : Momentum → Matrix.unitaryGroup Retained ℂ)
    (frame : Momentum → ComplexFrame Ambient Retained)
    (hframe : ∀ momentum, IsOrthonormalFrame (frame momentum)) :
    finiteGaugeInvariantSpread displacements weight
        (compositeGaugeAction gauge frame) =
      finiteGaugeInvariantSpread displacements weight frame := by
  have hinvariant (momentum displacement : Momentum) :
      neighborSpillage (compositeGaugeAction gauge frame) momentum displacement =
        neighborSpillage frame momentum displacement :=
    neighborSpillage_compositeGaugeAction gauge frame momentum displacement
      (hframe momentum) (hframe (momentum + displacement))
  rw [finiteGaugeInvariantSpread_eq_weighted_neighborSpillage,
    finiteGaugeInvariantSpread_eq_weighted_neighborSpillage]
  simp_rw [hinvariant]

/--
Neighboring equal-rank orthonormal-frame spillage is nonnegative.

Project Koios declaration ID: `SMV2001-SPILLAGE-LEM-003`.

## Mathematical statement

If the frames at `k` and `k + b` have orthonormal columns, then

`0 ≤ neighborSpillage frame k b`.

## Source and proof ownership

This is the nonnegative mismatch interpretation of
`[SouzaMarzariVanderbilt2001, Eqn. (9)]`:
Souza, Marzari and Vanderbilt (2001), Section III.B, equations (8)--(9), printed/PDF p. 4. The
source prints the projector-complement trace and mismatch interpretation but not an expanded
positivity proof. The reusable matrix lemma proves that the complementary projector is positive
semidefinite, that its sandwich by the left frame has nonnegative real trace, and that trace cycling
recovers the equation (9) expression. This paper adapter only restores the `k` and `k + b` labels.

## Scope

The result is an exact finite single-link inequality. It does not prove that zero spillage implies
equal subspaces, establish an upper bound, authenticate numerical orthonormality, or imply global
minimization, smoothness, localization, topology, or continuum consistency.
-/
lemma neighborSpillage_nonneg
    (frame : Momentum → ComplexFrame Ambient Retained) (k b : Momentum)
    (hk : IsOrthonormalFrame (frame k))
    (hkb : IsOrthonormalFrame (frame (k + b))) :
    0 ≤ neighborSpillage frame k b := by
  simpa only [neighborSpillage, neighborOverlap, ProjectKoios.Matrix.frameSpillage,
    IsOrthonormalFrame] using
    ProjectKoios.Matrix.frameSpillage_nonneg (frame k) (frame (k + b)) hk hkb

/--
Nonnegative displacement weights give a nonnegative finite gauge-invariant spread.

Project Koios declaration ID: `SMV2001-SPREAD-LEM-003`.

## Mathematical statement

Assume every supplied frame has orthonormal columns and every weight in the explicit displacement
inventory is nonnegative. Then

`0 ≤ finiteGaugeInvariantSpread displacements weight frame`.

## Source and proof ownership

This is a conditional adaptation of `[SouzaMarzariVanderbilt2001, Eqn. (7)]`, p. 3,
and `[SouzaMarzariVanderbilt2001, Eqn. (8)]`, p. 4. The source says
`w_b` arises from the finite-difference discretization but does not state a standalone sign theorem
for an arbitrary supplied stencil. Lean therefore records nonnegativity of the relevant weights as
an explicit hypothesis rather than inferring it from the source notation. The proof multiplies each
local nonnegative spillage by its nonnegative weight, sums, and applies the nonnegative reciprocal
mesh-cardinality factor.

## Scope

The exact inequality permits an empty momentum type because the normalization is totalized. It does
not authenticate source finite-difference weights, prove equation (6), establish nonnegativity for
signed stencils, or infer continuum consistency, minimization, localization, or numerical evidence.
-/
lemma finiteGaugeInvariantSpread_nonneg
    [Fintype Momentum]
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (frame : Momentum → ComplexFrame Ambient Retained)
    (hweight : ∀ displacement ∈ displacements, 0 ≤ weight displacement)
    (hframe : ∀ momentum, IsOrthonormalFrame (frame momentum)) :
    0 ≤ finiteGaugeInvariantSpread displacements weight frame := by
  rw [finiteGaugeInvariantSpread_eq_weighted_neighborSpillage]
  apply mul_nonneg
  · exact inv_nonneg.mpr (Nat.cast_nonneg (Fintype.card Momentum))
  · apply Finset.sum_nonneg
    intro momentum _
    apply Finset.sum_nonneg
    intro displacement hdisplacement
    exact mul_nonneg (hweight displacement hdisplacement)
      (neighborSpillage_nonneg frame momentum displacement
        (hframe momentum) (hframe (momentum + displacement)))

/--
Zero neighboring equal-rank orthonormal-frame spillage is equivalent to projector equality.

Project Koios declaration ID: `SMV2001-SPILLAGE-LEM-004`.

Source anchor: `[SouzaMarzariVanderbilt2001, Eqn. (9)]`. The reverse implication is
reader-derived, not a separately printed source theorem.

## Mathematical statement

If the frames at `k` and `k + b` have orthonormal columns, then

`neighborSpillage frame k b = 0`

if and only if

`frameProjector (frame k) = frameProjector (frame (k + b))`.

## Source and proof ownership

This is an independently checked reader expansion of the source statement that `T_(k,b)` vanishes
when the two retained spaces are identical: Souza, Marzari and Vanderbilt (2001), Section III.B,
equation (9), printed/PDF p. 4. The printed wording gives the zero value for identical spaces;
the converse is derived here from equation (9) and the source's equal-rank orthonormal-frame
assumptions. The reusable proof turns zero projector-complement trace into a zero Gram matrix,
obtains containment of the left frame in the right range, and uses the common finite retained type
to construct a square unitary overlap and conclude projector equality. The reverse implication uses
projector idempotence.
This paper adapter restores the source momentum-neighbor labels without attributing the expanded iff
proof to the paper.

## Scope

The formal endpoint is equality of ambient projector matrices representing the two subspaces. The
lemma does not construct or compare separate abstract submodule objects, authenticate numerical
ranks or tolerances, or infer smoothness, topology, localization, minimization, or continuum claims.
-/
lemma neighborSpillage_eq_zero_iff_projector_eq
    (frame : Momentum → ComplexFrame Ambient Retained) (k b : Momentum)
    (hk : IsOrthonormalFrame (frame k))
    (hkb : IsOrthonormalFrame (frame (k + b))) :
    neighborSpillage frame k b = 0 ↔
      frameProjector (frame k) = frameProjector (frame (k + b)) := by
  simpa only [neighborSpillage, neighborOverlap, ProjectKoios.Matrix.frameSpillage,
    frameProjector, IsOrthonormalFrame] using
    ProjectKoios.Matrix.frameSpillage_eq_zero_iff_projector_eq
      (frame k) (frame (k + b)) hk hkb

end ProjectKoios.Papers.SouzaMarzariVanderbilt2001
