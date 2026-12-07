/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
Initial formalization completed: 2026-12-07
-/
module

public import ProjectKoios.Papers.Lowdin1950.SymmetricOrthonormalization

/-!
# Souza--Marzari--Vanderbilt projected-trial-orbital initialization

A finite complex matrix binding of `[SouzaMarzariVanderbilt2001, Eqn. (22)]` and
`[SouzaMarzariVanderbilt2001, Eqn. (23)]`: projection then symmetric orthonormalization.

## i. Overview

At a fixed momentum, the source projects localized trial orbitals into the outer-window Bloch
frame. If `B` is the outer-window column frame and `G` is the trial-orbital column frame, the
coefficient matrix is `A = Bᴴ * G`, and the projected trial frame is `B * A`. The source overlap
matrix is `S = Aᴴ * A`.

When the outer-window columns are orthonormal, the projected frame has Gram matrix `S`. The source
initial frame is therefore

`B * A * (CFC.sqrt S)⁻¹`.

This module identifies that value with the Löwdin 1950 symmetric orthonormalization of the
projected trial frame. If `S` is positive definite, the result has exact orthonormal columns and
multiplication by `CFC.sqrt S` reconstructs the projected trial frame.

Positive definiteness is the explicit full-projected-rank premise. The declarations remain total
for an empty trial-label type; a source-facing application must separately establish the intended
positive band count. The paper does not specify a pseudoinverse, rank threshold, null-space
completion, floating-point certificate or response to linearly dependent projected trials, and
none is introduced here.

## ii. Key results

- `trialProjectionCoefficients`: equation (22) coefficients `A = Bᴴ * G`.
- `projectedTrialFrame`: equation (22) projected trial orbitals `B * A`.
- `projectedTrialOverlap`: equation (23) overlap matrix `S = Aᴴ * A`.
- `lowdinInitialFrame`: equation (23) initial frame `B * A * sqrt(S)⁻¹`.
- `projectedTrialFrame_gram_eq_overlap`: source equality between the projected Gram matrix and `S`.
- `lowdinInitialFrame_eq_symmetricOrthonormalization`: bridge to the Löwdin 1950 source adapter.
- `lowdinInitialFrame_isOrthonormal`: exact orthonormality under full projected rank.
- `lowdinInitialFrame_mul_sqrt_overlap`: exact reconstruction of the projected trial frame.

## iii. Table of contents

- A. Projected trial orbitals
- B. Source overlap and initial frame
- C. Exact source consequences
- D. Proof schematic

## iv. References

- I. Souza, N. Marzari and D. Vanderbilt, *Maximally localized Wannier functions for entangled
  energy bands*, Physical Review B **65**, 035109 (2001), DOI
  `10.1103/PhysRevB.65.035109`, arXiv `cond-mat/0108084v1`, Section III.D, equations (22)--(23),
  printed/PDF p. 5.
- P.-O. Löwdin, *On the Non-Orthogonality Problem Connected with the Use of Atomic Wave Functions
  in the Theory of Molecules and Crystals*, Journal of Chemical Physics **18**(3), 365--375
  (1950), DOI `10.1063/1.1747632`, equation (1) and equations (15)--(21), printed pp. 365 and 367.

## A. Source and adaptation boundary

The inspected public SMV arXiv PDF has SHA-256
`212c45940705cbff3609926b112e1223eae97dce26c5ca44fc416a862ddb5463`. The inspected local Löwdin
scan has SHA-256 `e772455104c7a2de3dd7c508a3d1a9cef4e39b01e3f920f3d56338f54ab87d35`.
No source PDF or transcript bytes are stored in this repository.

The source works pointwise in momentum and uses physical Bloch and trial orbitals. This module
consumes finite coordinate frames already represented in one common ambient basis. It neither
constructs that representation nor authenticates a runtime outer energy window, Bloch eigenstate
or localized trial orbital.

The symbol `S` has different source meanings in the two papers. SMV equation (23) uses `S = AᴴA`
for the full projected Gram matrix. Löwdin equation (1) uses `S` for the correction satisfying
`1 + S = Gram`. The bridge below respects both conventions and does not identify the two matrices.

The paper states an SVD formula for `A * S^(-1/2)`. The present declarations do not duplicate an SVD
or rectangular-polar theory: they use the already proved inverse-square-root orthonormalization and
Löwdin source adapter. No SVD factor, singular-value ordering or numerical decomposition is exposed.

