/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Product-coordinate Euclidean vectors

Finite coefficient products give actual factorized inner products and orthonormal families.

## i. Overview

This generic Mathlib-shaped addition targets `Analysis/InnerProductSpace/PiL2.lean`, semantic
namespace `ProjectKoios.EuclideanSpace`. It imports Mathlib only. Its actual outside-space consumer
is `FiniteMatrix/QuantumMechanics/InfiniteSquareWell/RectangularSpectrum.lean`; no model, quantity, paper or audit API is imported.
Native `EuclideanSpace` over dependent product indices is retained, with no new state/tensor carrier.

A finite axis inventory and finite axis coordinate sets use counting inner products over a common
`RCLike` scalar. The coefficientwise product has a product inner product by finite distributivity
and conjugation. Orthonormal axis families therefore give an actual orthonormal product family,
including degeneracies in any subsequently supplied operator. The update identity separates one
axis without dividing by possibly vanishing coefficients.

## ii. Key results

- `inner_piProduct`: actual finite inner-product factorization.
- `orthonormal_piProduct`: product geometry derived from axis geometry.
- `piProduct_update`: the one-axis coordinate replacement formula.

## iii. Table of contents

- A. Proof schematic
- B. Product vectors and finite geometry

## iv. References

- Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`,
  `Analysis/InnerProductSpace/PiL2.lean`, `Algebra/BigOperators/Ring/Finset.lean`
  (`Fintype.prod_sum`), `Algebra/Star/BigOperators.lean` (`star_prod`),
  and `Logic/Function/Basic.lean` (`Function.update_self`, `update_of_ne`).
- API observation and the derived finite-model consumer: `AUD-SRC-070`.

## A. Proof schematic

```mermaid
flowchart TD
    vector["DEF-001<br/>Native product-coordinate vector"]
    finite["Finite distributivity and conjugation"]
    inner["LEM-001<br/>Inner product factors over axes"]
    geometry["Actual orthonormal axis families"]
    family["LEM-002<br/>Orthonormal product family, no energy-gap premise"]
    update["LEM-003<br/>One updated factor times unchanged factors"]
    vector --> inner
    finite --> inner
    inner --> family
    geometry --> family
    vector --> update
```

All abbreviated IDs have prefix `MATH-PI-PRODUCT-`. These are finite coefficient statements,
not analytic Fubini, continuum sampling, a Hilbert tensor-product identification or an energy order.
Empty-axis products are one; empty coordinate inventories remain their native algebraic cases.

## B. Product vectors and finite geometry
-/

@[expose] public section
open scoped BigOperators

namespace ProjectKoios.EuclideanSpace

variable {A : Type*} [Fintype A] [DecidableEq A]
    {I : A → Type*} [∀ a, Fintype (I a)] {𝕜 : Type*} [RCLike 𝕜]
/--
Construct the coefficientwise product vector on a finite product coordinate grid.

Project Koios declaration ID: `MATH-PI-PRODUCT-DEF-001`.

The carrier is native EuclideanSpace over a dependent function index, not a direct sum or a new
tensor-state type. Empty-axis products use the usual value one.
-/
noncomputable def piProduct (v : ∀ a, EuclideanSpace 𝕜 (I a)) :
    EuclideanSpace 𝕜 (∀ a, I a) := WithLp.toLp 2 fun j => ∏ a, v a (j a)
/--
The counting inner product of product vectors factors into the axis inner products.

Project Koios declaration ID: `MATH-PI-PRODUCT-LEM-001`.

Finite sum/product distributivity and conjugation give the actual normalization bridge; no
analytic Fubini or continuum tensor-product assertion is involved.
-/
lemma inner_piProduct (v w : ∀ a, EuclideanSpace 𝕜 (I a)) :
    inner 𝕜 (piProduct v) (piProduct w) = ∏ a, inner 𝕜 (v a) (w a) := by
  simp only [EuclideanSpace.inner_eq_star_dotProduct, piProduct, dotProduct, Pi.star_apply,
    star_prod, ← Finset.prod_mul_distrib]
  exact (Fintype.prod_sum (fun a j => w a j * star (v a j))).symm
/--
Actual orthonormal axis families give an orthonormal product family.

Project Koios declaration ID: `MATH-PI-PRODUCT-LEM-002`.

A differing tuple coordinate forces a zero inner-product factor. This result supplies geometry
from the axis families, without requiring distinct summed eigenvalues.
-/
lemma orthonormal_piProduct {K : A → Type*} (v : ∀ a, K a → EuclideanSpace 𝕜 (I a))
    (hv : ∀ a, Orthonormal 𝕜 (v a)) :
    Orthonormal 𝕜 (fun k : ∀ a, K a => piProduct (fun a => v a (k a))) := by
  classical
  rw [orthonormal_iff_ite]
  intro k l
  rw [inner_piProduct]
  simp_rw [fun a => orthonormal_iff_ite.mp (hv a) (k a) (l a)]
  by_cases h : k = l
  · subst l
    simp
  · rw [ite_eq_right h]
    have he : ∃ a, k a ≠ l a := by simpa only [funext_iff, not_forall] using h
    obtain ⟨a, ha⟩ := he
    exact Finset.prod_eq_zero (Finset.mem_univ a) (by simp [ha])
omit [∀ a, Fintype (I a)] in
/--
Updating one coordinate separates that axis factor from the unchanged product.

Project Koios declaration ID: `MATH-PI-PRODUCT-LEM-003`.

Only the finite axis inventory is used; no division by a possibly zero vector coordinate is
permitted or needed.
-/
lemma piProduct_update (v : ∀ a, EuclideanSpace 𝕜 (I a)) (j : ∀ a, I a) (a : A) (r : I a) :
    piProduct v (Function.update j a r) = v a r * ∏ b ∈ Finset.univ.erase a, v b (j b) := by
  change (∏ b, v b (Function.update j a r b)) = _
  rw [← Finset.mul_prod_erase Finset.univ (fun b => v b (Function.update j a r b))
    (Finset.mem_univ a)]
  rw [Function.update_self]
  congr 1
  apply Finset.prod_congr rfl
  intro b hb
  rw [Function.update_of_ne (Finset.mem_erase.mp hb).1]

end ProjectKoios.EuclideanSpace
