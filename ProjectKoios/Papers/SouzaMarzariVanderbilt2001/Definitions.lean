/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
Initial formal definitions completed: 2026-12-07
-/
module

public import Mathlib.Analysis.Fourier.AddCircleMulti
public import ProjectKoios.BandGauge.Alignment.FiniteFrame
public import ProjectKoios.BandGauge.Fourier.Torus.NormalizedProduct

/-!
# Souza--Marzari--Vanderbilt foundational definitions

Source-order formal definitions from Section II of Souza, Marzari and Vanderbilt (2001), through
the finite-mesh gauge-invariant spread in equation (7).

## i. Overview

The paper begins with a normalized Brillouin-zone Fourier transform, scalar and composite-band
gauge actions, the total quadratic spread, neighboring-frame overlaps, and the finite weighted
functional `Ω_I`. This module records those definitions before the later disentanglement results.

The three-dimensional Brillouin zone is represented in dimensionless reciprocal coordinates by
the established `NormalizedProductTorus (Fin 3)`. Its measure is the explicit probability measure
`normalizedProductTorusMeasure (Fin 3)`. With this convention the source factor
`v / (8 * π^3)` is absorbed into the normalized measure. The module does not claim the physical-
coordinate change-of-variables theorem relating that factor to raw Lebesgue measure on a particular
reciprocal cell.

Gauge actions reuse Mathlib unitary scalars, the established matrix unitary group, and the
BandGauge right-unitary column-frame action. Position moments retain a caller-supplied measure and
coordinate map. The finite `Ω_I` definition retains the momentum mesh type, displacement inventory,
weights, and cardinality normalization explicitly.

Equation (6), `Ω = Ω_I + Ω_tilde`, is not declared here: the paper cites the earlier
Marzari--Vanderbilt derivation, and a formal decomposition requires definitions and an argument for
both terms rather than a bare copied equality.

## ii. Key results

- `wannierState`: normalized negative-phase Brillouin-torus Fourier coefficient, equation (1).
- `scalarGaugeAction`: pointwise scalar gauge action, equation (2).
- `compositeGaugeAction`: pointwise right unitary frame action, equation (3).
- `wannierPositionMean`, `wannierSquaredPositionMoment`, `totalQuadraticSpread`: equation (4).
- `neighborOverlap`: source-oriented neighboring-frame overlap, equation (5).
- `finiteGaugeInvariantSpread`: finite weighted `Ω_I`, equation (7).

## iii. Table of contents

- A. Source and convention boundary
- B. Normalized Wannier transform
- C. Gauge actions
- D. Position moments and total spread
- E. Neighboring-frame overlap
- F. Finite gauge-invariant spread
- G. Proof schematic

## iv. References

- I. Souza, N. Marzari and D. Vanderbilt, *Maximally localized Wannier functions for entangled
  energy bands*, Physical Review B **65**, 035109 (2001), DOI `10.1103/PhysRevB.65.035109`,
  arXiv `cond-mat/0108084v1`, Section II, equations (1)--(7), printed/PDF pp. 2--3.
- N. Marzari and D. Vanderbilt, *Maximally localized generalized Wannier functions for composite
  energy bands*, Physical Review B **56**, 12847--12865 (1997), DOI
  `10.1103/PhysRevB.56.12847`.

## A. Source and convention boundary

The inspected public arXiv PDF is `cond-mat/0108084v1`, SHA-256
`212c45940705cbff3609926b112e1223eae97dce26c5ca44fc416a862ddb5463`. The source uses
`ψ_(n,k)` for Bloch states, `u_(n,k)` for cell-periodic states, Bravais cell labels `R`, and the
neighbor orientation `k + b`.

The normalized torus model fixes period-one reciprocal coordinates and Haar mass one. It does not
infer reciprocal basis vectors, cell volume, physical units, endpoint representatives, numerical
quadrature, a finite-to-continuum limit, or the source convention `ψ_(n,k+G) = ψ_(n,k)` from an
external calculation. Raw source equations and adaptation boundaries are preserved in the sibling
`source-equations.md` work-leaf document.

