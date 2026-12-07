/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
Formal proof completed: 2026-12-07
-/
module

public import ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Disentanglement

/-!
# Frozen-neighbor selection inside the current outer window

Exact operator compression and constrained retained-frame selection for one finite block.

## i. Overview

The supplied outer frame `B` embeds the current energy-window coordinates into a common finite
ambient coordinate space. If `Bᴴ * B = 1`, compress the ambient frozen-neighbor operator `K` to
`Z = Bᴴ * K * B`, choose its leading retained-rank eigenframe `C`, and return `B * C`. This module
proves exact orthonormality, containment in the current outer range, and minimal weighted local
spillage among all orthonormal ambient frames contained in that range.

This is a finite-coordinate adaptation of `[SouzaMarzariVanderbilt2001, Eqn. (21)]`, printed/PDF
p. 5, together with the equation (12) objective and equation (18) value. Equation (21) prints mixed
input operators from equations (19)--(20). Here the input is the unmixed frozen projector family,
corresponding to the allowed source choice `alpha = 1`; no mixing recurrence is implemented. Unlike
`Disentanglement.lean`, neighboring frames need not lie in the current outer window. The operator is
compressed as a whole: separately compressed neighboring frames need not be orthonormal.

The ambient coordinate count, current outer-window dimension, retained rank and momentum inventory
are distinct. The current window is supplied at the selected momentum and may have a different
dimension at another invocation. Native `Matrix.mulVecLin` ranges encode finite-coordinate
containment; no new state/subspace carrier is introduced. Energy-window membership and Bloch-state
realization remain caller obligations. This module is a local paper binding, not an upstream module;
its reusable range-constrained Ky Fan mathematics lives in
`Mathematics/ForMathlib/Analysis/Matrix/KyFan.lean`, targeting Mathlib's corresponding semantic space.

## ii. Key results

- `outerWindowNeighborOperator_apply`: equation (21) matrix entries as native inner products.
- `leadingOuterWindowFrame_isOrthonormal`: exact feasibility from the outer Gram identity.
- `leadingOuterWindowFrame_range_le`: the lifted frame lies in the current outer range.
- `leadingOuterWindowFrame_minimizes_weighted_spillage`: the constrained one-block minimum.
- `leadingOuterWindowFrame_weighted_spillage`: the value uses leading eigenvalues of `Z`, not `K`.

## iii. Table of contents

- A. Source and scope
- B. Proof schematic
- C. Compressed operator and source entries
- D. Spectral construction and feasibility
- E. Constrained minimum and value

## iv. References

- I. Souza, N. Marzari and D. Vanderbilt, *Maximally Localized Wannier Functions for Entangled
  Energy Bands*, Physical Review B **65** (2001), 035109, DOI `10.1103/PhysRevB.65.035109`;
  `[SouzaMarzariVanderbilt2001, Eqn. (12)]`, p. 4, and
  `[SouzaMarzariVanderbilt2001, Eqn. (18)]`,
  `[SouzaMarzariVanderbilt2001, Eqn. (20)]`,
  `[SouzaMarzariVanderbilt2001, Eqn. (21)]`, p. 5.

## A. Source and scope

The retained rank must not exceed the current outer-window dimension. Nonnegative weights and
orthonormal neighbors are explicit in the source-facing comparison. The value identity needs no
weight-sign assumption. Cutoff ties and zero-rank or empty inventories are included without a
uniqueness claim. A compressed eigenvector need not be an eigenvector of the ambient operator when
the outer range is not invariant. No ambient eigenproblem, coupled iteration, global mesh minimum,
mixing stability, convergence, inner-window constraint or numerical eigensolver is certified.
The complete science-first companion is
`SMV2001-OUTERWINDOW-THM-001-constrained-spillage.tex`.

## B. Proof schematic

```mermaid
flowchart TD
  Neighbors["Frozen ambient neighbor frames and explicit weights"] --> K["Existing frozen-neighbor operator K"]
  Outer["Current outer frame B with B-star B = I"] --> Z["SMV2001-OUTERWINDOW-DEF-001<br/>Z = B-star K B"]
  K --> Z
  Z --> C["Leading coefficient frame C of Z"]
  C --> Lift["SMV2001-OUTERWINDOW-DEF-003<br/>F = B C"]
  Outer --> Feasible["Exact orthonormality and range containment"]
  Lift --> Feasible
  Admissible["Orthonormal competitor with range inside B"] --> Factor["Competitor = B times orthonormal coefficients"]
  Outer --> Factor
  Factor --> KyFan["Range-constrained matrix Ky Fan maximum"]
  Z --> KyFan
  Identity["Existing weighted spillage = constant minus trace"] --> Minimum["SMV2001-OUTERWINDOW-THM-001<br/>Constrained frozen-neighbor minimum"]
  KyFan --> Minimum
  Feasible --> Minimum
  C --> Value["Exact value from leading eigenvalues of Z"]
```
-/

