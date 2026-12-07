/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
Formal proof completed: 2026-12-07
-/
module

public import Mathlib.Analysis.InnerProductSpace.Spectrum

/-!
# Finite Ky Fan maximum principle

## i. Overview

This module proves the finite-dimensional complex Ky Fan maximum principle for an orthonormal
family. The eigenvalues use Mathlib's decreasing order. The proof expands each quadratic form in
Mathlib's orthonormal eigenbasis, applies Bessel's inequality to the row weights, and proves the
resulting finite majorization inequality directly.

The intended Mathlib destination is `Analysis/InnerProductSpace/KyFan.lean` in the semantic
namespace `LinearMap.IsSymmetric`. The staging namespace is `ProjectKoios.LinearMap`. The module
imports Mathlib only and has no paper, BandGauge, audit, or application dependency.

## ii. Key results

- `symmetric_re_inner_eq_eigenvalue_sum`: spectral expansion of a Hermitian quadratic form.
- `leadingEigenvectorFamily`: the first `r` vectors of the decreasing eigenvector basis.
- `leadingEigenvectorFamily_orthonormal`: the leading family is orthonormal.
- `leadingEigenvectorFamily_score`: its summed quadratic form is the leading eigenvalue sum.
- `sum_re_inner_le_sum_leading_eigenvalues`: every orthonormal `r`-family has no larger score.

## iii. Table of contents

- A. Proof schematic
- B. Finite weighted majorization
- C. Spectral expansion
- D. Leading eigenvector family
- E. Ky Fan maximum theorem

## iv. References

- K. Fan, *On a theorem of Weyl concerning eigenvalues of linear transformations I*, Proceedings
  of the National Academy of Sciences **35** (1949), 652--655.
- I. Souza, N. Marzari and D. Vanderbilt, *Maximally Localized Wannier Functions for Entangled
  Energy Bands*, Physical Review B **65** (2001), 035109,
  `[SouzaMarzariVanderbilt2001, Eqn. (17)]` and
  `[SouzaMarzariVanderbilt2001, Eqn. (18)]`, as application context.
  Fan 1949 is historical bibliography, not a claim of original-source inspection.

## A. Proof schematic

```mermaid
flowchart TD
  Candidate["Orthonormal r-family"] --> Coefficients["Squared eigenbasis coefficients p_i"]
  Bessel["Bessel inequality"] --> Bounds["0 ≤ p_i ≤ 1"]
  Parseval["Eigenbasis Parseval identity"] --> Mass["sum p_i = r"]
  Coefficients --> Bounds
  Coefficients --> Mass
  Spectral["Hermitian spectral expansion"] --> Weighted["Score = sum lambda_i p_i"]
  Ordered["Decreasing eigenvalues"] --> Majorization["Finite leading-sum majorization"]
  Bounds --> Majorization
  Mass --> Majorization
  Weighted --> KyFan["Candidate score ≤ leading eigenvalue sum"]
  Majorization --> KyFan
  Leading["First r eigenvectors"] --> Equality["Leading family attains the bound"]
  Equality --> KyFan
```
-/

@[expose] public section

open scoped BigOperators ComplexConjugate InnerProductSpace
open Finset Module

namespace ProjectKoios.LinearMap

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  [FiniteDimensional ℂ E]

