/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Physlib.Thermodynamics.Temperature.Basic
public import PhyslibAlpha.CondensedMatter.QuasiLocal.Gibbs

/-!
# Grand canonical occupations of independent fermion modes

Finite binary occupations yield the Fermi--Dirac formula by exact partition factorization.

## i. Overview

A finite configuration labels each mode empty or occupied. The Hamiltonian and total
number are diagonal and additive in these labels. The grand canonical trace factors over
modes; inserting one mode's number observable changes only that mode's factor.

Target: PhyslibAlpha, `PhyslibAlpha/CondensedMatter/QuasiLocal/Gibbs.lean`, namespace
`CondensedMatter.QuasiLocal`. The local model reuses that Gibbs state and Physlib's
`Temperature.β`. It assumes the independent binary mode description; it does not derive
it from a many-body interacting Hamiltonian or a fixed-particle ensemble. This is a local
adaptation over the pinned native API, not an upstream contribution or acceptance.

The configuration space is the full function type `ι → Bool`: even an empty mode inventory
has one configuration. Energies and chemical potential are real inputs in a common energy
unit and inverse temperature has the reciprocal convention; unit conversion is not formalized.
The algebraic partition and occupation identities allow every real inverse temperature.
Only the temperature bridge is restricted to positive absolute temperature. Its retained
positivity hypothesis marks that physical regime; the algebraic rewriting does not use it.
Total division in the underlying temperature API at zero is not a zero-temperature limit.

There is no construction of fermionic creation/annihilation operators or their algebra,
interacting-model reduction, fixed-number conditioning, spin or momentum multiplicity,
mesh normalization, chemical-potential selection, material binding or numerical certificate.

## ii. Key results

- `grandCanonicalState_modeNumber_eq`: Fermi--Dirac expectation in the native Gibbs state.
- `grandCanonicalState_modeNumber_eq_atTemperature`: the positive-temperature convention.
- `grandCanonicalState_totalNumber_eq`: the finite expected particle count.

## iii. Table of contents

- A. Proof schematic

## iv. References

Pinned `CondensedMatter.QuasiLocal.grandCanonicalState`, `gibbsWeight_diagonal`,
`partition_diagonal`, `gibbsFunctional_apply`, `Fintype.prod_sum` and `Temperature.β_toReal`.
The full local derivation is
`proofs/CondensedMatter/CM-FERMI-THM-002-independent-mode-occupations.tex`.

## A. Proof schematic

```mermaid
flowchart TD
    E[Additive energy and number] --> B[Product of binary Gibbs weights]
    B --> P[Product partition function]
    B --> O[Insert one number observable]
    O --> Q[One altered factor in the numerator]
    P --> R[Cancel all other positive factors]
    Q --> R
    R --> F[Fermi Dirac occupation]
    T[Physlib inverse temperature] --> F
    F --> N[Sum of occupations gives the expected count]
```
-/

@[expose] public section

open scoped BigOperators Matrix

namespace ProjectKoios.CondensedMatter.QuasiLocal

open _root_.CondensedMatter.QuasiLocal

noncomputable section

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

private def occ (b : Bool) : ℝ := if b then 1 else 0

/--
additive diagonal energy of a configuration of independent
binary occupation modes.

An occupied mode contributes its supplied energy once.

Project Koios declaration ID: `CM-FERMI-DEF-001`.
-/
def independentModeEnergy (ε : ι → ℝ) : Matrix (ι → Bool) (ι → Bool) ℂ :=
  Matrix.diagonal fun c => ((∑ i, ε i * (if c i then 1 else 0) : ℝ) : ℂ)

/--
total particle number in a binary occupation configuration,
using the same additive diagonal form with unit coefficient per mode.

Project Koios declaration ID: `CM-FERMI-DEF-002`.
-/
def totalNumber : Matrix (ι → Bool) (ι → Bool) ℂ := independentModeEnergy (fun _ : ι => 1)

/--
number observable of one mode; its eigenvalue is zero or one
according to the occupancy of that mode in the configuration.