@[expose] public section

open scoped BigOperators ComplexOrder InnerProductSpace Matrix
open Matrix

namespace ProjectKoios.Papers.SouzaMarzariVanderbilt2001

open ProjectKoios.BandGauge.Alignment

variable {Momentum : Type*} [Add Momentum]
variable {ambientDimension windowDimension retainedRank : ℕ}

/-! ## C. Compressed operator and source entries -/

/--
The frozen-neighbor operator represented in the current outer-window coordinates.

Project Koios declaration ID: `SMV2001-OUTERWINDOW-DEF-001`.

This binds `[SouzaMarzariVanderbilt2001, Eqn. (21)]` in the unmixed specialization of
`[SouzaMarzariVanderbilt2001, Eqn. (20)]` with `alpha = 1`. The ambient neighboring projectors
are summed before compression by the supplied outer frame. The matrix value imposes neither
orthonormality nor weight signs; `outerWindowNeighborOperator_apply` gives its bra-ket entry form.
-/
def outerWindowNeighborOperator
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum → ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) : Matrix (Fin windowDimension) (Fin windowDimension) ℂ :=
  outerFrameᴴ * frozenNeighborOperator displacements weight previousFrame momentum * outerFrame

/--
The current-window compression is Hermitian for arbitrary real displacement weights.

Project Koios declaration ID: `SMV2001-OUTERWINDOW-LEM-001`.

Native Hermitian compression applies before the outer frame or neighboring frames are assumed
orthonormal. This supplies the exact spectral input required by the equation (21) construction.
-/
lemma outerWindowNeighborOperator_isHermitian
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum → ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) :
    (outerWindowNeighborOperator outerFrame displacements weight previousFrame momentum).IsHermitian :=
  Matrix.isHermitian_conjTranspose_mul_mul outerFrame
    (frozenNeighborOperator_isHermitian displacements weight previousFrame momentum)

/--
Each compressed entry is the inner product of an outer column with the operated outer column.

Project Koios declaration ID: `SMV2001-OUTERWINDOW-LEM-002`.

This proves the finite-coordinate bra-ket correspondence for
`[SouzaMarzariVanderbilt2001, Eqn. (21)]` under the declared unmixed-input adaptation. Mathlib's
complex inner product is conjugate-linear in the first slot. The operated column is taken from
`K * B`; it is not assumed to stay in the current window or to be an ambient eigenvector.
-/
lemma outerWindowNeighborOperator_apply
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum → ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (i j : Fin windowDimension) :
    outerWindowNeighborOperator outerFrame displacements weight previousFrame momentum i j =
      ⟪(WithLp.toLp 2 (outerFrameᵀ i) : EuclideanSpace ℂ (Fin ambientDimension)),
        WithLp.toLp 2
          ((frozenNeighborOperator displacements weight previousFrame momentum * outerFrame)ᵀ j)⟫_ℂ := by
  simpa only [outerWindowNeighborOperator, Matrix.mul_assoc] using
    (inner_matrix_col_col (𝕜 := ℂ) outerFrame
      (frozenNeighborOperator displacements weight previousFrame momentum * outerFrame) i j).symm

/-! ## D. Spectral construction and feasibility -/

/--
The leading retained-rank coefficient eigenframe of the current-window operator.

Project Koios declaration ID: `SMV2001-OUTERWINDOW-DEF-002`.

The rank bound is against the current window dimension. Decreasing native Hermitian eigenvalues
select an orthonormal coefficient family even at ties; the construction is noncomputable, not a
numerical diagonalizer. Source roles are `[SouzaMarzariVanderbilt2001, Eqn. (21)]` for the
compressed matrix and the largest-eigenvalue selection following equation (17), p. 5.
-/
noncomputable def leadingOuterWindowCoefficients
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum → ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ windowDimension) :
    ComplexFrame (Fin windowDimension) (Fin retainedRank) :=
  ProjectKoios.Matrix.leadingEigenframe
    (outerWindowNeighborOperator outerFrame displacements weight previousFrame momentum)
    (outerWindowNeighborOperator_isHermitian outerFrame displacements weight previousFrame momentum)
    (by simpa using hrank)