## D. Proof schematic

```mermaid
flowchart TD
    outer["Outer-window orthonormal frame B"]
    trials["Localized trial frame G"]
    coefficients["SMV2001-INITIALIZATION-DEF-001<br/>A = BᴴG"]
    projected["SMV2001-INITIALIZATION-DEF-002<br/>Phi = BA"]
    overlap["SMV2001-INITIALIZATION-DEF-003<br/>S = AᴴA"]
    gram["SMV2001-INITIALIZATION-LEM-001<br/>PhiᴴPhi = S"]
    initial["SMV2001-INITIALIZATION-DEF-004<br/>Q = BA sqrt(S)⁻¹"]
    lowdin["LOWDIN1950-ORTHONORMALIZATION-LEM-003<br/>inverse-square-root orthonormality"]
    rank["Supplied positive definiteness of S"]
    ortho["SMV2001-INITIALIZATION-LEM-004<br/>QᴴQ = I"]
    factor["SMV2001-INITIALIZATION-LEM-005<br/>Q sqrt(S) = Phi"]
    outer --> coefficients
    trials --> coefficients
    coefficients --> projected
    coefficients --> overlap
    outer --> gram
    projected --> gram
    overlap --> gram
    projected --> initial
    overlap --> initial
    gram --> lowdin
    rank --> lowdin
    lowdin --> ortho
    lowdin --> factor
```
-/

@[expose] public section

noncomputable section

open scoped ComplexConjugate ComplexOrder Matrix MatrixOrder
open Matrix

namespace ProjectKoios.Papers.SouzaMarzariVanderbilt2001

open ProjectKoios.BandGauge.Alignment

variable {Ambient Outer Trial : Type*}
  [Fintype Ambient] [Fintype Outer] [Fintype Trial]
  [DecidableEq Outer] [DecidableEq Trial]

/-! ## A. Projected trial orbitals -/

/--
The coefficient matrix obtained by projecting trial orbitals onto an outer-window frame.

Project Koios declaration ID: `SMV2001-INITIALIZATION-DEF-001`.

## Mathematical statement

For outer-window columns `B` and trial-orbital columns `G`, the value is `A = Bᴴ * G`. Entry
`A_(m,n)` is the finite-coordinate inner product of outer state `m` with trial orbital `n`.

## Scope

The definition does not infer that `B` is orthonormal, that the trials are localized, or that the
columns of `A` are independent. Those are separate source-facing premises or physical bindings.

## Source

`[SouzaMarzariVanderbilt2001, Eqn. (22)]`, printed/PDF p. 5.
-/
noncomputable def trialProjectionCoefficients
    (outerFrame : ComplexFrame Ambient Outer)
    (trialOrbitals : ComplexFrame Ambient Trial) : Matrix Outer Trial ℂ :=
  outerFrameᴴ * trialOrbitals

/--
The trial orbitals projected into the supplied outer-window frame.

Project Koios declaration ID: `SMV2001-INITIALIZATION-DEF-002`.

## Mathematical statement

The value is `B * A`, where `A = Bᴴ * G`. Its `n`-th column is the equation (22) sum of
outer-window columns weighted by the projection coefficients.

## Scope

When `B` is orthonormal this is the orthogonal projection of the trial columns into the represented
outer-window subspace. The definition itself remains total and does not silently assume that fact.

## Source

`[SouzaMarzariVanderbilt2001, Eqn. (22)]`, printed/PDF p. 5.
-/
noncomputable def projectedTrialFrame
    (outerFrame : ComplexFrame Ambient Outer)
    (trialOrbitals : ComplexFrame Ambient Trial) : ComplexFrame Ambient Trial :=
  outerFrame * trialProjectionCoefficients outerFrame trialOrbitals

/-! ## B. Source overlap and initial frame -/

/--
The source overlap matrix of the projected-trial coefficient columns.

Project Koios declaration ID: `SMV2001-INITIALIZATION-DEF-003`.

## Mathematical statement

For `A = Bᴴ * G`, the value is `S = Aᴴ * A`. Under exact orthonormality of `B`, this also equals
the Gram matrix of `projectedTrialFrame B G`.

## Scope

Positive definiteness and invertibility are not built into this definition.

## Source