private lemma weighted_sum_le_sum_on_dominating_finset
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (s : Finset ι) (eigenvalue weight : ι → ℝ)
    (hweight_nonneg : ∀ i, 0 ≤ weight i) (hweight_le_one : ∀ i, weight i ≤ 1)
    (hweight_sum : ∑ i, weight i = s.card)
    (hdominates : ∀ i ∈ s, ∀ j ∉ s, eigenvalue j ≤ eigenvalue i) :
    ∑ i, eigenvalue i * weight i ≤ ∑ i ∈ s, eigenvalue i := by
  classical
  by_cases hs : s = ∅
  · subst s
    simp only [card_empty, Nat.cast_zero] at hweight_sum
    have hweight_zero : ∀ i, weight i = 0 := by
      intro i
      have hall : ∀ i ∈ (univ : Finset ι), weight i = 0 :=
        (sum_eq_zero_iff_of_nonneg fun i _ => hweight_nonneg i).mp hweight_sum
      exact hall i (mem_univ i)
    simp [hweight_zero]
  · obtain ⟨a, ha, hamin⟩ :=
      exists_min_image s eigenvalue (nonempty_iff_ne_empty.mpr hs)
    let t : Finset ι := univ \ s
    have hsplit (f : ι → ℝ) : ∑ i, f i = ∑ i ∈ s, f i + ∑ i ∈ t, f i := by
      calc
        ∑ i, f i = ∑ i ∈ univ \ s, f i + ∑ i ∈ s, f i :=
          (sum_sdiff (subset_univ s) (f := f)).symm
        _ = ∑ i ∈ s, f i + ∑ i ∈ t, f i := by rw [add_comm]
    have htail : ∑ i ∈ t, eigenvalue i * weight i ≤
        eigenvalue a * ∑ i ∈ t, weight i := by
      rw [mul_sum]
      apply sum_le_sum
      intro i hi
      have his : i ∉ s := by simpa [t] using hi
      exact mul_le_mul_of_nonneg_right (hdominates a ha i his) (hweight_nonneg i)
    have hlead : eigenvalue a * ∑ i ∈ s, (1 - weight i) ≤
        ∑ i ∈ s, eigenvalue i * (1 - weight i) := by
      rw [mul_sum]
      apply sum_le_sum
      intro i hi
      exact mul_le_mul_of_nonneg_right (hamin i hi)
        (sub_nonneg.mpr (hweight_le_one i))
    have hmass : ∑ i ∈ t, weight i = ∑ i ∈ s, (1 - weight i) := by
      have hweight_split := hsplit weight
      have hones : ∑ _i ∈ s, (1 : ℝ) = s.card := by simp
      rw [sum_sub_distrib, hones]
      linarith
    have hobjective_split := hsplit (fun i => eigenvalue i * weight i)
    have hleading_expand : ∑ i ∈ s, eigenvalue i =
        ∑ i ∈ s, eigenvalue i * weight i +
          ∑ i ∈ s, eigenvalue i * (1 - weight i) := by
      rw [← sum_add_distrib]
      apply sum_congr rfl
      intro i _
      ring
    calc
      ∑ i, eigenvalue i * weight i =
          ∑ i ∈ s, eigenvalue i * weight i +
            ∑ i ∈ t, eigenvalue i * weight i := hobjective_split
      _ ≤ ∑ i ∈ s, eigenvalue i * weight i +
          eigenvalue a * ∑ i ∈ t, weight i := add_le_add_right htail _
      _ = ∑ i ∈ s, eigenvalue i * weight i +
          eigenvalue a * ∑ i ∈ s, (1 - weight i) := by rw [hmass]
      _ ≤ ∑ i ∈ s, eigenvalue i * weight i +
          ∑ i ∈ s, eigenvalue i * (1 - weight i) := add_le_add_right hlead _
      _ = ∑ i ∈ s, eigenvalue i := hleading_expand.symm

private lemma antitone_weighted_sum_le_leading_sum
    {d r : ℕ} (hrd : r ≤ d) (eigenvalue : Fin d → ℝ)
    (heigenvalue : Antitone eigenvalue) (weight : Fin d → ℝ)
    (hweight_nonneg : ∀ i, 0 ≤ weight i) (hweight_le_one : ∀ i, weight i ≤ 1)
    (hweight_sum : ∑ i, weight i = r) :
    ∑ i, eigenvalue i * weight i ≤
      ∑ j : Fin r, eigenvalue (Fin.castLE hrd j) := by
  let s : Finset (Fin d) := univ.map (Fin.castLEEmb hrd)
  have hcard : s.card = r := by simp [s]
  have hdominates : ∀ i ∈ s, ∀ j ∉ s, eigenvalue j ≤ eigenvalue i := by
    intro i hi j hj
    simp only [s, mem_map, mem_univ, true_and] at hi
    obtain ⟨i', rfl⟩ := hi
    apply heigenvalue
    by_contra hnot
    have hjlt : j < Fin.castLE hrd i' := lt_of_not_ge hnot
    have hjval : j.val < r := lt_trans hjlt i'.isLt
    have : j ∈ s := by
      simp only [s, mem_map, mem_univ, true_and]
      exact ⟨⟨j.val, hjval⟩, Fin.ext rfl⟩
    exact hj this
  have h := weighted_sum_le_sum_on_dominating_finset s eigenvalue weight
    hweight_nonneg hweight_le_one (by simpa [hcard] using hweight_sum) hdominates
  simpa [s] using h

/--
The real Hermitian quadratic form is the eigenvalue-weighted sum of squared eigenbasis coordinates.

Project Koios declaration ID: `MATH-INNERPRODUCT-SPECTRAL-LEM-001`.