/--
The selected coefficient eigenframe lifted into the ambient coordinates through the current window.

Project Koios declaration ID: `SMV2001-OUTERWINDOW-DEF-003`.

This is the reconstruction `B * C` associated with the basis representation in
`[SouzaMarzariVanderbilt2001, Eqn. (21)]`. Neighboring frames retain their ambient coordinates;
no separate neighbor compression or shared-current-window assumption is introduced.
-/
noncomputable def leadingOuterWindowFrame
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum → ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ windowDimension) :
    ComplexFrame (Fin ambientDimension) (Fin retainedRank) :=
  outerFrame * leadingOuterWindowCoefficients outerFrame displacements weight previousFrame momentum hrank

/--
The leading retained-rank eigenvalue sum of the compressed current-window operator.

Project Koios declaration ID: `SMV2001-OUTERWINDOW-DEF-004`.

The equation (18) value is adapted to the equation (21) constrained problem: these eigenvalues
belong to `Bᴴ * K * B`, not the full ambient `K`. Repeated eigenvalues are counted with multiplicity
in native decreasing order; no numerical ordering or cutoff-gap certificate is assumed.
-/
noncomputable def outerWindowLeadingEigenvalueSum
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum → ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ windowDimension) : ℝ :=
  ∑ j : Fin retainedRank,
    (Matrix.isSymmetric_toEuclideanLin_iff.mpr
      (outerWindowNeighborOperator_isHermitian outerFrame displacements weight previousFrame
        momentum)).eigenvalues finrank_euclideanSpace (Fin.castLE (by simpa using hrank) j)

/--
An exact orthonormal outer frame lifts the leading coefficient frame to orthonormal ambient columns.

Project Koios declaration ID: `SMV2001-OUTERWINDOW-LEM-003`.

Only the outer Gram identity and the retained-rank bound are needed for feasibility. No neighboring
orthonormality or sign condition is needed for this statement about the constructed columns.
-/
lemma leadingOuterWindowFrame_isOrthonormal
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (houter : IsOrthonormalFrame outerFrame)
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum → ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ windowDimension) :
    IsOrthonormalFrame
      (leadingOuterWindowFrame outerFrame displacements weight previousFrame momentum hrank) := by
  unfold IsOrthonormalFrame leadingOuterWindowFrame
  rw [Matrix.conjTranspose_mul]
  simp only [Matrix.mul_assoc]
  rw [← Matrix.mul_assoc outerFrameᴴ outerFrame, houter, Matrix.one_mul]
  exact ProjectKoios.Matrix.leadingEigenframe_isOrthonormal _ _ _

/--
The constructed ambient frame is contained in the supplied current outer range.

Project Koios declaration ID: `SMV2001-OUTERWINDOW-LEM-004`.

The inclusion is between native matrix-linear-map ranges and follows from multiplication by the
outer frame. It holds even without outer orthonormality; it does not authenticate that the supplied
range really consists of the intended Bloch eigenstates inside a physical energy window.
-/
lemma leadingOuterWindowFrame_range_le
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum → ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ windowDimension) :
    LinearMap.range
        (leadingOuterWindowFrame outerFrame displacements weight previousFrame momentum hrank).mulVecLin ≤
      LinearMap.range outerFrame.mulVecLin := by
  rw [leadingOuterWindowFrame, Matrix.mulVecLin_mul]
  exact LinearMap.range_comp_le_range _ _

/-! ## E. Constrained minimum and value -/

/--
The lifted leading current-window frame minimizes frozen-neighbor spillage among admissible frames.

Project Koios declaration ID: `SMV2001-OUTERWINDOW-THM-001`.

For exact orthonormal outer and neighboring frames, nonnegative weights and a retained rank fitting
the current window, the constructed frame has no greater weighted local spillage than any exact
orthonormal ambient competitor whose range lies in that window. Neighboring frames may lie outside
it. The proof applies the range-constrained Ky Fan theorem to the compressed operator and the
existing equation (12) trace/spillage identity.