`[SouzaMarzariVanderbilt2001, Eqn. (23)]`, printed/PDF p. 5.
-/
noncomputable def projectedTrialOverlap
    (outerFrame : ComplexFrame Ambient Outer)
    (trialOrbitals : ComplexFrame Ambient Trial) : Matrix Trial Trial ℂ :=
  (trialProjectionCoefficients outerFrame trialOrbitals)ᴴ *
    trialProjectionCoefficients outerFrame trialOrbitals

/--
The source-shaped Löwdin initial frame for the disentanglement iteration.

Project Koios declaration ID: `SMV2001-INITIALIZATION-DEF-004`.

## Mathematical statement

The value is `B * A * (CFC.sqrt S)⁻¹`, where `A = Bᴴ * G` and `S = Aᴴ * A`.

## Scope

The definition is total because the matrix inverse is total. Exact orthonormality and
reconstruction require positive definiteness of `S`, stated explicitly below.

## Source

`[SouzaMarzariVanderbilt2001, Eqn. (23)]`, printed/PDF p. 5, uses the construction in
`[Lowdin1950NonOrthogonality, Eqn. (15)]`; its orthonormality is
`[Lowdin1950NonOrthogonality, Eqn. (17)]`, under explicit positive-definite Gram data.
-/
noncomputable def lowdinInitialFrame
    (outerFrame : ComplexFrame Ambient Outer)
    (trialOrbitals : ComplexFrame Ambient Trial) : ComplexFrame Ambient Trial :=
  projectedTrialFrame outerFrame trialOrbitals *
    (CFC.sqrt (projectedTrialOverlap outerFrame trialOrbitals))⁻¹

/-! ## C. Exact source consequences -/

omit [Fintype Trial] [DecidableEq Trial] in
/--
The projected trial frame has the source overlap matrix as its Gram matrix.

Project Koios declaration ID: `SMV2001-INITIALIZATION-LEM-001`.

## Assumptions

The supplied outer-window frame has exact orthonormal columns.

## Conclusion

This formalizes `[SouzaMarzariVanderbilt2001, Eqn. (23)]`'s overlap identity
`S_(m,n) = ⟨phi_m, phi_n⟩ = (Aᴴ * A)_(m,n)` in finite coordinates.
-/
lemma projectedTrialFrame_gram_eq_overlap
    (outerFrame : ComplexFrame Ambient Outer)
    (trialOrbitals : ComplexFrame Ambient Trial)
    (hOuter : IsOrthonormalFrame outerFrame) :
    (projectedTrialFrame outerFrame trialOrbitals)ᴴ *
        projectedTrialFrame outerFrame trialOrbitals =
      projectedTrialOverlap outerFrame trialOrbitals := by
  simp only [projectedTrialFrame, projectedTrialOverlap,
    Matrix.conjTranspose_mul, Matrix.mul_assoc]
  rw [← Matrix.mul_assoc outerFrameᴴ outerFrame
    (trialProjectionCoefficients outerFrame trialOrbitals), hOuter]
  simp

omit [DecidableEq Outer] in
/--
The source initial frame has the second coefficient form printed in equation (23).

Project Koios declaration ID: `SMV2001-INITIALIZATION-LEM-002`.

## Conclusion

`Q = B * (A * (CFC.sqrt S)⁻¹)` makes the coefficient matrix in
`[SouzaMarzariVanderbilt2001, Eqn. (23)]` explicit.

No orthonormality or rank premise is required for this associativity identity.
-/
lemma lowdinInitialFrame_eq_outer_mul_coefficients
    (outerFrame : ComplexFrame Ambient Outer)
    (trialOrbitals : ComplexFrame Ambient Trial) :
    lowdinInitialFrame outerFrame trialOrbitals =
      outerFrame *
        (trialProjectionCoefficients outerFrame trialOrbitals *
          (CFC.sqrt (projectedTrialOverlap outerFrame trialOrbitals))⁻¹) := by
  simp [lowdinInitialFrame, projectedTrialFrame, Matrix.mul_assoc]

/--
The SMV equation (23) construction is Löwdin symmetric orthonormalization of equation (22).

Project Koios declaration ID: `SMV2001-INITIALIZATION-LEM-003`.

## Assumptions

The outer-window frame has exact orthonormal columns, so the source overlap `Aᴴ * A` equals the
Gram matrix of the projected trial frame.

## Source and adaptation

