/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
Initial formalization completed: 2026-12-07
-/
module

public import Mathlib.Analysis.Matrix.Order

/-!
# Inverse-square-root matrix orthonormalization

A source-neutral finite complex matrix construction turning a positive-definite Gram matrix into
an exact orthonormal column frame.

## i. Overview

For a rectangular complex matrix `frame`, define its inverse-square-root orthonormalization by
right multiplication with the inverse of `CFC.sqrt (frameᴴ * frame)`. If the Gram matrix is
positive definite, the resulting columns have Gram matrix one and multiplying them by the positive
square root reconstructs the original matrix.

This module targets a proposed Mathlib file `Analysis/Matrix/Orthonormalization.lean`, namespace
`ProjectKoios.Matrix`. It imports Mathlib only. The source-facing Löwdin 1950 module is a real
consumer and binds the paper's convention `1 + S = frameᴴ * frame` to this construction.

The inverse is Mathlib's total nonsingular matrix inverse. The two proved identities require a
positive-definite Gram matrix, which supplies the needed invertibility. No numerical rank test,
pseudoinverse, threshold, SVD implementation or floating-point claim is included.

## ii. Key results

- `inverseSqrtOrthonormalization`: right multiplication by the inverse positive square root of the
  Gram matrix.
- `inverseSqrtOrthonormalization_isOrthonormal`: exact column orthonormality under positive
  definiteness of the Gram matrix.
- `inverseSqrtOrthonormalization_mul_sqrt_gram`: exact reconstruction of the input matrix.

## iii. Table of contents

- A. Inverse-square-root construction
- B. Exact identities
- C. Proof schematic

## iv. References

- P.-O. Löwdin, *On the Non-Orthogonality Problem Connected with the Use of Atomic Wave Functions
  in the Theory of Molecules and Crystals*, Journal of Chemical Physics **18**, 365--375 (1950),
  DOI `10.1063/1.1747632`, `[Lowdin1950NonOrthogonality, Eqn. (15)]` and
  `[Lowdin1950NonOrthogonality, Eqn. (17)]`, printed p. 367. The series in
  `[Lowdin1950NonOrthogonality, Eqn. (16)]` is context, not a proved convergence result.
- Mathlib revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`,
  `Analysis/Matrix/Order.lean` and continuous-functional-calculus square-root APIs.

## A. Inverse-square-root construction

The construction uses column-frame convention: an `Ambient × Retained` matrix stores one ambient
coordinate vector in each retained column, and right multiplication changes column coordinates.

## B. Exact identities

Positive definiteness of `frameᴴ * frame` is the formal full-column-rank premise. It implies that
both the Gram matrix and its positive square root are units. The proofs use the CFC square identity,
Hermiticity of the square root, and Mathlib's nonsingular matrix inverse laws.

## C. Proof schematic

```mermaid
flowchart TD
    frame["Rectangular complex matrix F"]
    gram["Gram matrix FᴴF"]
    pos["Supplied positive definiteness"]
    root["Positive square root R = sqrt(FᴴF)<br/>R² = FᴴF and R invertible"]
    lowdin["MATH-MATRIX-ORTHONORMALIZATION-DEF-001<br/>F R⁻¹"]
    ortho["MATH-MATRIX-ORTHONORMALIZATION-LEM-001<br/>(F R⁻¹)ᴴ(F R⁻¹) = I"]
    factor["MATH-MATRIX-ORTHONORMALIZATION-LEM-002<br/>(F R⁻¹)R = F"]
    frame --> gram
    gram --> root
    pos --> root
    frame --> lowdin
    root --> lowdin
    lowdin --> ortho
    root --> ortho
    lowdin --> factor
    root --> factor