This adapts `[SouzaMarzariVanderbilt2001, Eqn. (21)]` to unmixed frozen inputs, using the
largest-eigenvalue minimum argument following `[SouzaMarzariVanderbilt2001, Eqn. (17)]` and
`[SouzaMarzariVanderbilt2001, Eqn. (18)]`. It proves a constrained one-block comparison, not a
minimum over unconstrained ambient frames, a global mesh update, mixing recurrence or convergence.
-/
theorem leadingOuterWindowFrame_minimizes_weighted_spillage
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (houter : IsOrthonormalFrame outerFrame)
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum → ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ windowDimension)
    (hweight : ∀ displacement ∈ displacements, 0 ≤ weight displacement)
    (hprevious : ∀ displacement ∈ displacements,
      IsOrthonormalFrame (previousFrame (momentum + displacement)))
    (candidate : ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (hcandidate : IsOrthonormalFrame candidate)
    (hcontained : LinearMap.range candidate.mulVecLin ≤ LinearMap.range outerFrame.mulVecLin) :
    frozenNeighborSpillage displacements weight previousFrame momentum
        (leadingOuterWindowFrame outerFrame displacements weight previousFrame momentum hrank) ≤
      frozenNeighborSpillage displacements weight previousFrame momentum candidate := by
  rw [← frozenNeighborObjective_eq_frozenNeighborSpillage displacements weight previousFrame
      momentum _ (leadingOuterWindowFrame_isOrthonormal outerFrame houter displacements weight
        previousFrame momentum hrank) hprevious,
    ← frozenNeighborObjective_eq_frozenNeighborSpillage displacements weight previousFrame momentum
      candidate hcandidate hprevious]
  have hscore := ProjectKoios.Matrix.re_trace_compression_le_lifted_leadingEigenframe
    (frozenNeighborOperator displacements weight previousFrame momentum)
    (frozenNeighborOperator_posSemidef displacements weight previousFrame momentum hweight).isHermitian
    outerFrame houter (by simpa using hrank) candidate hcandidate hcontained
  simpa only [frozenNeighborObjective, leadingOuterWindowFrame, leadingOuterWindowCoefficients,
    outerWindowNeighborOperator] using sub_le_sub_left hscore
      ((retainedRank : ℝ) * ∑ displacement ∈ displacements, weight displacement)

/--
The constrained minimum equals the frozen-neighbor constant minus the leading compressed eigenvalue sum.

Project Koios declaration ID: `SMV2001-OUTERWINDOW-LEM-005`.

This is the equation (18) value adapted to `[SouzaMarzariVanderbilt2001, Eqn. (21)]`. The
outer and neighboring frames are exactly orthonormal. The identity needs no sign assumption on the
weights and uses eigenvalues of the current-window compression; it makes no assertion about the
full ambient spectrum or every equality case at a degenerate cutoff.
-/
lemma leadingOuterWindowFrame_weighted_spillage
    (outerFrame : ComplexFrame (Fin ambientDimension) (Fin windowDimension))
    (houter : IsOrthonormalFrame outerFrame)
    (displacements : Finset Momentum) (weight : Momentum → ℝ)
    (previousFrame : Momentum → ComplexFrame (Fin ambientDimension) (Fin retainedRank))
    (momentum : Momentum) (hrank : retainedRank ≤ windowDimension)
    (hprevious : ∀ displacement ∈ displacements,
      IsOrthonormalFrame (previousFrame (momentum + displacement))) :
    frozenNeighborSpillage displacements weight previousFrame momentum
        (leadingOuterWindowFrame outerFrame displacements weight previousFrame momentum hrank) =
      (retainedRank : ℝ) * ∑ displacement ∈ displacements, weight displacement -
        outerWindowLeadingEigenvalueSum outerFrame displacements weight previousFrame momentum hrank := by
  rw [← frozenNeighborObjective_eq_frozenNeighborSpillage displacements weight previousFrame
    momentum _ (leadingOuterWindowFrame_isOrthonormal outerFrame houter displacements weight
      previousFrame momentum hrank) hprevious]
  unfold frozenNeighborObjective
  congr 1
  have hscore := ProjectKoios.Matrix.leadingEigenframe_score
    (outerWindowNeighborOperator outerFrame displacements weight previousFrame momentum)
    (outerWindowNeighborOperator_isHermitian outerFrame displacements weight previousFrame momentum)
    (by simpa using hrank)
  simpa only [leadingOuterWindowFrame, leadingOuterWindowCoefficients, outerWindowNeighborOperator,
    Matrix.conjTranspose_mul, Matrix.mul_assoc, outerWindowLeadingEigenvalueSum] using hscore

end ProjectKoios.Papers.SouzaMarzariVanderbilt2001
