/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.CondensedMatter.QuasiLocal.FermiDirac
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Topology.Order.IntermediateValue

/-!
# Chemical potential for a finite occupation count

A continuous strictly increasing weighted count has one chemical potential for each interior target.

## i. Overview

At positive inverse temperature, each finite-energy Fermi--Dirac occupation increases strictly
from zero to one as the chemical potential increases. A weighted finite inventory inherits this
property if the weights are nonnegative and have positive total capacity. The unweighted sum
recovers the independent-mode Gibbs count.

Target: PhyslibAlpha, `PhyslibAlpha/CondensedMatter/QuasiLocal/Gibbs.lean`, namespace
`CondensedMatter.QuasiLocal`, as a separate finite independent-mode application of the Gibbs
state. Physlib's temperature convention supplies the positive inverse-temperature premise. No
normalization of material mesh weights, root algorithm or temperature-zero limit is assumed.
This is a local application of the pinned APIs, not an upstream contribution or accepted port.

The word mean in the API name does not divide by capacity: this is the supplied weighted
sum, with capacity equal to the sum of weights. Zero-weight modes are permitted. Positive
capacity, or an interior target, rules out an empty or all-zero weighted inventory in the
main results. Targets zero and full capacity are limits, not values at a finite chemical
potential. The same chemical potential is used across the fixed supplied energies.

Continuity holds for arbitrary real inverse temperature and weights; strict increase and
the stated range use positive inverse temperature, nonnegative weights and positive capacity.
The physical-temperature theorem uses positivity of Physlib inverse temperature genuinely.
Only the unit-weight specialization identifies this count with the native total-number
expectation; arbitrary weights are not asserted to be that same observable. No finite
bracket-selection procedure, convergence rate, numerical root or material normalization
is constructed, and a real target mean count is not a fixed-number occupation sector.

## ii. Key results

- `meanOccupationCount_range`: the possible finite chemical potentials give exactly the open range.
- `existsUnique_chemicalPotential_atTemperature`: a unique solution at positive temperature for
  every target in that open range.

## iii. Table of contents

- A. Proof schematic

## iv. References

The independent-mode expectation in `FermiDirac.lean`, `Temperature.beta_pos`, and Mathlib's
finite-sum, exponential-limit and `intermediate_value_univ` APIs. The complete local
derivation is `proofs/CondensedMatter/CM-FERMI-THM-006-finite-chemical-potential.tex`.

## A. Proof schematic

```mermaid
flowchart TD
    O[Scalar Fermi Dirac occupation] --> M[Strict monotonicity in chemical potential]
    O --> L[Continuity and limits zero and one]
    W[Nonnegative weights and positive capacity] --> S[Strictly increasing weighted count]
    M --> S
    L --> C[Weighted count limits zero and capacity]
    C --> R[Open range by intermediate value]
    W --> R
    S --> U[Unique chemical potential in the open range]
    R --> U
    T[Positive absolute temperature] --> U
```
-/

@[expose] public section

open Filter Topology
open scoped BigOperators

namespace ProjectKoios.CondensedMatter.QuasiLocal

open _root_.CondensedMatter.QuasiLocal

variable {ι : Type*} [Fintype ι]

/--
weighted mean occupation count of a finite mode inventory.

Each weight contributes its own capacity; an unweighted count uses weight one at each mode.
No particular momentum or spin normalization is imposed.

Project Koios declaration ID: `CM-FERMI-DEF-005`.
-/
noncomputable def meanOccupationCount (β : ℝ) (ε w : ι → ℝ) (μ : ℝ) : ℝ :=
  ∑ i, w i * fermiOccupation β μ (ε i)

private lemma occupation_strictMono (β e : ℝ) (hβ : 0 < β) :
    StrictMono fun μ => fermiOccupation β μ e := by
  intro μ ν hμν
  unfold fermiOccupation
  refine (inv_lt_inv₀ (by positivity) (by positivity)).2 ?_
  simpa only [add_comm (1 : ℝ)] using
    add_lt_add_left (Real.exp_strictMono (mul_lt_mul_of_pos_left (sub_lt_sub_left hμν e) hβ)) 1

