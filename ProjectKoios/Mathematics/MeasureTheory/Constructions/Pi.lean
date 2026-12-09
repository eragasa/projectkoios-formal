/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.MeasureTheory.Constructions.Pi
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Basic.Real.Basic

/-!
# Almost-everywhere rigidity of separated coordinate sums

A constant finite sum of one-coordinate real functions forces the common function to be constant
almost everywhere on a nonzero sigma-finite measure space.

## i. Overview

The configuration measure is Mathlib's finite product `Measure.pi (fun _ : Fin n => μ)`.
For `0 < n`, an almost-everywhere identity `∑ i, w (x i) = C` implies that `w = c` almost
everywhere and `C = n * c`. The proof splits off one coordinate with the adopted
measure-preserving equivalence, takes an almost-everywhere section, and compares constants.
No integrability or separately supplied measurability of `w` is required by this argument.

The common measure is sigma-finite and nonzero. Positive coordinate count is essential for the
rigidity conclusion: the empty sum contains no information about `w`.

Promotion target: Mathlib `MeasureTheory/Constructions/Pi.lean`, namespace `MeasureTheory`.
The pinned indexed-product-measure file owns the finite product, a.e. coordinate lifting and
measure-preserving coordinate splitting used here. This reviewed subject placement is recorded
in `AUD-SRC-044`; it is not an upstream readiness or acceptance claim. The local Mathlib-only
staging file contains our additions, not a copy of the upstream module. The real outside consumer
is `DensityFunctionalTheory/Foundations/SharedEigenstate.lean`. The path alignment preserves
all declaration names, IDs, statements and proofs in `ProjectKoios.MeasureTheory`.

## ii. Key results

- `finPiMeasure_ne_zero`: every finite power of the nonzero common measure is nonzero.
- `ae_fin_sum_eq_card_mul_of_ae_eq_const`: an a.e. constant function gives its expected finite sum.
- `exists_ae_eq_const_of_ae_fin_sum_eq_const`: recover the one-coordinate constant and its sum.

## iii. Table of contents

- A. Finite product measure and constant sums
- B. Separated-coordinate rigidity
- C. Proof schematic

## iv. References

- Mathlib `MeasureTheory.Constructions.Pi`: finite products and `measurePreserving_piFinSuccAbove`.
- Mathlib `MeasureTheory.Measure.Prod`: product swapping and `Measure.ae_ae_of_ae_prod`.

## A. Finite product measure and constant sums
-/

@[expose] public section

open MeasureTheory Filter
open scoped BigOperators

namespace ProjectKoios.MeasureTheory

variable {X : Type*} [MeasurableSpace X]

/--
Every finite power of a nonzero sigma-finite measure is nonzero, including the empty product.

Project Koios declaration ID: `MEASURE-SEPARATED-LEM-001`.
-/
lemma finPiMeasure_ne_zero (μ : Measure X) [SigmaFinite μ] [NeZero μ] (n : ℕ) :
    Measure.pi (fun _ : Fin n => μ) ≠ 0 := by
  intro hzero
  have huniv := congrArg (fun ν : Measure (Fin n → X) => ν Set.univ) hzero
  have hμ : μ Set.univ ≠ 0 := Measure.measure_univ_ne_zero.mpr (NeZero.ne μ)
  simp [Measure.pi_univ, hμ] at huniv

/--
A function that is a.e. equal to `c` has separated coordinate sum `n * c` a.e.

Project Koios declaration ID: `MEASURE-SEPARATED-LEM-002`.

The conclusion uses the finite product of the same sigma-finite measure. It also holds for zero
coordinates and for the zero measure; neither case asserts rigidity of the original function.
-/
lemma ae_fin_sum_eq_card_mul_of_ae_eq_const {μ : Measure X} [SigmaFinite μ]
    (n : ℕ) {w : X → ℝ} {c : ℝ} (hconst : ∀ᵐ x ∂μ, w x = c) :
    ∀ᵐ x ∂Measure.pi (fun _ : Fin n => μ), ∑ i, w (x i) = (n : ℝ) * c := by
  filter_upwards [Measure.ae_eq_pi (fun _ : Fin n => hconst)] with x hx
  simp only [hx, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]

