/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
Formal proof completed: 2026-12-07
-/
module

public import ProjectKoios.BandGauge.Alignment.FiniteFrame
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.KyFan
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.ProjectorDistance

/-!
# Frozen-neighbor leading-eigenspace update

## i. Overview

This module adapts the local subspace-selection argument in Souza, Marzari and Vanderbilt (2001)
to a common-window specialization: `[SouzaMarzariVanderbilt2001, Eqn. (12)]`,
`[SouzaMarzariVanderbilt2001, Eqn. (16)]`,
`[SouzaMarzariVanderbilt2001, Eqn. (17)]` and
`[SouzaMarzariVanderbilt2001, Eqn. (18)]`, printed/PDF pp. 4--5. With neighboring projectors
frozen, their weighted sum is Hermitian and positive semidefinite under nonnegative weights. The
leading eigenframe minimizes the weighted local spillage among all exact orthonormal candidate
frames of the retained rank.

The source constrains the current subspace to its momentum-dependent outer window. This code
instead uses `Fin ambientDimension` as the entire candidate space and assumes the neighboring
frames are orthonormal in that same space. It does not prove the varying-window source problem.
That bridge needs a current outer frame `B_k`, ambient neighbor projectors, the compressed operator
`B_kᴴ * (sum_b w_b P_(k+b)) * B_k`, a leading coefficient frame `C`, and output `B_k * C`.
Compressing each neighbor separately does not preserve its orthonormality in general. It solves one
frozen-neighbor block problem only. It does not formalize the nonlinear global iteration,
linear mixing, convergence, uniqueness, energy-window authentication, or numerical diagonalization.

## ii. Key results

- `frozenNeighborOperator`: the equation (17) weighted neighboring-projector sum.
- `frozenNeighborObjective`: the equation (12)/(18) constant-minus-compressed-trace objective.
- `frozenNeighborSpillage`: the same local objective as a weighted overlap-loss sum.
- `frozenNeighborOperator_posSemidef`: nonnegative weights give a positive semidefinite operator.
- `frozenNeighborObjective_eq_frozenNeighborSpillage`: exact equation (12) local-spillage form.
- `leadingFrozenNeighborFrame`: the leading-eigenvector candidate frame.
- `leadingFrozenNeighborFrame_minimizes_weighted_spillage`: source-shaped absolute minimum theorem.
- `leadingFrozenNeighborFrame_weighted_spillage`: exact equation (18) minimum value.

## iii. Table of contents

- A. Proof schematic
- B. Frozen-neighbor operator and objective
- C. Hermitian and positive-semidefinite structure
- D. Weighted-spillage identity
- E. Leading eigenframe
- F. Local minimization and exact value

## iv. References

- I. Souza, N. Marzari and D. Vanderbilt, *Maximally Localized Wannier Functions for Entangled
  Energy Bands*, Physical Review B **65** (2001), 035109, Section III.C, equations (10)--(18).
- K. Fan, *On a theorem of Weyl concerning eigenvalues of linear transformations I*, Proceedings
  of the National Academy of Sciences **35** (1949), 652--655.

## A. Proof schematic

```mermaid
flowchart TD
  Previous["Frozen neighboring orthonormal frames"] --> Projectors["Neighbor projectors P(k+b)"]
  Weights["Nonnegative finite-difference weights"] --> Operator["K(k) = sum_b w_b P(k+b)"]
  Projectors --> Operator
  Operator --> Hermitian["K(k) Hermitian"]
  Operator --> PSD["K(k) positive semidefinite"]
  Candidate["Orthonormal candidate F"] --> Objective["omega(F): constant minus trace"]
  Previous --> Spillage["Weighted frozen-neighbor spillage"]
  Objective --> Identity["Equation 12 identity"]
  Spillage --> Identity
  Hermitian --> Leading["Leading eigenframe of K(k)"]
  KyFan["Matrix Ky Fan maximum theorem"] --> Maximum["Leading frame maximizes Re tr(F-star K F)"]
  Candidate --> KyFan
  Leading --> Maximum
  Maximum --> Minimum["Leading frame minimizes weighted local spillage"]
  Identity --> Minimum
  Leading --> Value["Equation 18: minimum = N sum_b w_b - leading eigenvalue sum"]
```
-/

@[expose] public section

open scoped BigOperators ComplexConjugate ComplexOrder Matrix
open Matrix

namespace ProjectKoios.Papers.SouzaMarzariVanderbilt2001

open ProjectKoios.BandGauge.Alignment

variable {Momentum : Type*} [Add Momentum]

