/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Orthonormal-basis extension along an embedding

## i. Overview

An orthonormal family indexed by `ι` can be placed at prescribed positions in an orthonormal
basis indexed by `κ`, provided an embedding `ι ↪ κ` is supplied and `κ` has the dimension of
the ambient inner-product space.

This is a reusable form of the orthonormal-extension step needed by rectangular polar
decomposition. It strengthens the interface of
`Orthonormal.exists_orthonormalBasis_extension_of_card_eq` by accepting a family on a separate
index type and an explicit embedding into the basis index.

The intended promotion target is Mathlib `Analysis/InnerProductSpace/PiL2.lean`, namespace
`Orthonormal`. The outside consumer is
`ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.PolarDecomposition`.

## ii. Key results

- `Orthonormal.exists_orthonormalBasis_extension_of_embedding`: extend an orthonormal family to a
  basis while preserving its vectors at the positions selected by an embedding.

## iii. Table of contents

- A. Extension along an embedding
- B. Proof schematic

## iv. References

- Pinned Mathlib: `Orthonormal.exists_orthonormalBasis_extension_of_card_eq` and
  `Function.Embedding.toEquivRange`.

## A. Extension along an embedding
-/

public section
noncomputable section

namespace ProjectKoios

variable {𝕜 E ι κ : Type*} [RCLike 𝕜] [NormedAddCommGroup E]
  [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E] [Fintype ι] [Fintype κ]

/--
An orthonormal family extends along an embedding to an orthonormal basis.

Project Koios declaration ID: `MATH-INNERPRODUCT-LEM-001`.

The embedding fixes the basis position assigned to each original vector. The cardinality equality
states that the target index `κ` has exactly the dimension of the ambient space. No ordering of the
index types or choice of complements is exposed in the result.
-/
lemma Orthonormal.exists_orthonormalBasis_extension_of_embedding
    {v : ι → E} (hv : Orthonormal 𝕜 v) (f : ι ↪ κ)
    (card_κ : Module.finrank 𝕜 E = Fintype.card κ) :
    ∃ b : OrthonormalBasis κ 𝕜 E, ∀ i, b (f i) = v i := by
  classical
  let seed : κ → E := fun j =>
    if hj : j ∈ Set.range f then v (f.toEquivRange.symm ⟨j, hj⟩) else 0
  have hseed_apply (i : ι) : seed (f i) = v i := by
    simp [seed, Function.Embedding.toEquivRange_symm_apply_self]
  have hseed_orthonormal :
      Orthonormal 𝕜 ((Set.range f).domRestrict seed) := by
    have hcomp := hv.comp f.toEquivRange.symm f.toEquivRange.symm.injective
    convert hcomp using 1
    funext j
    change seed (j : κ) = v (f.toEquivRange.symm j)
    have hej : f (f.toEquivRange.symm j) = (j : κ) :=
      congrArg Subtype.val (f.toEquivRange.apply_symm_apply j)
    rw [← hej]
    exact hseed_apply (f.toEquivRange.symm j)
  obtain ⟨b, hb⟩ :=
    hseed_orthonormal.exists_orthonormalBasis_extension_of_card_eq card_κ
  exact ⟨b, fun i => (hb (f i) ⟨i, rfl⟩).trans (hseed_apply i)⟩

/-!
## B. Proof schematic

```mermaid
flowchart TD
    family["Orthonormal family v indexed by iota"]
    embedding["Embedding f from iota into kappa"]
    seed["Seed family on kappa<br/>v on range f and zero elsewhere"]
    restricted["Restriction of seed to range f<br/>reindexed copy of v"]
    extension["Pinned orthonormal-basis extension theorem"]
    basis["Basis b indexed by kappa<br/>b (f i) = v i"]
    family --> restricted
    embedding --> seed
    seed --> restricted
    restricted --> extension
    extension --> basis
```
-/

end ProjectKoios
