/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import ProjectKoios.Mathematics.LinearAlgebra.Matrix.Basis

/-!
# Matrix representation of a prescribed finite orthonormal eigenbasis

Intrinsic eigenvector equations determine diagonal coordinates and full reconstruction.

## i. Overview

The operator and both bases are native Mathlib objects. Given the action of an everywhere-defined
linear map on a specified finite orthonormal basis, this module derives its diagonal matrix in that
basis, intertwining with any other complete orthonormal coordinates, and reconstruction there.
The first two established statements now specialize the ordinary-basis algebraic lemmas in
`Mathematics/LinearAlgebra/Matrix/Basis.lean`, which need only commutative-semiring module structure.
Orthonormality enters the substantive proof only for the conjugate-transpose inverse. Existing
names, IDs and propositions remain unchanged; no spectral-data carrier is introduced.

The semantic target is Mathlib `Analysis/InnerProductSpace/Spectrum.lean`, namespace
`OrthonormalBasis`, mirrored beneath `ProjectKoios`. Only the needed lower native PiL2/basis-matrix
APIs are imported. The two actual consumers are the one-dimensional and rectangular finite-well
spectral modules; no local model, units or paper API is imported here. No upstream transfer occurs.

## ii. Key results

- `toMatrix_eq_diagonal_of_apply_eq_smul`: intrinsic action fixes eigenbasis coordinates.
- `toMatrix_mul_basisToMatrix_of_apply_eq_smul`: native coordinate change gives `AU = UD`.
- `toMatrix_eq_basisToMatrix_diagonal_conjTranspose_of_apply_eq_smul`: full reconstruction in the
  separately supplied ambient orthonormal coordinates.

## iii. Table of contents

- A. Proof schematic

## iv. References

- Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`,
  `LinearAlgebra/Matrix/{ToLin,Basis}.lean`: `LinearMap.toMatrix_apply`,
  `linearMap_toMatrix_mul_basis_toMatrix`, `basis_toMatrix_mul_linearMap_toMatrix`.
- The same revision's `Analysis/InnerProductSpace/PiL2.lean`:
  `OrthonormalBasis.toMatrix_orthonormalBasis_self_mul_conjTranspose`.
- Native `LinearMap.IsSymmetric.toMatrix_eigenvectorBasis` in `Spectrum.lean` uses Mathlib's
  selected eigenbasis/eigenvalue inventory. The present bridge retains an independently prescribed
  basis, needs no symmetry hypothesis and asserts no native eigenvalue ordering.

## A. Proof schematic

```mermaid
flowchart TD
    action["Actual intrinsic equations T(b_i) = e_i b_i"]
    bases["Native complete orthonormal bases b and a"]
    algebra["Ordinary-basis MATH-EIGENBASIS-LEM-004/005<br/>No inner product or norm needed"]
    diagonal["MATH-EIGENBASIS-LEM-001<br/>Established orthonormal specialization: matrix is diag(e)"]
    intertwine["MATH-EIGENBASIS-LEM-002<br/>Established specialization: AU = U diag(e)"]
    inverse["Native full-basis identity UUᴴ = I"]
    reconstruction["MATH-EIGENBASIS-LEM-003<br/>Same operator matrix A = U diag(e) Uᴴ"]
    action --> algebra
    algebra --> diagonal
    algebra --> intertwine
    bases --> diagonal
    bases --> intertwine
    bases --> inverse
    intertwine --> reconstruction
    inverse --> reconstruction