## G. Proof schematic

```mermaid
flowchart TD
  Bloch["Supplied Bloch field and normalized Haar measure"]
  Wannier["SMV2001-WANNIER-DEF-001<br/>negative-frequency coefficient"]
  Amplitudes["Supplied scalar amplitudes and position coordinates"]
  First["SMV2001-SPREAD-DEF-001<br/>position mean"]
  Bloch --> Wannier
  Amplitudes --> First
  Amplitudes --> Second["SMV2001-SPREAD-DEF-002<br/>second moment"]
  First --> Spread["SMV2001-SPREAD-DEF-003<br/>total quadratic spread"]
  Second --> Spread
  Frame["Supplied finite matrix frame field"]
  Overlap["SMV2001-OVERLAP-DEF-001<br/>neighborOverlap"]
  Frame --> Overlap
  Overlap --> Finite["SMV2001-SPREAD-DEF-004<br/>finite weighted overlap loss"]
  Mesh["Explicit mesh, displacements and weights"] --> Finite
  Wannier -. "No physical amplitude realization proved" .-> Amplitudes
  Spread -. "Source Eqn. (6) not proved" .-> Finite
```
-/

@[expose] public section

noncomputable section

open scoped BigOperators Matrix
open MeasureTheory

namespace ProjectKoios.Papers.SouzaMarzariVanderbilt2001

open ProjectKoios.BandGauge.Alignment
open ProjectKoios.BandGauge.Fourier.Torus

/-! ## B. Normalized Wannier transform -/

/--
The normalized negative-phase Brillouin-torus Fourier coefficient of a Bloch-state field.

Project Koios declaration ID: `SMV2001-WANNIER-DEF-001`.

## Mathematical role

For band label `n` and Bravais cell label `R`, this is the dimensionless reciprocal-coordinate
form of source equation (1):

`∫ k, exp (-i k · R) • ψ n k`.

The character `UnitAddTorus.mFourier (-R)` fixes the negative phase. The explicit measure
`normalizedProductTorusMeasure Dimension` has total mass one, so the source factor
`v / (8 * π^3)` is represented by the normalized-coordinate measure rather than by an additional
scalar in the integrand.

## Assumptions and scope

`blochState` may take values in any complex normed space. No completeness, continuity,
measurability,
integrability, normalization, reciprocal-periodicity, eigenstate, or localization hypothesis is
built into the definition. Mathlib's Bochner integral returns zero for an incomplete codomain or
nonintegrable input; analytical claims must supply the appropriate hypotheses explicitly.

## Source

`[SouzaMarzariVanderbilt2001, Eqn. (1)]`, Section II, printed/PDF p. 2. The replacement
of physical reciprocal coordinates and `v / (8 * π^3)` by normalized period-one coordinates is an
explicit Lean adaptation, not a source claim about an unspecified coordinate map.
-/
noncomputable def wannierState
    {Band State : Type*} [NormedAddCommGroup State] [NormedSpace ℂ State]
    (blochState : Band → NormalizedProductTorus (Fin 3) → State)
    (band : Band) (cell : Fin 3 → ℤ) : State :=
  ∫ momentum,
    UnitAddTorus.mFourier (-cell) momentum • blochState band momentum
      ∂normalizedProductTorusMeasure (Fin 3)

/-! ## C. Gauge actions -/

/--
Pointwise scalar gauge action on a single-band state field.

Project Koios declaration ID: `SMV2001-GAUGE-DEF-001`.

## Mathematical role

At momentum `k`, the transformed state is `phase k • state k`. The value
`phase k : unitary ℂ` encodes the source factor `exp (i * φ(k))` by its unit-modulus property
without choosing a real-valued phase lift.

## Conventions and scope