/--
The weighted sum of frozen neighboring projectors in the common candidate-space coordinates.

Project Koios declaration ID: `SMV2001-DISENTANGLE-DEF-001`.

Source anchor: `[SouzaMarzariVanderbilt2001, Eqn. (17)]`; this is a common-window
adaptation, without the current-window compression in Eqn. (21).

For a finite displacement inventory, real weights and the previous-iteration frame family, this is

`K(k) = ∑ b, w_b P_previous(k + b)`.

It adapts the operator on the left of equations (16)--(17), Souza--Marzari--Vanderbilt,
Section III.C, printed/PDF pp. 4--5. No orthonormality or weight-sign condition is built into the
matrix value.
-/
def frozenNeighborOperator {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) : Matrix (Fin ambientDimension) (Fin ambientDimension) ℂ :=
  ∑ displacement ∈ displacements,
    (weight displacement : ℂ) • frameProjector (previousFrame (momentum + displacement))

/--
The constant-minus-compressed-trace objective for one frozen-neighbor local subspace update.

Project Koios declaration ID: `SMV2001-DISENTANGLE-DEF-002`.

Source anchors: `[SouzaMarzariVanderbilt2001, Eqn. (12)]` and
`[SouzaMarzariVanderbilt2001, Eqn. (18)]`, adapted to a common candidate space.

For a retained-rank candidate frame `F`, the value is

`retainedRank * ∑ b, w_b - Re tr(Fᴴ * K(k) * F)`.

Under exact candidate and neighbor orthonormality,
`frozenNeighborObjective_eq_frozenNeighborSpillage` identifies this with equation (12). The value
itself permits arbitrary frames and signed weights and is not a convergence or physical certificate.
-/
noncomputable def frozenNeighborObjective {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum)
    (candidate : ComplexFrame (Fin ambientDimension) (Fin retainedRank)) : ℝ :=
  (retainedRank : ℝ) * ∑ displacement ∈ displacements, weight displacement -
    Complex.re (Matrix.trace (candidateᴴ *
      frozenNeighborOperator displacements weight previousFrame momentum * candidate))

/--
The source local frozen-neighbor objective as a weighted sum of overlap losses.

Project Koios declaration ID: `SMV2001-DISENTANGLE-DEF-003`.

Source anchor: `[SouzaMarzariVanderbilt2001, Eqn. (12)]`; common-window adaptation.

This binds equation (12) directly: each summand is the equal-rank frame spillage from the candidate
at the current momentum to the frozen frame at `momentum + displacement`. Orthonormality and weight
signs are not built into the scalar value.
-/
noncomputable def frozenNeighborSpillage {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum)
    (candidate : ComplexFrame (Fin ambientDimension) (Fin retainedRank)) : ℝ :=
  ∑ displacement ∈ displacements, weight displacement *
    ProjectKoios.Matrix.frameSpillage candidate
      (previousFrame (momentum + displacement))

/--
The frozen-neighbor weighted projector sum is Hermitian for arbitrary real weights.

Project Koios declaration ID: `SMV2001-DISENTANGLE-LEM-001`.

Each frame projector is Hermitian even before orthonormality is imposed, and real scalar multiples
and finite sums preserve Hermiticity. This is the exact matrix structure needed by the spectral
selection theorem; it does not assert positivity for signed weights.
-/
lemma frozenNeighborOperator_isHermitian {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) :
    (frozenNeighborOperator displacements weight previousFrame momentum).IsHermitian := by
  rw [Matrix.IsHermitian]
  simp [frozenNeighborOperator, frameProjector, Matrix.conjTranspose_sum,
    Matrix.conjTranspose_smul]

/--
Nonnegative displacement weights make the frozen-neighbor operator positive semidefinite.

Project Koios declaration ID: `SMV2001-DISENTANGLE-LEM-002`.

Source anchor: `[SouzaMarzariVanderbilt2001, Eqn. (17)]`; the explicit weight-sign
premise makes this a conditional finite adaptation.

This formalizes the positive-semidefinite structure implicit in equations (16)--(17). Each raw frame
matrix contributes `F * Fᴴ`, which is positive semidefinite without an orthonormality hypothesis.
The theorem does not authenticate that any runtime or source-derived stencil satisfies the explicit
weight-sign premise.
-/
lemma frozenNeighborOperator_posSemidef {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum)
    (hweight : ∀ displacement ∈ displacements, 0 ≤ weight displacement) :
    (frozenNeighborOperator displacements weight previousFrame momentum).PosSemidef := by
  rw [frozenNeighborOperator]
  apply Matrix.posSemidef_sum
  intro displacement hdisplacement
  exact (Matrix.posSemidef_self_mul_conjTranspose
    (previousFrame (momentum + displacement))).smul (by
      exact_mod_cast hweight displacement hdisplacement)