This is the finite spectral expansion used by the Ky Fan proof. The eigenvalues and orthonormal
eigenbasis are Mathlib's decreasing ordered spectral data. No positivity assumption on the operator
or nonzero assumption on the vector is needed.
-/
lemma symmetric_re_inner_eq_eigenvalue_sum
    (operator : E →ₗ[ℂ] E) (hoperator : operator.IsSymmetric)
    (dimension : ℕ) (hdimension : finrank ℂ E = dimension) (vector : E) :
    Complex.re ⟪operator vector, vector⟫_ℂ =
      ∑ i : Fin dimension, hoperator.eigenvalues hdimension i *
        ‖⟪hoperator.eigenvectorBasis hdimension i, vector⟫_ℂ‖ ^ 2 := by
  rw [← (hoperator.eigenvectorBasis hdimension).sum_inner_mul_inner
    (operator vector) vector]
  change Complex.reCLM (∑ i : Fin dimension,
    ⟪operator vector, hoperator.eigenvectorBasis hdimension i⟫_ℂ *
      ⟪hoperator.eigenvectorBasis hdimension i, vector⟫_ℂ) = _
  rw [map_sum]
  apply sum_congr rfl
  intro i _
  rw [hoperator vector (hoperator.eigenvectorBasis hdimension i)]
  simp only [hoperator.apply_eigenvectorBasis, inner_smul_right]
  change Complex.re ((hoperator.eigenvalues hdimension i : ℂ) *
    ⟪vector, hoperator.eigenvectorBasis hdimension i⟫_ℂ *
      ⟪hoperator.eigenvectorBasis hdimension i, vector⟫_ℂ) = _
  rw [mul_assoc, Complex.mul_re]
  simp only [Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]
  rw [← inner_conj_symm vector (hoperator.eigenvectorBasis hdimension i),
    RCLike.conj_mul]
  congr 1
  norm_cast

/--
The leading `rank`-member eigenvector family of a finite symmetric complex linear map.

Project Koios declaration ID: `MATH-INNERPRODUCT-SPECTRAL-DEF-001`.

The family takes the first `rank` entries of Mathlib's decreasing orthonormal eigenvector basis.
The explicit inequality `rank ≤ dimension` is retained rather than inferred from a source model.
-/
noncomputable def leadingEigenvectorFamily
    (operator : E →ₗ[ℂ] E) (hoperator : operator.IsSymmetric)
    (dimension : ℕ) (hdimension : finrank ℂ E = dimension)
    (rank : ℕ) (hrank : rank ≤ dimension) : Fin rank → E :=
  fun j => hoperator.eigenvectorBasis hdimension (Fin.castLE hrank j)

/--
The leading eigenvector family is orthonormal.

Project Koios declaration ID: `MATH-INNERPRODUCT-SPECTRAL-LEM-002`.

The rank bound makes selection of the first `rank` basis vectors injective. The family therefore
inherits native eigenbasis orthonormality, including the empty family; no spectral gap is needed.
-/
lemma leadingEigenvectorFamily_orthonormal
    (operator : E →ₗ[ℂ] E) (hoperator : operator.IsSymmetric)
    (dimension : ℕ) (hdimension : finrank ℂ E = dimension)
    (rank : ℕ) (hrank : rank ≤ dimension) :
    Orthonormal ℂ
      (leadingEigenvectorFamily operator hoperator dimension hdimension rank hrank) := by
  exact (hoperator.eigenvectorBasis hdimension).orthonormal.comp _
    (Fin.castLE_injective hrank)

/--
The summed quadratic form of the leading eigenvector family is the leading eigenvalue sum.

Project Koios declaration ID: `MATH-INNERPRODUCT-SPECTRAL-LEM-003`.

Each selected vector has unit norm, so its quadratic form contributes its decreasing eigenvalue
once. This supplies attainment of the Ky Fan bound, without identifying a unique maximizer.
-/
lemma leadingEigenvectorFamily_score
    (operator : E →ₗ[ℂ] E) (hoperator : operator.IsSymmetric)
    (dimension : ℕ) (hdimension : finrank ℂ E = dimension)
    (rank : ℕ) (hrank : rank ≤ dimension) :
    ∑ j : Fin rank, Complex.re
        ⟪operator (leadingEigenvectorFamily operator hoperator dimension hdimension rank hrank j),
          leadingEigenvectorFamily operator hoperator dimension hdimension rank hrank j⟫_ℂ =
      ∑ j : Fin rank, hoperator.eigenvalues hdimension (Fin.castLE hrank j) := by
  apply sum_congr rfl
  intro j _
  rw [symmetric_re_inner_eq_eigenvalue_sum operator hoperator dimension hdimension]
  simp only [leadingEigenvectorFamily,
    (hoperator.eigenvectorBasis hdimension).inner_eq_ite]
  rw [Fintype.sum_eq_single (Fin.castLE hrank j)]
  · simp
  · intro i hi
    simp [hi]