This is a reader-derived bridge from `[SouzaMarzariVanderbilt2001, Eqn. (22)]` and
`[SouzaMarzariVanderbilt2001, Eqn. (23)]` to
`[Lowdin1950NonOrthogonality, Eqn. (15)]`. The equality is not separately printed in either paper.
-/
lemma lowdinInitialFrame_eq_symmetricOrthonormalization
    (outerFrame : ComplexFrame Ambient Outer)
    (trialOrbitals : ComplexFrame Ambient Trial)
    (hOuter : IsOrthonormalFrame outerFrame) :
    lowdinInitialFrame outerFrame trialOrbitals =
      ProjectKoios.Papers.Lowdin1950.symmetricOrthonormalization
        (projectedTrialFrame outerFrame trialOrbitals) := by
  rw [lowdinInitialFrame,
    ProjectKoios.Papers.Lowdin1950.symmetricOrthonormalization]
  rw [ProjectKoios.Papers.Lowdin1950.one_add_overlapCorrection]
  rw [projectedTrialFrame_gram_eq_overlap outerFrame trialOrbitals hOuter]

/--
The SMV equation (23) initial frame has exact orthonormal columns under full projected rank.

Project Koios declaration ID: `SMV2001-INITIALIZATION-LEM-004`.

## Assumptions

The outer-window frame is exactly orthonormal and the full overlap `S = Aᴴ * A` in
`[SouzaMarzariVanderbilt2001, Eqn. (23)]` is positive definite. The latter is the exact
finite full-column-rank condition for the projected trials.

## Scope

The lemma authenticates no numerical projection, rank decision, inverse square root, SVD or trial
orbital. It proves only the exact finite proposition for the supplied matrices. The proposition is
total for an empty trial-label type and does not itself assert a positive source band count.
-/
lemma lowdinInitialFrame_isOrthonormal
    (outerFrame : ComplexFrame Ambient Outer)
    (trialOrbitals : ComplexFrame Ambient Trial)
    (hOuter : IsOrthonormalFrame outerFrame)
    (hOverlap : (projectedTrialOverlap outerFrame trialOrbitals).PosDef) :
    IsOrthonormalFrame (lowdinInitialFrame outerFrame trialOrbitals) := by
  rw [lowdinInitialFrame_eq_symmetricOrthonormalization outerFrame trialOrbitals hOuter]
  apply ProjectKoios.Papers.Lowdin1950.symmetricOrthonormalization_isOrthonormal
  rwa [projectedTrialFrame_gram_eq_overlap outerFrame trialOrbitals hOuter]

/--
Multiplying the SMV initial frame by the positive overlap square root reconstructs the projected
trial frame.

Project Koios declaration ID: `SMV2001-INITIALIZATION-LEM-005`.

## Mathematical role

Under full projected rank,
`lowdinInitialFrame B G * CFC.sqrt (projectedTrialOverlap B G) = projectedTrialFrame B G`.
This reader-derived factorization from `[SouzaMarzariVanderbilt2001, Eqn. (23)]`
records preservation of the projected column space without a separate abstract submodule equality.

## Scope

No closest-frame variational property or rank-deficient pseudoinverse conclusion is included.
-/
lemma lowdinInitialFrame_mul_sqrt_overlap
    (outerFrame : ComplexFrame Ambient Outer)
    (trialOrbitals : ComplexFrame Ambient Trial)
    (hOuter : IsOrthonormalFrame outerFrame)
    (hOverlap : (projectedTrialOverlap outerFrame trialOrbitals).PosDef) :
    lowdinInitialFrame outerFrame trialOrbitals *
        CFC.sqrt (projectedTrialOverlap outerFrame trialOrbitals) =
      projectedTrialFrame outerFrame trialOrbitals := by
  rw [lowdinInitialFrame_eq_symmetricOrthonormalization outerFrame trialOrbitals hOuter]
  have hProjectedGram :
      ((projectedTrialFrame outerFrame trialOrbitals)ᴴ *
        projectedTrialFrame outerFrame trialOrbitals).PosDef := by
    rwa [projectedTrialFrame_gram_eq_overlap outerFrame trialOrbitals hOuter]
  simpa [projectedTrialFrame_gram_eq_overlap outerFrame trialOrbitals hOuter] using
    ProjectKoios.Papers.Lowdin1950.symmetricOrthonormalization_mul_sqrt_gram
      (projectedTrialFrame outerFrame trialOrbitals) hProjectedGram

end ProjectKoios.Papers.SouzaMarzariVanderbilt2001