private lemma frozenNeighborOperator_score_eq_sum
    {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum)
    (candidate : ComplexFrame (Fin ambientDimension) (Fin retainedRank)) :
    Complex.re (Matrix.trace (candidateᴴ *
      frozenNeighborOperator displacements weight previousFrame momentum * candidate)) =
      ∑ displacement ∈ displacements, weight displacement *
        Complex.re (Matrix.trace (frameProjector candidate *
          frameProjector (previousFrame (momentum + displacement)))) := by
  rw [frozenNeighborOperator, Matrix.mul_sum, Matrix.sum_mul, Matrix.trace_sum]
  change Complex.reCLM (∑ displacement ∈ displacements,
    Matrix.trace (candidateᴴ * ((weight displacement : ℂ) •
      frameProjector (previousFrame (momentum + displacement))) * candidate)) = _
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro displacement _
  rw [Matrix.mul_smul, Matrix.smul_mul, Matrix.trace_smul]
  change Complex.re ((weight displacement : ℂ) *
    Matrix.trace (candidateᴴ * frameProjector
      (previousFrame (momentum + displacement)) * candidate)) = _
  rw [Matrix.trace_mul_cycle candidateᴴ
    (frameProjector (previousFrame (momentum + displacement))) candidate]
  simp only [frameProjector]
  rw [Complex.mul_re]
  simp

/--
The frozen-neighbor objective is exactly the weighted sum of local frame spillages.

Project Koios declaration ID: `SMV2001-DISENTANGLE-LEM-003`.

Source anchor: `[SouzaMarzariVanderbilt2001, Eqn. (12)]`; common-window adaptation.

With an orthonormal candidate and orthonormal frozen neighboring frames,

`frozenNeighborObjective = ∑ b, w_b * frameSpillage candidate previous(k+b)`.