Project Koios declaration ID: `CM-FERMI-DEF-003`.
-/
def modeNumber (p : ι) : Matrix (ι → Bool) (ι → Bool) ℂ :=
  Matrix.diagonal fun c => ((if c p then 1 else 0 : ℝ) : ℂ)

/--
scalar Fermi--Dirac occupation at inverse temperature `β` and
chemical potential `μ`, in a shared energy unit.

No temperature-zero convention is included.

Project Koios declaration ID: `CM-FERMI-DEF-004`.
-/
def fermiOccupation (β μ e : ℝ) : ℝ := (1 + Real.exp (β * (e - μ)))⁻¹

omit [DecidableEq ι] in
/--
real mode energies give a Hermitian diagonal configuration operator.

In particular this supplies the native Gibbs premise for the total number operator.

Project Koios declaration ID: `CM-FERMI-LEM-001`.
-/
lemma independentModeEnergy_isHermitian (ε : ι → ℝ) : (independentModeEnergy ε).IsHermitian := by
  rw [Matrix.IsHermitian, independentModeEnergy, Matrix.diagonal_conjTranspose]
  simp [Pi.star_def]

private def activity (β μ e : ℝ) : ℂ := (Real.exp (-(β * (e - μ))) : ℂ)

private def weight (β μ e : ℝ) (b : Bool) : ℂ := if b then activity β μ e else 1

omit [DecidableEq ι] in
private lemma exp_configuration (β μ : ℝ) (ε : ι → ℝ) (c : ι → Bool) :
    Complex.exp (-(((∑ i, β * (ε i - μ) * occ (c i) : ℝ) : ℂ))) =
      ∏ i, weight β μ (ε i) (c i) := by
  rw [← Complex.ofReal_neg, ← Complex.ofReal_exp, ← Finset.sum_neg_distrib, Real.exp_sum,
    Complex.ofReal_prod]
  apply Finset.prod_congr rfl
  intro i _
  cases c i <;> simp [occ, weight, activity]