/-!
## B. Separated-coordinate rigidity
-/

/--
An a.e. constant separated sum with positive coordinate count determines an a.e. constant summand.

Project Koios declaration ID: `MEASURE-SEPARATED-LEM-003`.

## Mathematical statement

On the nonzero sigma-finite space `(X, μ)`, if `0 < n` and `∑ i : Fin n, w (x i) = C`
for a.e. configuration, then there is `c` with `w = c` a.e. and `C = n * c`.

## Assumptions

The sum identity is an a.e. hypothesis on the full product measure, not a statement on a diagonal
or on one selected configuration. The proof uses an a.e. section of that identity; no integral of
`w` is formed. This is a scalar real-valued result, not a pointwise recovery theorem.
-/
lemma exists_ae_eq_const_of_ae_fin_sum_eq_const {μ : Measure X} [SigmaFinite μ] [NeZero μ]
    {n : ℕ} (hn : 0 < n) {w : X → ℝ} {C : ℝ}
    (hsum : ∀ᵐ x ∂Measure.pi (fun _ : Fin n => μ), ∑ i, w (x i) = C) :
    ∃ c : ℝ, (∀ᵐ x ∂μ, w x = c) ∧ C = (n : ℝ) * c := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
  let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (k + 1) => X) 0
  have hprod : ∀ᵐ xy ∂μ.prod (Measure.pi (fun _ : Fin k => μ)),
      ∑ i, w (e.symm xy i) = C :=
    (measurePreserving_piFinSuccAbove (fun _ : Fin (k + 1) => μ) 0).symm.quasiMeasurePreserving.ae
      hsum
  have hswap : ∀ᵐ yx ∂(Measure.pi (fun _ : Fin k => μ)).prod μ,
      ∑ i, w (e.symm (yx.2, yx.1) i) = C :=
    Measure.measurePreserving_swap.quasiMeasurePreserving.ae hprod
  have : NeZero (Measure.pi (fun _ : Fin k => μ)) := ⟨finPiMeasure_ne_zero μ k⟩
  obtain ⟨y, hy⟩ := (Measure.ae_ae_of_ae_prod hswap).exists
  let c : ℝ := C - ∑ i, w (y i)
  have hconst : ∀ᵐ x ∂μ, w x = c := by
    filter_upwards [hy] with x hx
    have hs : ∑ i, w (e.symm (x, y) i) = w x + ∑ i, w (y i) := by
      simp [e, MeasurableEquiv.piFinSuccAbove, Fin.sum_univ_succ]
    exact eq_sub_iff_add_eq.mpr (hs.symm.trans hx)
  have hcard := ae_fin_sum_eq_card_mul_of_ae_eq_const (k + 1) hconst
  have : NeZero (Measure.pi (fun _ : Fin (k + 1) => μ)) := ⟨finPiMeasure_ne_zero μ (k + 1)⟩
  obtain ⟨x, hx, hcardx⟩ := (hsum.and hcard).exists
  exact ⟨c, hconst, hx.symm.trans hcardx⟩

/-!
## C. Proof schematic

```mermaid
flowchart TD
    measure["Supplied nonzero sigma-finite measure<br/>and positive coordinate count"]
    split["Measure-preserving coordinate split<br/>a.e. section"]
    constant["One-coordinate function is a.e. constant"]
    lift["MEASURE-SEPARATED-LEM-002<br/>lift a.e. constant to the finite sum"]
    result["MEASURE-SEPARATED-LEM-003<br/>w = c a.e.; C = n c"]
    measure --> split
    split --> constant
    constant --> lift
    lift --> result
```
-/

end ProjectKoios.MeasureTheory