private lemma exists_positive_weight (w : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (hcap : 0 < ∑ i, w i) : ∃ i, 0 < w i := by
  obtain ⟨i, _, hi⟩ := (Finset.sum_pos_iff_of_nonneg (fun i _ => hw i)).1 hcap
  exact ⟨i, hi⟩

/--
a nonnegative weighted count is strictly increasing in chemical
potential at positive inverse temperature if at least one weight is positive.

Here that
condition follows from positive total capacity.

Project Koios declaration ID: `CM-FERMI-LEM-003`.
-/
lemma meanOccupationCount_strictMono (β : ℝ) (ε w : ι → ℝ) (hβ : 0 < β)
    (hw : ∀ i, 0 ≤ w i) (hcap : 0 < ∑ i, w i) :
    StrictMono (meanOccupationCount β ε w) := by
  intro μ ν hμν
  obtain ⟨i, hi⟩ := exists_positive_weight w hw hcap
  exact Finset.sum_lt_sum
    (fun j _ => mul_le_mul_of_nonneg_left ((occupation_strictMono β (ε j) hβ hμν).le) (hw j))
    ⟨i, Finset.mem_univ _, mul_lt_mul_of_pos_left (occupation_strictMono β (ε i) hβ hμν) hi⟩

private lemma count_continuous (β : ℝ) (ε w : ι → ℝ) :
    Continuous (meanOccupationCount β ε w) := by
  unfold meanOccupationCount
  refine continuous_finsetSum _ fun i _ => continuous_const.mul ?_
  unfold fermiOccupation
  exact Continuous.inv₀ (by fun_prop) fun μ => (by positivity : 0 < 1 + Real.exp (β * (ε i - μ))).ne'

private lemma occupation_atBot (β e : ℝ) (hβ : 0 < β) :
    Tendsto (fun μ => fermiOccupation β μ e) atBot (𝓝 0) := by
  have h : Tendsto (fun μ : ℝ => (-β) * μ) atBot atTop :=
    (tendsto_const_mul_atTop_of_neg (neg_lt_zero.mpr hβ)).2 tendsto_id
  have hx : Tendsto (fun μ => β * (e - μ)) atBot atTop := by
    convert h.atTop_add (tendsto_const_nhds (x := β * e)) using 1
    funext μ
    ring
  have hd : Tendsto (fun μ => 1 + Real.exp (β * (e - μ))) atBot atTop := by
    simpa only [Function.comp_apply, add_comm (1 : ℝ)] using
      (Real.tendsto_exp_atTop.comp hx).atTop_add
      (tendsto_const_nhds (x := 1))
  exact tendsto_inv_atTop_zero.comp hd

private lemma occupation_atTop (β e : ℝ) (hβ : 0 < β) :
    Tendsto (fun μ => fermiOccupation β μ e) atTop (𝓝 1) := by
  have h : Tendsto (fun μ : ℝ => (-β) * μ) atTop atBot :=
    (tendsto_const_mul_atBot_of_neg (neg_lt_zero.mpr hβ)).2 tendsto_id
  have hx : Tendsto (fun μ => β * (e - μ)) atTop atBot := by
    convert h.atBot_add (tendsto_const_nhds (x := β * e)) using 1
    funext μ
    ring
  have hd : Tendsto (fun μ => 1 + Real.exp (β * (e - μ))) atTop (𝓝 1) := by
    simpa only [Function.comp_apply, add_zero] using (tendsto_const_nhds (x := (1 : ℝ))).add
      (Real.tendsto_exp_atBot.comp hx)
  simpa only [fermiOccupation, inv_one] using hd.inv₀ one_ne_zero

/--
at positive inverse temperature the weighted count ranges over
exactly the open interval from zero to capacity.

In particular no finite chemical potential
saturates either endpoint if the nonnegative weights have positive capacity.

Project Koios declaration ID: `CM-FERMI-THM-005`.
-/
theorem meanOccupationCount_range (β : ℝ) (ε w : ι → ℝ) (hβ : 0 < β)
    (hw : ∀ i, 0 ≤ w i) (hcap : 0 < ∑ i, w i) :
    Set.range (meanOccupationCount β ε w) = Set.Ioo 0 (∑ i, w i) := by
  apply Set.Subset.antisymm
  · rintro n ⟨μ, rfl⟩
    obtain ⟨i, hi⟩ := exists_positive_weight w hw hcap
    have hpos (j : ι) : 0 < fermiOccupation β μ (ε j) := by
      unfold fermiOccupation
      positivity
    have hlt (j : ι) : fermiOccupation β μ (ε j) < 1 := by
      unfold fermiOccupation
      exact (inv_lt_one₀ (by positivity)).2 (lt_add_of_pos_right _ (Real.exp_pos _))
    exact ⟨Finset.sum_pos' (fun j _ => mul_nonneg (hw j) (hpos j).le)
        ⟨i, Finset.mem_univ _, mul_pos hi (hpos i)⟩,
      Finset.sum_lt_sum (fun j _ => mul_le_of_le_one_right (hw j) (hlt j).le)
        ⟨i, Finset.mem_univ _, mul_lt_of_lt_one_right hi (hlt i)⟩⟩
  · intro N hN
    have hN' : 0 < N ∧ N < ∑ i, w i := hN
    have hlo : Tendsto (meanOccupationCount β ε w) atBot (𝓝 0) := by
      unfold meanOccupationCount
      simpa only [mul_zero, Finset.sum_const_zero] using
        tendsto_finsetSum Finset.univ (fun i _ =>
          (occupation_atBot β (ε i) hβ).const_mul (w i))
    have hhi : Tendsto (meanOccupationCount β ε w) atTop (𝓝 (∑ i, w i)) := by
      unfold meanOccupationCount
      simpa only [mul_one] using
        tendsto_finsetSum Finset.univ (fun i _ =>
          (occupation_atTop β (ε i) hβ).const_mul (w i))
    obtain ⟨l, hl⟩ := (hlo.eventually_lt_const hN'.1).exists
    obtain ⟨u, hu⟩ := (hhi.eventually_const_lt hN'.2).exists
    exact intermediate_value_univ l u (count_continuous β ε w) ⟨hl.le, hu.le⟩

/--
positive physical temperature gives a unique chemical potential
for each prescribed interior mean count of a finite nonnegative weighted inventory.

The result is a real existence-and-uniqueness statement, not a numerical root solver.

Project Koios declaration ID: `CM-FERMI-THM-006`.
-/
theorem existsUnique_chemicalPotential_atTemperature
    (kB : BoltzmannConstant) (T : Temperature) (hT : 0 < T.val)
    (ε w : ι → ℝ) (hw : ∀ i, 0 ≤ w i) (N : ℝ) (hN : N ∈ Set.Ioo 0 (∑ i, w i)) :
    ∃! μ, meanOccupationCount (T.β kB : ℝ) ε w μ = N := by
  have hβ := Temperature.beta_pos kB T hT
  have hcap := lt_trans hN.1 hN.2
  have hr := meanOccupationCount_range (T.β kB : ℝ) ε w hβ hw hcap
  obtain ⟨μ, hμ⟩ := hr.symm ▸ hN
  exact ⟨μ, hμ, fun ν hν => (meanOccupationCount_strictMono _ ε w hβ hw hcap).injective
    (hν.trans hμ.symm)⟩

/--
assigning unit weights recovers the native independent-mode
Gibbs expectation of total number.

Arbitrary mesh weights remain caller-supplied.

Project Koios declaration ID: `CM-FERMI-LEM-004`.
-/
lemma grandCanonicalState_totalNumber_eq_meanOccupationCount [DecidableEq ι]
    (β μ : ℝ) (ε : ι → ℝ) :
    grandCanonicalState β μ (independentModeEnergy ε) totalNumber
      (independentModeEnergy_isHermitian ε) (independentModeEnergy_isHermitian _) totalNumber =
      (meanOccupationCount β ε (fun _ => 1) μ : ℂ) := by
  rw [grandCanonicalState_totalNumber_eq, meanOccupationCount, Complex.ofReal_sum]
  simp only [one_mul]

end ProjectKoios.CondensedMatter.QuasiLocal