omit [DecidableEq ι] in
private lemma grandOp_eq_diagonal (β μ : ℝ) (ε : ι → ℝ) :
    grandCanonicalOp β μ (independentModeEnergy ε) (totalNumber (ι := ι)) =
      Matrix.diagonal fun c => ((∑ i, β * (ε i - μ) * occ (c i) : ℝ) : ℂ) := by
  simp only [grandCanonicalOp, totalNumber, independentModeEnergy, ← Matrix.diagonal_smul,
    Matrix.diagonal_sub]
  apply congrArg Matrix.diagonal
  funext c
  simp only [Pi.smul_apply, smul_eq_mul, one_mul, occ]
  push_cast
  rw [Finset.mul_sum, ← Finset.sum_sub_distrib, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

private lemma weight_sum (β μ e : ℝ) : ∑ b : Bool, weight β μ e b = 1 + activity β μ e := by
  simp [weight, add_comm]

private lemma weight_occ_sum (β μ e : ℝ) :
    ∑ b : Bool, weight β μ e b * (occ b : ℂ) = activity β μ e := by
  simp [weight, occ]

private lemma mode_numerator (β μ : ℝ) (ε : ι → ℝ) (p : ι) :
    ∑ c : ι → Bool, (∏ i, weight β μ (ε i) (c i)) * (occ (c p) : ℂ) =
      activity β μ (ε p) * ∏ i ∈ Finset.univ.erase p, (1 + activity β μ (ε i)) := by
  let w (i : ι) (b : Bool) := weight β μ (ε i) b
  let g (i : ι) (b : Bool) := if i = p then w i b * (occ b : ℂ) else w i b
  have hp : p ∈ (Finset.univ : Finset ι) := Finset.mem_univ _
  calc
    _ = ∑ c : ι → Bool, ∏ i, g i (c i) := by
      apply Finset.sum_congr rfl
      intro c _
      change (∏ i, w i (c i)) * (occ (c p) : ℂ) = ∏ i, g i (c i)
      rw [← Finset.mul_prod_erase _ (fun i => w i (c i)) hp,
        ← Finset.mul_prod_erase _ (fun i => g i (c i)) hp]
      have hprod : ∏ i ∈ Finset.univ.erase p, g i (c i) =
          ∏ i ∈ Finset.univ.erase p, w i (c i) := by
        apply Finset.prod_congr rfl
        intro i hi
        simp [g, (Finset.mem_erase.mp hi).1]
      rw [hprod]
      simp only [g, ite_true]
      ring
    _ = ∏ i, ∑ b : Bool, g i b := (Fintype.prod_sum g).symm
    _ = _ := by
      rw [← Finset.mul_prod_erase _ (fun i => ∑ b : Bool, g i b) hp]
      have hprod : ∏ i ∈ Finset.univ.erase p, (∑ b : Bool, g i b) =
          ∏ i ∈ Finset.univ.erase p, (1 + activity β μ (ε i)) := by
        apply Finset.prod_congr rfl
        intro i hi
        simpa [g, w, (Finset.mem_erase.mp hi).1] using weight_sum β μ (ε i)
      rw [hprod]
      simp only [g, w, ite_true, weight_occ_sum]

/--
the partition function of the independent binary-mode model
factors over its two possible occupations at each mode, including the empty-mode product.

Project Koios declaration ID: `CM-FERMI-THM-001`.
-/
theorem independentMode_partition (β μ : ℝ) (ε : ι → ℝ) :
    partition (grandCanonicalOp β μ (independentModeEnergy ε) (totalNumber (ι := ι))) =
      ∏ i, (1 + (Real.exp (-(β * (ε i - μ))) : ℂ)) := by
  change _ = ∏ i, (1 + activity β μ (ε i))
  rw [grandOp_eq_diagonal, partition_diagonal]
  simp only [exp_configuration]
  rw [← Fintype.prod_sum (fun i b => weight β μ (ε i) b)]
  simp only [weight_sum]

/--
the native grand canonical expectation of one independent mode's
number is its Fermi--Dirac weight.

All weights of the other modes cancel in the normalized
finite trace; the claim is not a canonical fixed-number occupation formula.

Project Koios declaration ID: `CM-FERMI-THM-002`.
-/
theorem grandCanonicalState_modeNumber_eq (β μ : ℝ) (ε : ι → ℝ) (p : ι) :
    grandCanonicalState β μ (independentModeEnergy ε) totalNumber
      (independentModeEnergy_isHermitian ε) (independentModeEnergy_isHermitian _) (modeNumber p) =
      (fermiOccupation β μ (ε p) : ℂ) := by
  let h := grandCanonicalOp β μ (independentModeEnergy ε) (totalNumber (ι := ι))
  change gibbsFunctional h (modeNumber p) = _
  have hn : (gibbsWeight h * modeNumber p).trace =
      activity β μ (ε p) * ∏ i ∈ Finset.univ.erase p, (1 + activity β μ (ε i)) := by
    dsimp only [h]
    rw [grandOp_eq_diagonal, gibbsWeight_diagonal, modeNumber, Matrix.diagonal_mul_diagonal,
      Matrix.trace_diagonal]
    rw [← mode_numerator β μ ε p]
    apply Finset.sum_congr rfl
    intro c _
    change Complex.exp (-(((∑ i, β * (ε i - μ) * occ (c i) : ℝ) : ℂ))) *
        (occ (c p) : ℂ) = _
    rw [exp_configuration]
  have ha (i : ι) : (1 + activity β μ (ε i)) ≠ 0 := by
    rw [activity, ← Complex.ofReal_one, ← Complex.ofReal_add]
    exact_mod_cast (add_pos zero_lt_one (Real.exp_pos (-(β * (ε i - μ))))).ne'
  have hnz : (∏ i ∈ Finset.univ.erase p, (1 + activity β μ (ε i))) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun i _ => ha i
  rw [gibbsFunctional_apply, hn]
  dsimp only [h]
  rw [independentMode_partition]
  change (∏ i, (1 + activity β μ (ε i)))⁻¹ * _ = _
  rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ p)]
  let a := activity β μ (ε p)
  let r := ∏ i ∈ Finset.univ.erase p, (1 + activity β μ (ε i))
  have hcancel : ((1 + a) * r)⁻¹ * (a * r) = (1 + a)⁻¹ * a := calc
    _ = (r⁻¹ * r) * ((1 + a)⁻¹ * a) := by rw [mul_inv_rev]; ring
    _ = _ := by rw [inv_mul_cancel₀ hnz, one_mul]
  rw [hcancel]
  dsimp only [a]
  rw [activity, fermiOccupation, Complex.ofReal_inv, Complex.ofReal_add, Complex.ofReal_one,
    Real.exp_neg, Complex.ofReal_inv]
  have hexp : (Real.exp (β * (ε p - μ)) : ℂ) ≠ 0 := by exact_mod_cast (Real.exp_pos _).ne'
  have hexp' : 1 + (Real.exp (β * (ε p - μ)) : ℂ) ≠ 0 := by
    rw [← Complex.ofReal_one, ← Complex.ofReal_add]
    exact_mod_cast (add_pos zero_lt_one (Real.exp_pos (β * (ε p - μ)))).ne'
  field_simp
  rw [add_comm (↑(Real.exp (β * (ε p - μ))) : ℂ) 1, div_self hexp']

/--
at positive physical temperature, the same expectation uses
Physlib's `1 / (kB * T)` convention.

Temperature zero is outside this thermal claim.

Project Koios declaration ID: `CM-FERMI-THM-003`.
-/
theorem grandCanonicalState_modeNumber_eq_atTemperature
    (kB : BoltzmannConstant) (T : Temperature) (_hT : 0 < T.val)
    (μ : ℝ) (ε : ι → ℝ) (p : ι) :
    grandCanonicalState (T.β kB : ℝ) μ (independentModeEnergy ε) totalNumber
      (independentModeEnergy_isHermitian ε) (independentModeEnergy_isHermitian _) (modeNumber p) =
      (((1 + Real.exp ((ε p - μ) / ((kB : ℝ) * (T : ℝ))))⁻¹ : ℝ) : ℂ) := by
  rw [grandCanonicalState_modeNumber_eq, fermiOccupation, Temperature.β_toReal, one_div_mul_eq_div]

omit [DecidableEq ι] in
/--
the total-number observable is the sum of the mode-number
observables, including the zero sum when there are no modes.

Project Koios declaration ID: `CM-FERMI-LEM-002`.
-/
lemma totalNumber_eq_sum_modeNumber :
    totalNumber (ι := ι) = ∑ p : ι, modeNumber p := by
  ext c d
  by_cases h : c = d
  · subst d
    simp only [totalNumber, independentModeEnergy, modeNumber, Matrix.sum_apply,
      Matrix.diagonal_apply_eq, one_mul, Complex.ofReal_sum]
  · simp [totalNumber, independentModeEnergy, modeNumber, Matrix.sum_apply,
      Matrix.diagonal_apply_ne _ h]

/--
the expected total number in the native grand canonical state
is the finite sum of Fermi--Dirac occupations, not a fixed occupation-sector constraint.

This supplies the count as a function of chemical potential without solving for it.

Project Koios declaration ID: `CM-FERMI-THM-004`.
-/
theorem grandCanonicalState_totalNumber_eq (β μ : ℝ) (ε : ι → ℝ) :
    grandCanonicalState β μ (independentModeEnergy ε) totalNumber
      (independentModeEnergy_isHermitian ε) (independentModeEnergy_isHermitian _) totalNumber =
      ∑ i, (fermiOccupation β μ (ε i) : ℂ) := by
  let ω := grandCanonicalState β μ (independentModeEnergy ε) totalNumber
    (independentModeEnergy_isHermitian ε) (independentModeEnergy_isHermitian _)
  change ω.toLinearMap totalNumber = _
  rw [totalNumber_eq_sum_modeNumber, map_sum]
  exact Finset.sum_congr rfl fun p _ => grandCanonicalState_modeNumber_eq β μ ε p

end

end ProjectKoios.CondensedMatter.QuasiLocal