This is scalar multiplication of states, not conjugation of scalar operators. No regularity,
periodicity, or compatibility with the Wannier transform is inferred.

## Source

`[SouzaMarzariVanderbilt2001, Eqn. (2)]`, Section II, printed/PDF p. 2.
-/
def scalarGaugeAction
    {Momentum State : Type*} [AddCommMonoid State] [Module ℂ State]
    (phase : Momentum → unitary ℂ) (state : Momentum → State)
    (momentum : Momentum) : State :=
  (phase momentum : ℂ) • state momentum

/--
Pointwise right unitary gauge action on a composite-band column frame.

Project Koios declaration ID: `SMV2001-GAUGE-DEF-002`.

## Mathematical role

At momentum `k`, the transformed frame is `frame k * gauge k`. For column frames, its `n`-th
column is `∑ m, frame_m(k) * gauge(k)_(m,n)`, exactly fixing the index order and right-action side
in source equation (3).

## Conventions and scope

The definition reuses `rightUnitaryFrame`; it does not define a second frame or matrix-unitary
framework. It changes frame coordinates while preserving the represented projector when the frame
is orthonormal, but that preservation theorem is owned by the BandGauge frame module and is not
restated here.

## Source

`[SouzaMarzariVanderbilt2001, Eqn. (3)]`, Section II, printed/PDF p. 2.
-/
def compositeGaugeAction
    {Momentum Ambient Retained : Type*}
    [Fintype Retained] [DecidableEq Retained]
    (gauge : Momentum → Matrix.unitaryGroup Retained ℂ)
    (frame : Momentum → ComplexFrame Ambient Retained)
    (momentum : Momentum) : ComplexFrame Ambient Retained :=
  rightUnitaryFrame (frame momentum) (gauge momentum)

/-! ## D. Position moments and total spread -/

/--
The position mean of one Wannier amplitude with respect to an explicit measure and coordinate map.

Project Koios declaration ID: `SMV2001-SPREAD-DEF-001`.

## Mathematical role

This binds the position mean in `[SouzaMarzariVanderbilt2001, Eqn. (4)]` to the integral
`∫ x, |w_n(x)|^2 • position(x) ∂measure`.

## Assumptions and scope

Normalization and finite first moment are not built into the value. The caller supplies both the
position-space measure and the Euclidean coordinate map; neither is inferred from a physical model.
-/
noncomputable def wannierPositionMean
    {Band Position : Type*} [MeasurableSpace Position]
    (measure : Measure Position)
    (position : Position → EuclideanSpace ℝ (Fin 3))
    (wannier : Band → Position → ℂ) (band : Band) : EuclideanSpace ℝ (Fin 3) :=
  ∫ point, ‖wannier band point‖ ^ 2 • position point ∂measure

/--
The squared-position moment of one Wannier amplitude for an explicit measure and coordinate map.

Project Koios declaration ID: `SMV2001-SPREAD-DEF-002`.

## Mathematical role

This binds the second moment in `[SouzaMarzariVanderbilt2001, Eqn. (4)]` to
`∫ x, ‖position(x)‖^2 * |w_n(x)|^2 ∂measure`.

## Assumptions and scope

Normalization and finite second moment are not built into the value. The squared Euclidean norm is
used for `r^2`; no lattice-site, radial, or periodic representative is inferred.
-/
noncomputable def wannierSquaredPositionMoment
    {Band Position : Type*} [MeasurableSpace Position]
    (measure : Measure Position)
    (position : Position → EuclideanSpace ℝ (Fin 3))
    (wannier : Band → Position → ℂ) (band : Band) : ℝ :=
  ∫ point, ‖position point‖ ^ 2 * ‖wannier band point‖ ^ 2 ∂measure

/--
The sum of quadratic spreads of a finite Wannier family.

Project Koios declaration ID: `SMV2001-SPREAD-DEF-003`.

## Mathematical role

