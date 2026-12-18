/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.LinearAlgebra.Matrix.Basis

/-!
# Diagonal coordinates of a prescribed algebraic eigenbasis

Actual basis-vector equations determine diagonal coordinates and intertwining without geometry.

## i. Overview

For a linear endomorphism of a module over a commutative semiring, a prescribed finite algebraic
basis and its actual scalar-action equations give a diagonal matrix. Native basis-matrix composition
then transports that action into any other supplied finite basis. No inner product, norm, topology,
field, symmetry or orthonormality is required. In particular, no adjoint-inverse assertion follows.

This mirrors Mathlib `LinearAlgebra/Matrix/Basis.lean` in the semantic `Module.Basis` namespace
beneath `ProjectKoios`. It imports only that native algebraic foundation. The actual outside-space
consumers are the one-dimensional and rectangular finite-well intertwining lemmas; the orthonormal
spectral helper also specializes these facts while preserving its established statements and IDs.

## ii. Key results

- `matrix_diagonal`: the given basis action determines diagonal coordinates.
- `matrix_intertwining`: the same endomorphism intertwines the two coordinates.

## iii. Table of contents

- A. Proof schematic

## iv. References

- Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, `LinearAlgebra/Matrix/ToLin.lean`:
  `LinearMap.toMatrix_apply`.
- The same revision's `LinearAlgebra/Matrix/Basis.lean`:
  `linearMap_toMatrix_mul_basis_toMatrix`, `basis_toMatrix_mul_linearMap_toMatrix`.
- The inner-product-space consumer adds orthonormality only when proving a conjugate-transpose
  inverse and full unitary reconstruction. No work-specific source claim is generalized here.

## A. Proof schematic

```mermaid
flowchart TD
    action["Actual intrinsic action T(b_i) = e_i b_i"]
    basis["Supplied finite algebraic basis b"]
    diagonal["MATH-EIGENBASIS-LEM-004<br/>Matrix in b is diag(e)"]
    coordinates["Another supplied finite algebraic basis a"]
    intertwine["MATH-EIGENBASIS-LEM-005<br/>Native basis composition gives AU = U diag(e)"]
    action --> diagonal
    basis --> diagonal
    diagonal --> intertwine
    coordinates --> intertwine
```

Finite labels carry decidable equality for native matrix coordinates. Empty labels and repeated
scalars are allowed. A physical consumer must prove its actual action equations; these hypotheses
are not an assumed physical eigensystem or a choice of runtime ordering.
-/

@[expose] public section

namespace ProjectKoios.Module.Basis

variable {R M ι κ : Type*} [CommSemiring R] [AddCommMonoid M] [Module R M]
    [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

/-- The action on a supplied finite algebraic basis fixes the diagonal coordinate matrix.

Project Koios declaration ID: `MATH-EIGENBASIS-LEM-004`.

Only commutative-semiring module structure is needed; repeated scalars and empty bases are allowed.
No orthogonality or norm is used to identify these coordinates. -/
lemma matrix_diagonal (b : Module.Basis ι R M)
    (T : M →ₗ[R] M) (e : ι → R) (h : ∀ i, T (b i) = e i • b i) :
    LinearMap.toMatrix b b T = Matrix.diagonal e := by
  ext i j
  by_cases hij : i = j <;> simp [LinearMap.toMatrix_apply, h, hij]

/-- Two algebraic basis-coordinate descriptions of the same endomorphism intertwine.

Project Koios declaration ID: `MATH-EIGENBASIS-LEM-005`.

The columns are the b vectors expressed in a, and the left matrix represents T in that same a.
The coordinate-label types may differ. This does not assert a conjugate-transpose inverse. -/
lemma matrix_intertwining
    (a : Module.Basis κ R M) (b : Module.Basis ι R M)
    (T : M →ₗ[R] M) (e : ι → R) (h : ∀ i, T (b i) = e i • b i) :
    LinearMap.toMatrix a a T * a.toMatrix b = a.toMatrix b * Matrix.diagonal e := by
  rw [linearMap_toMatrix_mul_basis_toMatrix,
    ← matrix_diagonal b T e h,
    basis_toMatrix_mul_linearMap_toMatrix]

end ProjectKoios.Module.Basis
