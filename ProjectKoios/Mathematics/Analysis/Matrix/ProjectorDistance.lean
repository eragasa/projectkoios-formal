/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
Formal proof completed: 2026-12-07
-/
module

public import Mathlib.Analysis.Complex.Norm
public import Mathlib.LinearAlgebra.Matrix.Trace

import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.UnitaryGroup

/-!
# Finite orthonormal-frame spillage

A finite complex matrix identity relating overlap-entry loss to the trace of one frame projector
against the complementary projector of another frame.

## i. Overview

For equal-rank rectangular complex frames `left` and `right`, `frameSpillage left right` is the
retained dimension minus the entrywise squared norm of `leftᴴ * right`. When both frames have
orthonormal columns, this quantity equals

`re (trace ((left * leftᴴ) * (1 - right * rightᴴ)))`.

The result targets a proposed Mathlib file `Analysis/Matrix/ProjectorDistance.lean`, in namespace
`ProjectKoios.Matrix`. It imports only Mathlib and is consumed outside `Mathematics/` by the
Souza--Marzari--Vanderbilt single-link adapter. It introduces no new matrix, projector, norm, or
inner-product carrier.

## ii. Key results

- `frameSpillage`: equal-rank overlap-entry loss.
- `frameSpillage_eq_re_trace_projector_mul_complement`: exact frame/projector identity.
- `frameSpillage_nonneg`: nonnegativity for equal-rank orthonormal frames.
- `frameSpillage_eq_zero_iff_projector_eq`: zero spillage exactly characterizes projector equality.

## iii. Table of contents

- A. Equal-rank frame spillage
- B. Proof schematic

## iv. References

- I. Souza, N. Marzari and D. Vanderbilt, *Maximally localized Wannier functions for entangled
  energy bands*, Physical Review B **65**, 035109 (2001), DOI `10.1103/PhysRevB.65.035109`,
  Section III.B, equations (8)--(9), printed/PDF p. 4. The reusable declaration below isolates the
  finite matrix identity; the paper-specific momentum-neighbor binding is a separate consumer.
- Mathlib revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`,
  `Analysis/Complex/Norm.lean`, `LinearAlgebra/Matrix/Trace.lean`,
  `LinearAlgebra/Matrix/PosDef.lean` and `LinearAlgebra/UnitaryGroup.lean`.

## A. Equal-rank frame spillage

The scalar field is `ℂ`. The ambient and retained labels are finite, and both frames use the same
retained label type, which encodes equal finite rank. Conjugate transpose is the matrix adjoint.
The entry sum is Mathlib's finite exact sum of squared complex norms. The right-frame
orthonormality hypothesis makes `1 - right * rightᴴ` its complementary orthogonal projector; the
trace identity itself is algebraic once the left-frame trace is fixed by orthonormality.

The proposition neither selects a subspace nor authenticates a numerical frame, overlap, rank,
energy window, momentum mesh, or floating-point trace. It establishes no smoothness,
localization, interpolation, topology, or convergence claim.

## B. Proof schematic

```mermaid
flowchart TD
    frames["Equal-rank complex frames L and R"]
    orthonormal["Supplied L-star L = I and R-star R = I"]
    definition["MATH-MATRIX-PROJECTOR-DEF-001<br/>rank minus overlap-entry power"]
    leftTrace["Cyclic trace: tr L L-star = tr L-star L = rank"]
    crossTrace["Cyclic trace: tr P_L P_R = tr M-star M<br/>where M = L-star R"]
    entryPower["Expand tr M-star M as sum of squared entry norms"]
    identity["MATH-MATRIX-PROJECTOR-LEM-001<br/>spillage = re tr P_L (I - P_R)"]
    complement["Q_R = I - P_R<br/>Hermitian idempotent, hence positive semidefinite"]
    sandwich["L-star Q_R L is positive semidefinite<br/>and has nonnegative real trace"]
    nonneg["MATH-MATRIX-PROJECTOR-LEM-002<br/>0 less than or equal to spillage"]
    zeroGram["Zero spillage forces<br/>(Q_R L)-star (Q_R L) to have zero trace"]
    containment["Q_R L = 0<br/>so L factors through R by a square unitary"]
    zeroIff["MATH-MATRIX-PROJECTOR-LEM-003<br/>spillage = 0 iff P_L = P_R"]

    frames --> definition
    frames --> crossTrace
    orthonormal --> leftTrace
    crossTrace --> entryPower
    definition --> identity
    leftTrace --> identity
    entryPower --> identity
    orthonormal --> complement
    complement --> sandwich
    identity --> nonneg
    sandwich --> nonneg
    sandwich --> zeroGram
    zeroGram --> containment
    orthonormal --> containment
    containment --> zeroIff
    identity --> zeroIff
