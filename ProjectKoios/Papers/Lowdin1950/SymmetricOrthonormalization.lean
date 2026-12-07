/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
Initial formalization completed: 2026-12-07
-/
module

public import ProjectKoios.BandGauge.Alignment.FiniteFrame
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.Orthonormalization

/-!
# Löwdin 1950 symmetric orthonormalization

A finite complex matrix binding of `[Lowdin1950NonOrthogonality, Eqn. (1)]`,
`[Lowdin1950NonOrthogonality, Eqn. (15)]` and `[Lowdin1950NonOrthogonality, Eqn. (17)]`.

## i. Overview

Löwdin starts from individually normalized, generally nonorthogonal atomic orbitals and defines
`S_(μν) = ⟨φ_μ, φ_ν⟩ - δ_(μν)`. In the finite coordinate model used here, a rectangular column
frame `F` stores the orbitals, its Gram matrix is `Fᴴ * F`, and the source overlap correction is
therefore `Fᴴ * F - 1`. The exact identity `1 + S = Fᴴ * F` translates the source formula

`φ * (1 + S)^(-1/2)`

into the reusable inverse-square-root matrix orthonormalization.

Under positive definiteness of the Gram matrix, the transformed frame has exact orthonormal
columns and multiplying it by the positive Gram square root reconstructs the original frame. This
positive-definiteness premise is the explicit finite full-column-rank condition. The source uses
the inverse square root without stating that hypothesis in modern rank language.

The module records the overlap correction, inverse-square-root construction and orthonormality.
The binomial series in `[Lowdin1950NonOrthogonality, Eqn. (16)]` is not formalized. It does not
formalize the paper's molecular Hamiltonian, periodic-crystal limit, Heitler--London determinant,
ionic-crystal calculations, inverse-square-root power-series convergence or scientific conclusions.

## ii. Key results

- `overlapCorrection`: the source matrix `S = FᴴF - I`.
- `one_add_overlapCorrection`: the exact translation `I + S = FᴴF`.
- `symmetricOrthonormalization`: the source-shaped value `F * sqrt(I + S)⁻¹`.
- `symmetricOrthonormalization_isOrthonormal`: equations (15)--(17) under explicit positive
  definiteness of the Gram matrix.
- `symmetricOrthonormalization_mul_sqrt_gram`: the inverse relation in equation (15).

## iii. Table of contents

- A. Source overlap convention
- B. Symmetric orthonormalization
- C. Exact source consequences
- D. Proof schematic

## iv. References

- P.-O. Löwdin, *On the Non-Orthogonality Problem Connected with the Use of Atomic Wave Functions
  in the Theory of Molecules and Crystals*, Journal of Chemical Physics **18**(3), 365--375
  (1950), DOI `10.1063/1.1747632`, equation (1) and equations (15)--(21), printed pp. 365
  and 367. The declarations formalize equations (15)--(17); equations (18)--(21) document the
  source's immediate molecular-orbital and transformed-Hamiltonian use of the new functions.

## A. Source and adaptation boundary

The inspected AIP scan has SHA-256
`e772455104c7a2de3dd7c508a3d1a9cef4e39b01e3f920f3d56338f54ab87d35`. Physical PDF page 1
is a publisher cover; the article occupies printed pp. 365--375 on physical PDF pp. 2--12. No
source PDF or transcript bytes are stored in this repository.

The paper writes a row of orbitals and multiplies it on the right. This module uses the established
`ComplexFrame Ambient Orbital` column-frame coordinate convention. The two presentations have the
same coefficient order: the `j`-th output column is `∑ μ, F_μ * M_(μ,j)`.

The paper's `S` is the Gram correction, not the full Gram matrix. The finite coordinate identity
`Fᴴ * F = 1 + S` is a reader translation of equation (1), not notation printed as `AᴴA` by
Löwdin. Positive definiteness of `Fᴴ * F` is added explicitly to the proved identities. No
nearest-frame or numerical-algorithm result is attributed to the source.

## D. Proof schematic

```mermaid
flowchart TD
    frame["Finite column frame F<br/>coordinate adaptation of orbitals φμ"]
    overlap["LOWDIN1950-ORTHONORMALIZATION-DEF-001<br/>S = FᴴF - I"]
    gram["LOWDIN1950-ORTHONORMALIZATION-LEM-001<br/>I + S = FᴴF"]
    generic["MATH-MATRIX-ORTHONORMALIZATION-DEF-001<br/>F sqrt(FᴴF)⁻¹"]
    source["LOWDIN1950-ORTHONORMALIZATION-DEF-002<br/>F sqrt(I + S)⁻¹"]
    pos["Supplied positive-definite Gram matrix"]
    ortho["LOWDIN1950-ORTHONORMALIZATION-LEM-003<br/>orthonormal columns"]
    factor["LOWDIN1950-ORTHONORMALIZATION-LEM-004<br/>reconstruction by sqrt(FᴴF)"]
    frame --> overlap
    overlap --> gram
    gram --> source
    frame --> generic
    generic --> source
    pos --> ortho
    source --> ortho
    pos --> factor
    source --> factor
```
-/

@[expose] public section

noncomputable section

open scoped ComplexConjugate ComplexOrder Matrix MatrixOrder
open Matrix

namespace ProjectKoios.Papers.Lowdin1950

open ProjectKoios.BandGauge.Alignment

variable {Ambient Orbital : Type*}
  [Fintype Ambient] [DecidableEq Orbital]

/-! ## A. Source overlap convention -/

/--
The finite coordinate overlap correction in Löwdin's equation (1).

Project Koios declaration ID: `LOWDIN1950-ORTHONORMALIZATION-DEF-001`.

## Mathematical statement