For every band `n`, subtract the squared norm of the position mean from the squared-position moment
and sum over the finite band family. This is source equation (4).

## Assumptions and scope

The definition does not assert nonnegativity, normalized states, finite moments, orthogonality,
localization, or existence of a minimizing gauge. Those require separate hypotheses and proofs.

## Source

`[SouzaMarzariVanderbilt2001, Eqn. (4)]`, Section II, printed/PDF p. 2.
-/
noncomputable def totalQuadraticSpread
    {Band Position : Type*} [Fintype Band] [MeasurableSpace Position]
    (measure : Measure Position)
    (position : Position → EuclideanSpace ℝ (Fin 3))
    (wannier : Band → Position → ℂ) : ℝ :=
  ∑ band,
    (wannierSquaredPositionMoment measure position wannier band -
      ‖wannierPositionMean measure position wannier band‖ ^ 2)

/-! ## E. Neighboring-frame overlap -/

/--
The source-oriented overlap matrix between frames at `k` and `k + b`.

Project Koios declaration ID: `SMV2001-OVERLAP-DEF-001`.

## Mathematical role

For column frames, the matrix is `frame kᴴ * frame (k + b)`. Its entry `(m, n)` is the inner
product of column `m` at `k` with column `n` at `k + b`, matching source equation (5).

## Conventions and scope

The displacement acts on the right as `k + b`, and the first frame is conjugate-transposed. No
endpoint identification, reciprocal sewing, orthonormality, invertibility, or numerical overlap
certificate is inferred.

## Source

`[SouzaMarzariVanderbilt2001, Eqn. (5)]`, Section II, printed/PDF p. 3.
-/
noncomputable def neighborOverlap
    {Momentum Ambient Retained : Type*} [Add Momentum]
    [Fintype Ambient]
    (frame : Momentum → ComplexFrame Ambient Retained)
    (momentum displacement : Momentum) : Matrix Retained Retained ℂ :=
  (frame momentum)ᴴ * frame (momentum + displacement)

/-! ## F. Finite gauge-invariant spread -/

/--
The finite weighted gauge-invariant spread `Ω_I` on an explicitly supplied momentum mesh.

Project Koios declaration ID: `SMV2001-SPREAD-DEF-004`.

## Mathematical role

The momentum type is the complete finite mesh, so `Fintype.card Momentum` is the source `N_kp`.
For each mesh point `k` and supplied displacement `b`, the summand is

`weight b * (N - ∑ m, ∑ n, |neighborOverlap frame k b m n|^2)`.

The outer reciprocal cardinality is therefore the exact normalization in source equation (7).

## Assumptions and conventions

The displacement inventory is a `Finset`, and weights are supplied explicitly. The definition
does not require a nonempty mesh, nonnegative weights, or orthonormal frames, authenticate source
mesh or finite-difference stencil data, or infer periodic endpoint closure. Source-facing uses must
supply mesh nonemptiness and any further conditions. Equation (6)'s decomposition is not asserted.

## Source

`[SouzaMarzariVanderbilt2001, Eqn. (7)]`, Section II, printed/PDF p. 3. Equation (8)
later names the parenthesized mismatch as `T_(k,b)`; `Spillage.lean` supplies that local name and
formalizes equation (9).
-/
noncomputable def finiteGaugeInvariantSpread
    {Momentum Ambient Retained : Type*} [Add Momentum]
    [Fintype Momentum]
    [Fintype Ambient] [Fintype Retained]
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (frame : Momentum → ComplexFrame Ambient Retained) : ℝ :=
  (Fintype.card Momentum : ℝ)⁻¹ *
    ∑ momentum, ∑ displacement ∈ displacements,
      weight displacement *
        ((Fintype.card Retained : ℝ) -
          ∑ m, ∑ n, ‖neighborOverlap frame momentum displacement m n‖ ^ 2)

end ProjectKoios.Papers.SouzaMarzariVanderbilt2001