```
-/

@[expose] public section

open scoped BigOperators ComplexConjugate ComplexOrder Matrix

namespace ProjectKoios.Matrix

variable {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

/--
Equal-rank frame spillage is the retained dimension minus the squared entrywise overlap power.

Project Koios declaration ID: `MATH-MATRIX-PROJECTOR-DEF-001`.

Source expression: `[SouzaMarzariVanderbilt2001, Eqn. (9)]`, with momentum labels removed.

## Mathematical statement

For `left, right : Matrix m n ℂ`, this is

`card n - ∑ i, ∑ j, ‖(leftᴴ * right) i j‖²`.

## Conventions

Frames are column matrices, the overlap is `leftᴴ * right`, and the action convention is therefore
compatible with right-acting retained-coordinate changes. The definition is an exact real scalar;
it does not assume that either supplied frame is orthonormal.

## Source

Souza, Marzari and Vanderbilt (2001), DOI `10.1103/PhysRevB.65.035109`, Section III.B,
equations (8)--(9), printed/PDF p. 4. Their local spillage uses orthonormal Bloch-like frames at
neighboring momenta. This reusable definition retains the equal-rank finite matrix expression and
leaves the momentum-neighbor binding to a paper-specific adapter.

## Scope

The definition does not by itself imply nonnegativity or make either matrix product a projector;
those interpretations require orthonormal-column hypotheses.
-/
noncomputable def frameSpillage (left right : Matrix m n ℂ) : ℝ :=
  (Fintype.card n : ℝ) - ∑ i, ∑ j, ‖(leftᴴ * right) i j‖ ^ 2

/--
The equal-rank overlap-entry spillage equals the trace against the complementary frame projector.

Project Koios declaration ID: `MATH-MATRIX-PROJECTOR-LEM-001`.

Source identity: `[SouzaMarzariVanderbilt2001, Eqn. (9)]`, in finite matrix coordinates.

## Mathematical statement

If `leftᴴ * left = 1` and `rightᴴ * right = 1`, then

`frameSpillage left right = re (trace ((left * leftᴴ) * (1 - right * rightᴴ)))`.

## Assumptions

Both frames have orthonormal columns and share the retained index type. The second hypothesis makes
`1 - right * rightᴴ` the complementary orthogonal projector in the source interpretation. The
finite trace calculation needs no invertibility or full-rank assumption on the cross-overlap
`leftᴴ * right`.

## Source

This is the finite complex matrix identity in Souza, Marzari and Vanderbilt (2001), DOI
`10.1103/PhysRevB.65.035109`, Section III.B, equations (8)--(9), printed/PDF p. 4, with the
paper's momentum labels separated into the consuming adapter. The source prints the identity but
not this expanded trace proof.

## Scope

The lemma proves the exact single-link identity. It does not formalize the weighted Brillouin-zone
average in equation (8), the minimization algorithm, the physical polarization interpretation, or
the claim that zero spillage characterizes equality of the two subspaces.
-/
lemma frameSpillage_eq_re_trace_projector_mul_complement
    (left right : Matrix m n ℂ) (hleft : leftᴴ * left = 1)
    (_hright : rightᴴ * right = 1) :
    frameSpillage left right =
      (Matrix.trace ((left * leftᴴ) * (1 - right * rightᴴ))).re := by
  have hleftTrace : (Matrix.trace (left * leftᴴ)).re = Fintype.card n := by
    rw [Matrix.trace_mul_comm, hleft, Matrix.trace_one]
    simp
  have hcross :
      (Matrix.trace ((left * leftᴴ) * (right * rightᴴ))).re =
        ∑ i, ∑ j, ‖(leftᴴ * right) i j‖ ^ 2 := by
    calc
      (Matrix.trace ((left * leftᴴ) * (right * rightᴴ))).re =
          (Matrix.trace (rightᴴ * left * (leftᴴ * right))).re := by
            simpa only [Matrix.mul_assoc] using congrArg Complex.re
              (Matrix.trace_mul_cycle left (leftᴴ * right) rightᴴ)
      _ = (Matrix.trace ((leftᴴ * right)ᴴ * (leftᴴ * right))).re := by
        simp only [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
          Matrix.mul_assoc]
      _ = ∑ i, ∑ j, ‖(leftᴴ * right) i j‖ ^ 2 := by
        calc
          (Matrix.trace ((leftᴴ * right)ᴴ * (leftᴴ * right))).re =
              ∑ j, ∑ i, ‖(leftᴴ * right) i j‖ ^ 2 := by
                rw [Matrix.trace, Complex.re_sum]
                apply Finset.sum_congr rfl
                intro j _
                rw [Matrix.diag_apply, Matrix.mul_apply, Complex.re_sum]
                apply Finset.sum_congr rfl
                intro i _
                simp [Complex.sq_norm, Complex.normSq_apply]
          _ = ∑ i, ∑ j, ‖(leftᴴ * right) i j‖ ^ 2 := Finset.sum_comm
  rw [frameSpillage, Matrix.mul_sub, Matrix.mul_one, Matrix.trace_sub,
    Complex.sub_re, hleftTrace, hcross]

/--
Equal-rank orthonormal-frame spillage is nonnegative.

Project Koios declaration ID: `MATH-MATRIX-PROJECTOR-LEM-002`.

Source anchor: `[SouzaMarzariVanderbilt2001, Eqn. (9)]` and its mismatch interpretation;
the positive-semidefinite proof is a local expansion.

## Mathematical statement

If `leftᴴ * left = 1` and `rightᴴ * right = 1`, then

`0 ≤ frameSpillage left right`.

## Proof structure

Let `Q = 1 - right * rightᴴ`. Right-frame orthonormality makes `Q` Hermitian and idempotent, so
`Q = Qᴴ * Q` and hence `Q` is positive semidefinite. Its sandwich `leftᴴ * Q * left` is positive
semidefinite and has nonnegative real trace. Trace cycling identifies that trace with the
projector-complement trace in `frameSpillage_eq_re_trace_projector_mul_complement`.

## Source and adaptation

This adapts the nonnegative projector-mismatch interpretation of Souza, Marzari and Vanderbilt
(2001), Section III.B, equations (8)--(9), printed/PDF p. 4, by removing momentum labels while
retaining the source's equal-rank orthonormal complex frames. The source prints the spillage
identity and mismatch interpretation but not this expanded positive-semidefinite proof.

## Scope

The lemma proves only nonnegativity. It does not prove that zero spillage characterizes equal
subspaces, establish upper bounds, authenticate numerical frames, or infer continuum regularity,
localization, topology, or minimization.
-/
lemma frameSpillage_nonneg
    (left right : Matrix m n ℂ) (hleft : leftᴴ * left = 1)
    (hright : rightᴴ * right = 1) :
    0 ≤ frameSpillage left right := by
  rw [frameSpillage_eq_re_trace_projector_mul_complement left right hleft hright]
  let complement : Matrix m m ℂ := 1 - right * rightᴴ
  have hhermitian : complementᴴ = complement := by
    rw [show complement = 1 - right * rightᴴ by rfl, Matrix.conjTranspose_sub,
      Matrix.conjTranspose_one, Matrix.conjTranspose_mul,
      Matrix.conjTranspose_conjTranspose]
  have hrightProjector :
      (right * rightᴴ) * (right * rightᴴ) = right * rightᴴ := by
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc rightᴴ right rightᴴ, hright]
    simp
  have hidempotent : complement * complement = complement := by
    dsimp [complement]
    rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_sub, Matrix.mul_one,
      hrightProjector]
    abel
  have hgram : complementᴴ * complement = complement := by
    rw [hhermitian, hidempotent]
  have hcomplement : complement.PosSemidef := by
    rw [← hgram]
    exact Matrix.posSemidef_conjTranspose_mul_self complement
  have hsandwich := hcomplement.conjTranspose_mul_mul_same left
  have htrace :
      Matrix.trace ((left * leftᴴ) * complement) =
        Matrix.trace (leftᴴ * complement * left) := by
    simpa only [Matrix.mul_assoc] using Matrix.trace_mul_comm left (leftᴴ * complement)
  rw [show 1 - right * rightᴴ = complement by rfl, htrace]
  exact (RCLike.nonneg_iff.mp hsandwich.trace_nonneg).1

/--
Zero equal-rank orthonormal-frame spillage is equivalent to equality of the ambient projectors.

Project Koios declaration ID: `MATH-MATRIX-PROJECTOR-LEM-003`.

Source anchor: `[SouzaMarzariVanderbilt2001, Eqn. (9)]`. The iff includes a
reader-derived converse beyond the source's identical-spaces-imply-zero statement.

## Mathematical statement

If `leftᴴ * left = 1` and `rightᴴ * right = 1`, then

`frameSpillage left right = 0 ↔ left * leftᴴ = right * rightᴴ`.

For orthonormal column frames, equality of these ambient projectors is the exact finite-coordinate
statement that the represented equal-rank subspaces coincide.

## Proof structure

For the forward implication, let `Q = 1 - right * rightᴴ`. Zero spillage makes the real trace of
`(Q * left)ᴴ * (Q * left)` vanish. This Gram matrix is positive semidefinite, so its trace is
real; the native zero-trace Gram criterion gives `Q * left = 0`. Thus `left` factors as
`right * (rightᴴ * left)`. The square overlap has Gram matrix one and therefore defines a unitary,
which makes the two ambient projector products equal. The reverse implication substitutes equal
projectors into the projector-complement trace and uses idempotence.

## Source and adaptation

This adapts the source statement that `T_(k,b)` vanishes when the two retained spaces are identical:
Souza, Marzari and Vanderbilt (2001), Section III.B, equation (9), printed/PDF p. 4. The reusable
lemma removes momentum labels and states the exact formal endpoint as equality of represented
ambient projectors. The source does not separately print the converse or this expanded iff proof;
those are reader-derived from equation (9) and equal rank.

## Scope

The result proves projector equality, not equality of separately constructed abstract submodule
objects. It assumes exact equal-rank orthonormal frames and authenticates no numerical rank,
tolerance, runtime array, continuum bundle, smoothness, topology, localization, or minimizer.
-/
lemma frameSpillage_eq_zero_iff_projector_eq
    (left right : Matrix m n ℂ) (hleft : leftᴴ * left = 1)
    (hright : rightᴴ * right = 1) :
    frameSpillage left right = 0 ↔ left * leftᴴ = right * rightᴴ := by
  let complement : Matrix m m ℂ := 1 - right * rightᴴ
  have hrightProjector :
      (right * rightᴴ) * (right * rightᴴ) = right * rightᴴ := by
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc rightᴴ right rightᴴ, hright]
    simp
  constructor
  · intro hspill
    have hhermitian : complementᴴ = complement := by
      rw [show complement = 1 - right * rightᴴ by rfl, Matrix.conjTranspose_sub,
        Matrix.conjTranspose_one, Matrix.conjTranspose_mul,
        Matrix.conjTranspose_conjTranspose]
    have hidempotent : complement * complement = complement := by
      dsimp [complement]
      rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_sub, Matrix.mul_one,
        hrightProjector]
      abel
    have hsandwichEq :
        leftᴴ * complement * left = (complement * left)ᴴ * (complement * left) := by
      rw [Matrix.conjTranspose_mul, hhermitian]
      simp only [Matrix.mul_assoc]
      rw [← Matrix.mul_assoc complement complement left, hidempotent]
    have htraceCycle :
        Matrix.trace ((left * leftᴴ) * complement) =
          Matrix.trace (leftᴴ * complement * left) := by
      simpa only [Matrix.mul_assoc] using Matrix.trace_mul_comm left (leftᴴ * complement)
    have hreal :
        (Matrix.trace ((complement * left)ᴴ * (complement * left))).re = 0 := by
      rw [← hsandwichEq, ← htraceCycle]
      rw [← frameSpillage_eq_re_trace_projector_mul_complement left right hleft hright]
      exact hspill
    have htraceNonneg :
        0 ≤ Matrix.trace ((complement * left)ᴴ * (complement * left)) :=
      (Matrix.posSemidef_conjTranspose_mul_self (complement * left)).trace_nonneg
    have himag :
        (Matrix.trace ((complement * left)ᴴ * (complement * left))).im = 0 :=
      (RCLike.nonneg_iff.mp htraceNonneg).2
    have htraceZero :
        Matrix.trace ((complement * left)ᴴ * (complement * left)) = 0 := by
      apply Complex.ext
      · exact hreal
      · exact himag
    have hcomplementLeft : complement * left = 0 :=
      Matrix.trace_conjTranspose_mul_self_eq_zero_iff.mp htraceZero
    have hrightFixesLeft : right * rightᴴ * left = left := by
      have h := hcomplementLeft
      dsimp [complement] at h
      rw [Matrix.sub_mul, Matrix.one_mul] at h
      exact (sub_eq_zero.mp h).symm
    let overlap : Matrix n n ℂ := rightᴴ * left
    have hfactor : right * overlap = left := by
      dsimp [overlap]
      simpa only [Matrix.mul_assoc] using hrightFixesLeft
    have hoverlapStar : overlapᴴ * overlap = 1 := by
      dsimp [overlap]
      rw [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose]
      simp only [Matrix.mul_assoc]
      rw [← Matrix.mul_assoc right rightᴴ left, hrightFixesLeft, hleft]
    let gauge : Matrix.unitaryGroup n ℂ :=
      ⟨overlap, Matrix.mem_unitaryGroup_iff'.mpr hoverlapStar⟩
    have hoverlap : overlap * overlapᴴ = 1 := by
      exact Matrix.mem_unitaryGroup_iff.mp gauge.property
    calc
      left * leftᴴ = (right * overlap) * (right * overlap)ᴴ := by rw [hfactor]
      _ = right * (overlap * overlapᴴ) * rightᴴ := by
        simp only [Matrix.conjTranspose_mul, Matrix.mul_assoc]
      _ = right * rightᴴ := by rw [hoverlap]; simp
  · intro hprojector
    rw [frameSpillage_eq_re_trace_projector_mul_complement left right hleft hright,
      hprojector, Matrix.mul_sub, Matrix.mul_one, hrightProjector, sub_self,
      Matrix.trace_zero, Complex.zero_re]

end ProjectKoios.Matrix