```
-/

@[expose] public section

noncomputable section

open scoped ComplexConjugate ComplexOrder Matrix MatrixOrder
open Matrix

namespace ProjectKoios.Matrix

variable {Ambient Retained : Type*}
  [Fintype Ambient] [Fintype Retained] [DecidableEq Retained]

/-! ## A. Inverse-square-root construction -/

/--
Right multiplication by the inverse positive square root of a rectangular matrix's Gram matrix.

Project Koios declaration ID: `MATH-MATRIX-ORTHONORMALIZATION-DEF-001`.

## Mathematical statement

For a column frame `F`, the value is `F * (CFC.sqrt (Fᴴ * F))⁻¹`.

## Assumptions and scope

The definition is total because Mathlib's nonsingular matrix inverse is total. Exact
orthonormality and reconstruction require the Gram matrix to be positive definite in the lemmas
below. No full-rank conclusion is inferred merely from constructing this value.

## Conventions

Columns are retained vectors in ambient coordinates, and the inverse-square-root factor acts on
the right.
-/
noncomputable def inverseSqrtOrthonormalization
    (frame : Matrix Ambient Retained ℂ) : Matrix Ambient Retained ℂ :=
  frame * (CFC.sqrt (frameᴴ * frame))⁻¹

/-! ## B. Exact identities -/

/--
Inverse-square-root orthonormalization has exact Gram matrix one when the input Gram matrix is
positive definite.

Project Koios declaration ID: `MATH-MATRIX-ORTHONORMALIZATION-LEM-001`.

## Assumptions

`hGram` is the exact positive-definiteness premise on `frameᴴ * frame`. It supplies invertibility of
the Gram matrix and its continuous-functional-calculus square root.

## Conclusion

The output columns are exactly orthonormal: `Qᴴ * Q = 1`.

## Scope

The lemma does not authenticate numerical rank, a computed square root, or a finite-precision
inverse. It makes no uniqueness or nearest-frame claim.
-/
lemma inverseSqrtOrthonormalization_isOrthonormal
    (frame : Matrix Ambient Retained ℂ) (hGram : (frameᴴ * frame).PosDef) :
    (inverseSqrtOrthonormalization frame)ᴴ *
        inverseSqrtOrthonormalization frame = 1 := by
  let gram := frameᴴ * frame
  let root := CFC.sqrt gram
  have hGramNonneg : 0 ≤ gram := hGram.posSemidef.nonneg
  have hRootUnit : IsUnit root :=
    (CFC.isUnit_sqrt_iff gram hGramNonneg).2 hGram.isUnit
  have hRootDet : IsUnit root.det := root.isUnit_iff_isUnit_det.mp hRootUnit
  have hRootStar : rootᴴ = root :=
    (CFC.sqrt_nonneg gram).posSemidef.isHermitian.eq
  have hRootSq : root * root = gram :=
    CFC.sqrt_mul_sqrt_self gram hGramNonneg
  calc
    (inverseSqrtOrthonormalization frame)ᴴ *
        inverseSqrtOrthonormalization frame = root⁻¹ * gram * root⁻¹ := by
      simp only [inverseSqrtOrthonormalization, Matrix.conjTranspose_mul,
        Matrix.conjTranspose_nonsing_inv]
      rw [hRootStar]
      simp only [gram, root, Matrix.mul_assoc]
    _ = root⁻¹ * (root * root) * root⁻¹ := by rw [hRootSq]
    _ = (root⁻¹ * root) * (root * root⁻¹) := by
      simp only [Matrix.mul_assoc]
    _ = 1 := by
      rw [Matrix.nonsing_inv_mul root hRootDet,
        Matrix.mul_nonsing_inv root hRootDet, Matrix.one_mul]

/--
Multiplying the inverse-square-root orthonormalization by the positive Gram square root reconstructs
the input matrix.

Project Koios declaration ID: `MATH-MATRIX-ORTHONORMALIZATION-LEM-002`.

## Mathematical statement

If `R = CFC.sqrt (Fᴴ * F)`, then `(F * R⁻¹) * R = F` under positive definiteness of the Gram
matrix.

## Scope

This is the factorization identity behind the full-rank rectangular polar interpretation. The
lemma does not define a canonical polar-decomposition structure or prove a variational property.
-/
lemma inverseSqrtOrthonormalization_mul_sqrt_gram
    (frame : Matrix Ambient Retained ℂ) (hGram : (frameᴴ * frame).PosDef) :
    inverseSqrtOrthonormalization frame * CFC.sqrt (frameᴴ * frame) = frame := by
  let gram := frameᴴ * frame
  let root := CFC.sqrt gram
  have hGramNonneg : 0 ≤ gram := hGram.posSemidef.nonneg
  have hRootUnit : IsUnit root :=
    (CFC.isUnit_sqrt_iff gram hGramNonneg).2 hGram.isUnit
  have hRootDet : IsUnit root.det := root.isUnit_iff_isUnit_det.mp hRootUnit
  calc
    inverseSqrtOrthonormalization frame * CFC.sqrt (frameᴴ * frame) =
        frame * (root⁻¹ * root) := by
      simp only [inverseSqrtOrthonormalization, gram, root, Matrix.mul_assoc]
    _ = frame := by
      rw [Matrix.nonsing_inv_mul root hRootDet, Matrix.mul_one]

end ProjectKoios.Matrix