```

Scalars may be real or complex, and the supplied diagonal scalars need not be real or distinct.
No symmetry, positivity, spectral gap or completeness assumption on the ambient normed space is
needed beyond the actual finite native bases. Different finite coordinate-label types are allowed;
their cardinalities agree because both label bases of the same space. Empty bases are included.
A physical consumer must prove its actual mode equations and basis properties first; these generic
hypotheses are not assumed physical endpoint data. A proper retained frame does not give the full
ambient inverse used here. Partial/unbounded domains and runtime eigensystem identity are absent.
-/

@[expose] public section
open scoped Matrix

namespace ProjectKoios.OrthonormalBasis

variable {𝕜 E ι κ : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

/-- The actual eigenvector equations give the diagonal matrix in that prescribed native basis.

Project Koios declaration ID: `MATH-EIGENBASIS-LEM-001`.

The basis is complete and orthonormal as supplied; no symmetry or distinctness of the diagonal
scalars is required. This does not choose or identify Mathlib's ordered eigenbasis. -/
lemma toMatrix_eq_diagonal_of_apply_eq_smul (b : OrthonormalBasis ι 𝕜 E)
    (T : E →ₗ[𝕜] E) (e : ι → 𝕜) (h : ∀ i, T (b i) = e i • b i) :
    LinearMap.toMatrix b.toBasis b.toBasis T = Matrix.diagonal e :=
  ProjectKoios.Module.Basis.matrix_diagonal b.toBasis T e h

/-- Changing from the prescribed eigenbasis to actual ambient coordinates gives intertwining.

Project Koios declaration ID: `MATH-EIGENBASIS-LEM-002`.

The parent matrix represents T in a, while the columns represent b in that same a. Native basis
composition, rather than coordinatewise re-expansion in each model, gives `AU = U diag(e)`. -/
lemma toMatrix_mul_basisToMatrix_of_apply_eq_smul
    (a : OrthonormalBasis κ 𝕜 E) (b : OrthonormalBasis ι 𝕜 E)
    (T : E →ₗ[𝕜] E) (e : ι → 𝕜) (h : ∀ i, T (b i) = e i • b i) :
    LinearMap.toMatrix a.toBasis a.toBasis T * a.toBasis.toMatrix b =
      a.toBasis.toMatrix b * Matrix.diagonal e := by
  simpa only [OrthonormalBasis.coe_toBasis] using
    ProjectKoios.Module.Basis.matrix_intertwining
      a.toBasis b.toBasis T e h

/-- The same represented operator reconstructs from its prescribed complete orthonormal eigenbasis.

Project Koios declaration ID: `MATH-EIGENBASIS-LEM-003`.

The full native basis change supplies the ambient inverse; a selected tall isometry is insufficient.
Complex diagonal scalars and repeated eigenvalues are allowed, without a sorting/cutoff assertion. -/
lemma toMatrix_eq_basisToMatrix_diagonal_conjTranspose_of_apply_eq_smul
    (a : OrthonormalBasis κ 𝕜 E) (b : OrthonormalBasis ι 𝕜 E)
    (T : E →ₗ[𝕜] E) (e : ι → 𝕜) (h : ∀ i, T (b i) = e i • b i) :
    LinearMap.toMatrix a.toBasis a.toBasis T =
      a.toBasis.toMatrix b * Matrix.diagonal e * (a.toBasis.toMatrix b)ᴴ := by
  have hu : a.toBasis.toMatrix b * (a.toBasis.toMatrix b)ᴴ = 1 :=
    a.toMatrix_orthonormalBasis_self_mul_conjTranspose b
  calc
    LinearMap.toMatrix a.toBasis a.toBasis T =
        LinearMap.toMatrix a.toBasis a.toBasis T *
          (a.toBasis.toMatrix b * (a.toBasis.toMatrix b)ᴴ) := by rw [hu, Matrix.mul_one]
    _ = (LinearMap.toMatrix a.toBasis a.toBasis T * a.toBasis.toMatrix b) *
        (a.toBasis.toMatrix b)ᴴ := (Matrix.mul_assoc _ _ _).symm
    _ = a.toBasis.toMatrix b * Matrix.diagonal e * (a.toBasis.toMatrix b)ᴴ := by
      rw [toMatrix_mul_basisToMatrix_of_apply_eq_smul a b T e h]

end ProjectKoios.OrthonormalBasis