For a column frame `F`, the value is `Fᴴ * F - 1`. Entrywise this is the coordinate analogue of
`S_(μν) = ⟨φ_μ, φ_ν⟩ - δ_(μν)`.

## Assumptions and conventions

The definition does not require the columns to be individually normalized, even though the source
starts from normalized atomic orbitals and therefore has zero diagonal correction. This deliberate
totality keeps the exact Gram relation available without silently asserting source normalization.

## Source

`[Lowdin1950NonOrthogonality, Eqn. (1)]`, printed p. 365 / physical PDF p. 2. The finite
coordinate frame is an explicit Lean adaptation.
-/
noncomputable def overlapCorrection
    (frame : ComplexFrame Ambient Orbital) : Matrix Orbital Orbital ℂ :=
  frameᴴ * frame - 1

/--
Adding the identity to the Löwdin overlap correction recovers the full Gram matrix.

Project Koios declaration ID: `LOWDIN1950-ORTHONORMALIZATION-LEM-001`.

This is the finite coordinate translation of `[Lowdin1950NonOrthogonality, Eqn. (1)]`:
`1 + S = Fᴴ * F`. It introduces
no orthonormality, rank or normalization premise.
-/
lemma one_add_overlapCorrection (frame : ComplexFrame Ambient Orbital) :
    1 + overlapCorrection frame = frameᴴ * frame := by
  simp [overlapCorrection]

variable [Fintype Orbital]

/-! ## B. Symmetric orthonormalization -/

/--
Löwdin's symmetric inverse-square-root orthonormalization in source overlap notation.

Project Koios declaration ID: `LOWDIN1950-ORTHONORMALIZATION-DEF-002`.

## Mathematical statement

The value is `F * (CFC.sqrt (1 + S))⁻¹`, where `S = overlapCorrection F`.

## Assumptions and scope

The definition is total. The source-facing full-rank use requires positive definiteness of the
Gram matrix, stated explicitly in the lemmas below. The value does not authenticate a runtime
inverse square root, SVD, rank threshold or pseudoinverse rule.

## Source

`[Lowdin1950NonOrthogonality, Eqn. (15)]`, printed p. 367 / physical PDF p. 4. The source writes
a row of functions; this module uses the equivalent right action on a column-frame matrix.
The power series in `[Lowdin1950NonOrthogonality, Eqn. (16)]` is not asserted.
-/
noncomputable def symmetricOrthonormalization
    (frame : ComplexFrame Ambient Orbital) : ComplexFrame Ambient Orbital :=
  frame * (CFC.sqrt (1 + overlapCorrection frame))⁻¹

/--
The source-shaped Löwdin construction equals the reusable Gram inverse-square-root construction.

Project Koios declaration ID: `LOWDIN1950-ORTHONORMALIZATION-LEM-002`.

The proof translates `[Lowdin1950NonOrthogonality, Eqn. (15)]` using
`1 + overlapCorrection frame = frameᴴ * frame`. This lemma is the source-to-generic
bridge and does not require positive definiteness.
-/
lemma symmetricOrthonormalization_eq_inverseSqrtOrthonormalization
    (frame : ComplexFrame Ambient Orbital) :
    symmetricOrthonormalization frame =
      ProjectKoios.Matrix.inverseSqrtOrthonormalization frame := by
  simp [symmetricOrthonormalization,
    ProjectKoios.Matrix.inverseSqrtOrthonormalization, one_add_overlapCorrection]

/-! ## C. Exact source consequences -/

/--
Löwdin symmetric orthonormalization has exact orthonormal columns for a positive-definite Gram
matrix.

Project Koios declaration ID: `LOWDIN1950-ORTHONORMALIZATION-LEM-003`.

## Assumptions

`hGram` makes the source's implicit linear-independence requirement explicit. It ensures that the
Gram matrix and its positive square root are invertible.

## Conclusion

The result formalizes `[Lowdin1950NonOrthogonality, Eqn. (17)]` for the construction in
`[Lowdin1950NonOrthogonality, Eqn. (15)]`, with the explicit finite-coordinate rank premise.

## Scope

The source states that orthonormality is easily verified from equation (1). The Lean proof is that
expanded Gram-matrix calculation via the reusable matrix lemma. No closest-frame, uniqueness,
continuum-orbital or numerical claim is included.
-/
lemma symmetricOrthonormalization_isOrthonormal
    (frame : ComplexFrame Ambient Orbital) (hGram : (frameᴴ * frame).PosDef) :
    IsOrthonormalFrame (symmetricOrthonormalization frame) := by
  rw [symmetricOrthonormalization_eq_inverseSqrtOrthonormalization]
  exact ProjectKoios.Matrix.inverseSqrtOrthonormalization_isOrthonormal frame hGram

/--
The original frame is recovered by multiplying the Löwdin frame by the positive Gram square root.

Project Koios declaration ID: `LOWDIN1950-ORTHONORMALIZATION-LEM-004`.

This is a reader-derived inverse consequence of `[Lowdin1950NonOrthogonality, Eqn. (15)]`, not
a second relation printed in that equation. Together with orthonormality it gives the full-rank
rectangular polar factorization; that terminology and a variational claim are not attributed to
Löwdin.
-/
lemma symmetricOrthonormalization_mul_sqrt_gram
    (frame : ComplexFrame Ambient Orbital) (hGram : (frameᴴ * frame).PosDef) :
    symmetricOrthonormalization frame * CFC.sqrt (frameᴴ * frame) = frame := by
  rw [symmetricOrthonormalization_eq_inverseSqrtOrthonormalization]
  exact ProjectKoios.Matrix.inverseSqrtOrthonormalization_mul_sqrt_gram frame hGram

end ProjectKoios.Papers.Lowdin1950