This formalizes equation (12) using the equation (9) projector identity. It assumes no sign
condition on the weights. This is an exact finite identity, not a claim about convergence of the
coupled iteration or adequacy of a numerical energy window.
-/
lemma frozenNeighborObjective_eq_frozenNeighborSpillage
    {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum)
    (candidate : ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (hcandidate : IsOrthonormalFrame candidate)
    (hprevious : ∀ displacement ∈ displacements,
      IsOrthonormalFrame (previousFrame (momentum + displacement))) :
    frozenNeighborObjective displacements weight previousFrame momentum candidate =
      frozenNeighborSpillage displacements weight previousFrame momentum candidate := by
  rw [frozenNeighborSpillage]
  rw [frozenNeighborObjective,
    frozenNeighborOperator_score_eq_sum displacements weight previousFrame momentum candidate,
    Finset.mul_sum, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro displacement hdisplacement
  rw [ProjectKoios.Matrix.frameSpillage_eq_re_trace_projector_mul_complement
    candidate _ hcandidate (hprevious displacement hdisplacement)]
  have htraceCandidate : Complex.re (Matrix.trace (frameProjector candidate)) =
      retainedRank := by
    rw [frameProjector, Matrix.trace_mul_comm candidate candidateᴴ, hcandidate]
    simp
  rw [Matrix.mul_sub, Matrix.mul_one, Matrix.trace_sub, Complex.sub_re]
  change (retainedRank : ℝ) * weight displacement - weight displacement *
      Complex.re (Matrix.trace (frameProjector candidate *
        frameProjector (previousFrame (momentum + displacement)))) =
    weight displacement * (Complex.re (Matrix.trace (frameProjector candidate)) -
      Complex.re (Matrix.trace (frameProjector candidate *
        frameProjector (previousFrame (momentum + displacement)))))
  rw [htraceCandidate]
  ring

/--
The sum of the leading retained-rank eigenvalues of the frozen-neighbor operator.

Project Koios declaration ID: `SMV2001-DISENTANGLE-DEF-004`.

Source anchor: `[SouzaMarzariVanderbilt2001, Eqn. (18)]`; common-window adaptation.

The ordering is Mathlib's decreasing Hermitian eigenvalue ordering. This is the eigenvalue sum in
equation (18), not an authenticated numerical eigensolver output.
-/
noncomputable def frozenNeighborLeadingEigenvalueSum
    {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ ambientDimension) : ℝ :=
  ∑ j : Fin retainedRank,
    (Matrix.isSymmetric_toEuclideanLin_iff.mpr
      (frozenNeighborOperator_isHermitian displacements weight previousFrame momentum)).eigenvalues
        finrank_euclideanSpace (Fin.castLE (by simpa using hrank) j)

/--
The leading retained-rank eigenvectors of the frozen-neighbor operator as an orthonormal frame.

Project Koios declaration ID: `SMV2001-DISENTANGLE-DEF-005`.

Source anchor: `[SouzaMarzariVanderbilt2001, Eqn. (17)]`; common-window adaptation.

This is the exact noncomputable spectral selection represented by equation (17). It is a matrix
construction inside the supplied outer-window coordinates, not a runtime diagonalization algorithm.
-/
noncomputable def leadingFrozenNeighborFrame
    {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ ambientDimension) :
    ComplexFrame (Fin ambientDimension) (Fin retainedRank) :=
  ProjectKoios.Matrix.leadingEigenframe
    (frozenNeighborOperator displacements weight previousFrame momentum)
    (frozenNeighborOperator_isHermitian displacements weight previousFrame momentum)
    (by simpa using hrank)

/--
The leading frozen-neighbor eigenframe has exactly orthonormal columns.

Project Koios declaration ID: `SMV2001-DISENTANGLE-LEM-004`.
-/
lemma leadingFrozenNeighborFrame_isOrthonormal
    {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ ambientDimension) :
    IsOrthonormalFrame
      (leadingFrozenNeighborFrame displacements weight previousFrame momentum hrank) := by
  change (leadingFrozenNeighborFrame displacements weight previousFrame momentum hrank)ᴴ *
    leadingFrozenNeighborFrame displacements weight previousFrame momentum hrank = 1
  exact ProjectKoios.Matrix.leadingEigenframe_isOrthonormal
    (frozenNeighborOperator displacements weight previousFrame momentum)
    (frozenNeighborOperator_isHermitian displacements weight previousFrame momentum)
    (by simpa using hrank)

/--
The leading eigenframe attains the equation (18) constant-minus-leading-eigenvalue value.

Project Koios declaration ID: `SMV2001-DISENTANGLE-LEM-005`.

Source anchor: `[SouzaMarzariVanderbilt2001, Eqn. (18)]`; common-window adaptation.

This statement is about `frozenNeighborObjective`; the source-shaped weighted-spillage form is
`leadingFrozenNeighborFrame_weighted_spillage` below.
-/
lemma leadingFrozenNeighborFrame_objective
    {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ ambientDimension) :
    frozenNeighborObjective displacements weight previousFrame momentum
        (leadingFrozenNeighborFrame displacements weight previousFrame momentum hrank) =
      (retainedRank : ℝ) * ∑ displacement ∈ displacements, weight displacement -
        frozenNeighborLeadingEigenvalueSum displacements weight previousFrame momentum hrank := by
  rw [frozenNeighborObjective, leadingFrozenNeighborFrame,
    ProjectKoios.Matrix.leadingEigenframe_score]
  rfl

/--
The leading eigenframe minimizes the constant-minus-compressed-trace objective.

Project Koios declaration ID: `SMV2001-DISENTANGLE-LEM-006`.

This algebraic lemma follows from the reusable matrix Ky Fan maximum theorem. It is valid for any
real weights because the frozen operator remains Hermitian; the source-shaped theorem below retains
nonnegative weights and orthonormal neighboring frames.
-/
lemma leadingFrozenNeighborFrame_minimizes_objective
    {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ ambientDimension)
    (candidate : ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (hcandidate : IsOrthonormalFrame candidate) :
    frozenNeighborObjective displacements weight previousFrame momentum
        (leadingFrozenNeighborFrame displacements weight previousFrame momentum hrank) ≤
      frozenNeighborObjective displacements weight previousFrame momentum candidate := by
  rw [frozenNeighborObjective, frozenNeighborObjective]
  have hscore := ProjectKoios.Matrix.re_trace_compression_le_leadingEigenframe
    (frozenNeighborOperator displacements weight previousFrame momentum)
    (frozenNeighborOperator_isHermitian displacements weight previousFrame momentum)
    (by simpa using hrank) candidate hcandidate
  dsimp only [leadingFrozenNeighborFrame]
  linarith

/--
The leading eigenspace minimizes the source weighted frozen-neighbor spillage.

Project Koios declaration ID: `SMV2001-DISENTANGLE-THM-001`.

Assume the source finite-dimensional outer-window model: `retainedRank ≤ ambientDimension`, exact
orthonormal frozen neighboring frames, nonnegative displacement weights, and an exact orthonormal
candidate frame. Then the frame formed by the `retainedRank` largest eigenvectors of the weighted
neighbor-projector sum has no larger weighted local spillage than the candidate.

This adapts the absolute-minimum claim following
`[SouzaMarzariVanderbilt2001, Eqn. (17)]` and
`[SouzaMarzariVanderbilt2001, Eqn. (18)]`, p. 5, to the common-window model.
The source derives the stationary eigenproblem by Lagrange multipliers and selects
the largest eigenvalues. The reusable Ky Fan theorem supplies the independently checked global
comparison over all orthonormal candidate frames. Tied cutoff eigenvalues are allowed; this theorem
proves the comparison; the companion lemma gives its exact value. It does not classify every
minimizer or prove uniqueness.

The theorem solves one block problem with orthonormal neighbors already in the entire candidate
space. It does not impose a distinct current outer-window subspace or prove the compressed problem
in `[SouzaMarzariVanderbilt2001, Eqn. (21)]`. Its Lean value remains total for zero
retained rank or an empty displacement
inventory; source-facing applications must supply any intended nonempty physical data. It proves no
outer-window representation bridge, convergence, stability,
self-consistency, global mesh minimization, mixing result, physical orbital character, or numerical
eigensolver correctness.
-/
theorem leadingFrozenNeighborFrame_minimizes_weighted_spillage
    {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ ambientDimension)
    (hweight : ∀ displacement ∈ displacements, 0 ≤ weight displacement)
    (hprevious : ∀ displacement ∈ displacements,
      IsOrthonormalFrame (previousFrame (momentum + displacement)))
    (candidate : ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (hcandidate : IsOrthonormalFrame candidate) :
    frozenNeighborSpillage displacements weight previousFrame momentum
        (leadingFrozenNeighborFrame displacements weight previousFrame momentum hrank) ≤
      frozenNeighborSpillage displacements weight previousFrame momentum candidate := by
  rw [← frozenNeighborObjective_eq_frozenNeighborSpillage displacements weight previousFrame
      momentum _ (leadingFrozenNeighborFrame_isOrthonormal displacements weight previousFrame
        momentum hrank) hprevious,
    ← frozenNeighborObjective_eq_frozenNeighborSpillage displacements weight previousFrame
      momentum candidate hcandidate hprevious]
  rw [frozenNeighborObjective, frozenNeighborObjective]
  have hpositive := frozenNeighborOperator_posSemidef displacements weight previousFrame momentum
    hweight
  have hscore := ProjectKoios.Matrix.re_trace_compression_le_leadingEigenframe
    (frozenNeighborOperator displacements weight previousFrame momentum)
    hpositive.isHermitian (by simpa using hrank) candidate hcandidate
  dsimp only [leadingFrozenNeighborFrame]
  linarith

/--
The minimum weighted frozen-neighbor spillage is the equation (18) leading-eigenvalue expression.

Project Koios declaration ID: `SMV2001-DISENTANGLE-LEM-007`.

Source anchor: `[SouzaMarzariVanderbilt2001, Eqn. (18)]`; common-window adaptation.

Under the same source orthonormality and nonnegative-weight assumptions as the principal theorem,
the leading frame's weighted spillage is

`retainedRank * ∑ b, w_b - frozenNeighborLeadingEigenvalueSum`.

The sign assumption records the source finite-difference regime; the exact identity itself follows
from equation (12) and does not use positivity. No cutoff-gap uniqueness or convergence is claimed.
-/
lemma leadingFrozenNeighborFrame_weighted_spillage
    {ambientDimension retainedRank : ℕ}
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum →
      ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ ambientDimension)
    (_hweight : ∀ displacement ∈ displacements, 0 ≤ weight displacement)
    (hprevious : ∀ displacement ∈ displacements,
      IsOrthonormalFrame (previousFrame (momentum + displacement))) :
    frozenNeighborSpillage displacements weight previousFrame momentum
        (leadingFrozenNeighborFrame displacements weight previousFrame momentum hrank) =
      (retainedRank : ℝ) * ∑ displacement ∈ displacements, weight displacement -
        frozenNeighborLeadingEigenvalueSum displacements weight previousFrame momentum hrank := by
  rw [← frozenNeighborObjective_eq_frozenNeighborSpillage displacements weight previousFrame
      momentum _ (leadingFrozenNeighborFrame_isOrthonormal displacements weight previousFrame
        momentum hrank) hprevious,
    leadingFrozenNeighborFrame_objective]

end ProjectKoios.Papers.SouzaMarzariVanderbilt2001