/--
An orthonormal finite family has summed Hermitian quadratic form at most the leading eigenvalue sum.

Project Koios declaration ID: `MATH-INNERPRODUCT-SPECTRAL-THM-001`.

This is the finite complex Ky Fan maximum principle in family form. For a symmetric operator on a
`dimension`-dimensional space and any orthonormal `rank`-family, the sum of the real quadratic forms
is bounded above by the first `rank` decreasing eigenvalues. The leading eigenvector family attains
the bound by `leadingEigenvectorFamily_score`.

The proof is exact finite-dimensional mathematics. It gives no eigensolver, numerical ordering or
tolerance interpretation and makes no uniqueness claim at a tied cutoff eigenvalue.
-/
theorem sum_re_inner_le_sum_leading_eigenvalues
    (operator : E →ₗ[ℂ] E) (hoperator : operator.IsSymmetric)
    (dimension : ℕ) (hdimension : finrank ℂ E = dimension)
    (rank : ℕ) (hrank : rank ≤ dimension)
    (family : Fin rank → E) (hfamily : Orthonormal ℂ family) :
    ∑ j : Fin rank, Complex.re ⟪operator (family j), family j⟫_ℂ ≤
      ∑ j : Fin rank, hoperator.eigenvalues hdimension (Fin.castLE hrank j) := by
  let weight : Fin dimension → ℝ := fun i => ∑ j : Fin rank,
    ‖⟪hoperator.eigenvectorBasis hdimension i, family j⟫_ℂ‖ ^ 2
  have hweight_nonneg (i : Fin dimension) : 0 ≤ weight i :=
    sum_nonneg fun _ _ => sq_nonneg _
  have hweight_le_one (i : Fin dimension) : weight i ≤ 1 := by
    have h := hfamily.sum_inner_products_le (s := univ)
      (hoperator.eigenvectorBasis hdimension i)
    change (∑ j : Fin rank,
      ‖⟪hoperator.eigenvectorBasis hdimension i, family j⟫_ℂ‖ ^ 2) ≤ 1
    calc
      ∑ j : Fin rank,
          ‖⟪hoperator.eigenvectorBasis hdimension i, family j⟫_ℂ‖ ^ 2 =
          ∑ j : Fin rank,
            ‖⟪family j, hoperator.eigenvectorBasis hdimension i⟫_ℂ‖ ^ 2 := by
        apply sum_congr rfl
        intro j _
        rw [← inner_conj_symm, RCLike.norm_conj]
      _ ≤ ‖hoperator.eigenvectorBasis hdimension i‖ ^ 2 := by simpa using h
      _ = 1 := by
        rw [(hoperator.eigenvectorBasis hdimension).orthonormal.1]
        norm_num
  have hweight_sum : ∑ i, weight i = rank := by
    calc
      ∑ i, weight i = ∑ j : Fin rank, ∑ i : Fin dimension,
          ‖⟪hoperator.eigenvectorBasis hdimension i, family j⟫_ℂ‖ ^ 2 := by
            simp only [weight]
            rw [sum_comm]
      _ = ∑ _j : Fin rank, (1 : ℝ) := by
        apply sum_congr rfl
        intro j _
        rw [(hoperator.eigenvectorBasis hdimension).sum_sq_norm_inner_right,
          hfamily.1]
        norm_num
      _ = rank := by simp
  calc
    ∑ j : Fin rank, Complex.re ⟪operator (family j), family j⟫_ℂ =
        ∑ i : Fin dimension, hoperator.eigenvalues hdimension i * weight i := by
      simp_rw [symmetric_re_inner_eq_eigenvalue_sum operator hoperator dimension hdimension]
      simp only [weight, mul_sum]
      rw [sum_comm]
    _ ≤ ∑ j : Fin rank,
        hoperator.eigenvalues hdimension (Fin.castLE hrank j) :=
      antitone_weighted_sum_le_leading_sum hrank _
        (hoperator.eigenvalues_antitone hdimension) weight hweight_nonneg
        hweight_le_one hweight_sum

end ProjectKoios.LinearMap
