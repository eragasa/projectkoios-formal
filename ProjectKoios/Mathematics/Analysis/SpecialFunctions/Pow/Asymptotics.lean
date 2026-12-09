/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity

/-!
# Real-order upper bounds from arbitrarily small doubling

A finite dyadic argument gives every nonnegative real-power upper bound on a fixed unit interval.

## i. Overview

A real profile is monotone on [0,1], has nonnegative value at one, and satisfies each positive
doubling coefficient uniformly below some positive radius at most 1/2. For each real k ≥ 0,
choose coefficient 2^(-k) and its radius before the tested radius. Native Archimedean power
selection supplies a finite scale crossing; finite induction applies the contraction only at
allowed intermediate scales. Monotonicity controls the last scale and the remaining unit interval.
The positive candidate (f(1)+1) rho^(-k) covers zero terminal mass, k = 0 and dyadic endpoints.

This is an upper-bound principle: a signed profile need not converge to zero merely from upper
bounds. The real outside consumer is centered nonnegative squared norm mass, whose integrability
and bounded-radius monotonicity are separately proved. No infinite-order/dyadic endpoint is
assumed, no unbounded-radius monotonicity is required, and no PDE/UCP conclusion is asserted.

Native-shaped subject: `Analysis/SpecialFunctions/Pow/Asymptotics.lean`; semantic namespace
`ProjectKoios.Asymptotics`. Only Mathlib imports; actual outside consumption is through Bochner
set mass and the Garrigue leaf. Staging is not an accepted upstream port or import-layer review.
No new asymptotic relation, wavefunction, iteration framework or carrier is introduced.
Source/native fit: `AUD-SRC-053`; complete proof in the centered mass/dyadic companion.

## ii. Key result

- `exists_rpow_bound_of_arbitrarily_small_doubling`: one positive bound before all tested radii for each nonnegative real order.

## iii. Table of contents

- A. Finite power-scale choice and iteration
- B. Proof schematic
- C. Guarded half-to-unit radius extension
- D. Real-order upper bounds from Young interpolation
- E. Interpolation proof schematic

## iv. References

- Pinned Mathlib `exists_nat_pow_near`, natural-power monotonicity and positive real powers.
- de Figueiredo–Gossez Proposition 3 proof pp. 344–345, equations (11)–(12); the selected
  finite iteration mechanism, not wholesale spectral formalization or an assumed decay package.
-/

@[expose] public section
noncomputable section
open Set
namespace ProjectKoios.Asymptotics

/-! ## A. Finite power-scale choice and iteration -/

/--
Arbitrarily small uniform doubling and bounded-interval monotonicity give every nonnegative real-power upper bound.

Project Koios declaration ID: `ANALYSIS-DYADIC-LEM-001`.

For each k ≥ 0, the coefficient/radius and positive constant precede r. Only finitely many steps
are iterated, all intermediate radii lie below rho and the last is at most 2 rho ≤ 1. Neither
mass nor radius zero is canceled. This is not an absolute-value estimate for arbitrary signed f;
its nonnegative norm-mass consumer supplies actual integrability and monotonicity separately.
-/
lemma exists_rpow_bound_of_arbitrarily_small_doubling {f : ℝ → ℝ}
    (hmono : MonotoneOn f (Icc 0 1)) (hf1 : 0 ≤ f 1)
    (hsmall : ∀ κ : ℝ, 0 < κ → ∃ ρ : ℝ, 0 < ρ ∧ ρ ≤ 1/2 ∧ ∀ r : ℝ, 0 < r → r ≤ ρ → f r ≤ κ*f (2*r)) :
    ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1 → f r ≤ C*r^k := by
  intro k hk
  let κ : ℝ := (2:ℝ)^(-k)
  have hκ : 0 < κ := Real.rpow_pos_of_pos (by norm_num) _
  obtain ⟨ρ,hρ,hρ2,hstep⟩ := hsmall κ hκ
  let C : ℝ := (f 1+1)*(ρ⁻¹)^k
  have hC : 0 < C := mul_pos (by linarith) (Real.rpow_pos_of_pos (inv_pos.mpr hρ) _)
  refine ⟨C,hC,?_⟩
  intro r hr hr1
  by_cases hrρ : ρ ≤ r
  · have hratio : 1 ≤ ρ⁻¹*r := by rw [← div_eq_inv_mul]; exact (one_le_div hρ).mpr hrρ
    have hpow : 1 ≤ (ρ⁻¹*r)^k := by simpa only [Real.one_rpow] using Real.rpow_le_rpow (by norm_num : (0:ℝ) ≤ 1) hratio hk
    calc
      f r ≤ f 1 := hmono ⟨hr.le,hr1⟩ ⟨by norm_num,le_rfl⟩ hr1
      _ ≤ (f 1+1)*(ρ⁻¹*r)^k := by nlinarith
      _ = _ := by dsimp only [C]; rw [Real.mul_rpow (inv_nonneg.mpr hρ.le) hr.le]; ring
  · have hrρ' : r < ρ := lt_of_not_ge hrρ
    obtain ⟨n,hnlo,hnhi⟩ := exists_nat_pow_near ((one_le_div hr).mpr hrρ'.le) (by norm_num : (1:ℝ)<2)
    let j : ℕ := n+1
    have hbefore : (2:ℝ)^n*r ≤ ρ := (le_div_iff₀ hr).mp hnlo
    have hfinalLo : ρ ≤ (2:ℝ)^j*r := ((div_lt_iff₀ hr).mp hnhi).le
    have hfinalHi : (2:ℝ)^j*r ≤ 2*ρ := by dsimp only [j]; rw [pow_succ]; nlinarith [hbefore]
    have hmid (i : ℕ) (hi : i < j) : (2:ℝ)^i*r ≤ ρ := by
      have hin : i ≤ n := Nat.le_of_lt_succ (by simpa only [j] using hi)
      exact (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) hin) hr.le).trans hbefore
    have hiter (m : ℕ) (hm : m ≤ j) : f r ≤ κ^m*f ((2:ℝ)^m*r) := by
      induction m with
      | zero => simp
      | succ m ih =>
        have him : m < j := lt_of_lt_of_le (Nat.lt_succ_self m) hm
        have hp := hstep ((2:ℝ)^m*r) (mul_pos (pow_pos (by norm_num) _) hr) (hmid m him)
        calc
          _ ≤ κ^m*f ((2:ℝ)^m*r) := ih (Nat.le_trans (Nat.le_succ m) hm)
          _ ≤ κ^m*(κ*f (2*((2:ℝ)^m*r))) := mul_le_mul_of_nonneg_left hp (pow_nonneg hκ.le _)
          _ = _ := by simp only [pow_succ,mul_assoc,mul_left_comm,mul_comm]
    have hdiv : ((2:ℝ)^j)⁻¹ ≤ r/ρ := by
      rw [inv_eq_one_div]
      apply (div_le_div_iff₀ (pow_pos (by norm_num : (0:ℝ)<2) _) hρ).mpr
      nlinarith [hfinalLo]
    have hkeq : κ^j = (((2:ℝ)^j)⁻¹)^k := by
      dsimp only [κ]
      conv_lhs => rw [← Real.rpow_natCast,← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2)]
      conv_rhs => rw [← Real.rpow_neg_one,← Real.rpow_natCast,← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2),← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2)]
      congr 1
      ring
    have hkpow : κ^j ≤ (r/ρ)^k := by
      rw [hkeq]
      exact Real.rpow_le_rpow (inv_nonneg.mpr (pow_nonneg (by norm_num) _)) hdiv hk
    calc
      f r ≤ κ^j*f ((2:ℝ)^j*r) := hiter j le_rfl
      _ ≤ κ^j*f 1 := mul_le_mul_of_nonneg_left
        (hmono ⟨(mul_pos (pow_pos (by norm_num) _) hr).le,by linarith [hfinalHi]⟩ ⟨by norm_num,le_rfl⟩ (by linarith [hfinalHi])) (pow_nonneg hκ.le _)
      _ ≤ (r/ρ)^k*(f 1+1) := by
        have hh := mul_le_mul_of_nonneg_right hkpow hf1
        nlinarith [Real.rpow_nonneg (div_nonneg hr.le hρ.le) k]
      _ = _ := by dsimp only [C]; rw [div_eq_inv_mul,Real.mul_rpow (inv_nonneg.mpr hρ.le) hr.le]; ring
end ProjectKoios.Asymptotics

/-!
## B. Proof schematic

```mermaid
flowchart TD
  input["Monotone profile on 0 to 1<br/>nonnegative terminal value<br/>every positive uniform doubling coefficient"]
  choose["Fix real k at least zero<br/>coefficient 2 to minus k<br/>choose rho before tested radius"]
  scale["Native finite near-power choice<br/>all intermediate scales at most rho<br/>final scale between rho and 2 rho"]
  iterate["Finite natural induction only<br/>coefficient to power j controls last mass"]
  extend["Bound last mass by f at 1<br/>real-power comparison; remaining radii by monotonicity"]
  result["ANALYSIS-DYADIC-LEM-001<br/>positive constant before every 0 less r at most 1<br/>all real nonnegative orders; zero and dyadic endpoints"]
  input --> choose
  choose --> scale
  scale --> iterate
  iterate --> extend
  extend --> result
```
-/

/-!
## C. Guarded half-to-unit radius extension

The following two supporting real-profile statements concern upper bounds, not absolute-value
vanishing of arbitrary signed profiles. Their mass consumers separately prove actual outer
integrability and boundedness. Complete derivations:
`ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex`; `AUD-SRC-054`.
-/

namespace ProjectKoios.Asymptotics

/--
A guarded bounded real profile transfers every nonnegative real-order upper bound from half to unit radius.

Project Koios declaration ID: `ANALYSIS-ASYMPTOTIC-LEM-001`.

The uniform upper bound has an explicit nonnegative constant. The enlarged positive constant
precedes all tested radii, including the unit endpoint and order zero. No sign of the profile,
measure, PDE or global integrability is asserted. Complete proof:
`ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex`; `AUD-SRC-054`.
-/
lemma exists_rpow_bound_on_unit_of_on_half {f : ℝ → ℝ} {B : ℝ} (hB : 0 ≤ B)
    (hb : ∀ r : ℝ, 0 < r → r ≤ 1 → f r ≤ B)
    (hhalf : ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧
      ∀ r : ℝ, 0 < r → r ≤ 1/2 → f r ≤ C*r^k) :
    ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧
      ∀ r : ℝ, 0 < r → r ≤ 1 → f r ≤ C*r^k := by
  intro k hk
  obtain ⟨C,hC,h⟩ := hhalf k hk
  refine ⟨C+B*(2:ℝ)^k+1,by positivity,?_⟩
  intro r hr hr1
  by_cases hr2 : r ≤ 1/2
  · exact (h r hr hr2).trans (mul_le_mul_of_nonneg_right
      (by nlinarith [mul_nonneg hB (Real.rpow_nonneg (by norm_num : (0:ℝ) ≤ 2) k)] :
        C ≤ C+B*(2:ℝ)^k+1) (Real.rpow_nonneg hr.le _))
  · have hrr : (1:ℝ) ≤ 2*r := by linarith
    have hp : 1 ≤ (2:ℝ)^k*r^k := by
      rw [← Real.mul_rpow (by norm_num : (0:ℝ) ≤ 2) hr.le]
      simpa only [Real.one_rpow] using
        Real.rpow_le_rpow (by norm_num : (0:ℝ) ≤ 1) hrr hk
    have hbpow : B ≤ B*((2:ℝ)^k*r^k) := by nlinarith
    calc
      f r ≤ B := hb r hr hr1
      _ ≤ _ := by
        nlinarith [mul_nonneg hC.le (Real.rpow_nonneg hr.le k),Real.rpow_nonneg hr.le k]

/-! ## D. Real-order upper bounds from Young interpolation -/

/--
A free-Young-parameter profile inequality transfers all nonnegative real upper decay orders.

Project Koios declaration ID: `ANALYSIS-ASYMPTOTIC-LEM-002`.

The fixed error coefficients are nonnegative. For desired order k, input order 2k+4 and the
positive parameter r^(-(k+4)) give the bound by exact guarded real-power algebra. The conclusion
is an upper bound for a real profile, not absolute-value vanishing without further sign data.
Complete proof: `ANALYSIS-NORM-LEM-001-h2-localization-estimates.tex`; `AUD-SRC-054`.
-/
lemma exists_rpow_bound_of_young_interpolation {f g : ℝ → ℝ} {A B : ℝ}
    (hA : 0 ≤ A) (hB : 0 ≤ B)
    (hflat : ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧
      ∀ r : ℝ, 0 < r → r ≤ 1 → f r ≤ C*r^k)
    (hb : ∀ r : ℝ, 0 < r → r ≤ 1/2 → ∀ α : ℝ, 0 < α →
      g r ≤ α*f (2*r)+A*α⁻¹*(r⁻¹)^4+B*(r⁻¹)^2*f (2*r)) :
    ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧
      ∀ r : ℝ, 0 < r → r ≤ 1/2 → g r ≤ C*r^k := by
  intro k hk
  obtain ⟨Cψ,hD,hdec⟩ := hflat (2*k+4) (by linarith)
  let C : ℝ := Cψ*(2:ℝ)^(2*k+4)+A+B*Cψ*(2:ℝ)^(2*k+4)+1
  refine ⟨C,by dsimp [C]; positivity,?_⟩
  intro r hr hr2
  let α : ℝ := r^(-(k+4))
  have hα : 0 < α := Real.rpow_pos_of_pos hr _
  have hαi : α⁻¹ = r^(k+4) := by dsimp [α]; rw [Real.rpow_neg hr.le,inv_inv]
  have hpowa : α*(2*r)^(2*k+4) = (2:ℝ)^(2*k+4)*r^k := by
    dsimp [α]
    rw [Real.mul_rpow (by norm_num : (0:ℝ) ≤ 2) hr.le]
    have he : 2*k+4 = k+(k+4) := by ring
    rw [he,Real.rpow_add hr,Real.rpow_neg hr.le]
    field_simp [(Real.rpow_pos_of_pos hr (k+4)).ne']
  have hpowd : α⁻¹*(r⁻¹)^4 = r^k := by
    rw [hαi,Real.rpow_add hr,Real.rpow_ofNat]
    field_simp [hr.ne']
  have hpowg : (r⁻¹)^2*(2*r)^(2*k+4) = (2:ℝ)^(2*k+4)*r^(2*k+2) := by
    rw [Real.mul_rpow (by norm_num : (0:ℝ) ≤ 2) hr.le]
    have he : 2*k+4 = (2*k+2)+2 := by ring
    rw [he,Real.rpow_add hr,Real.rpow_two]
    field_simp [hr.ne']
  have hpowle : r^(2*k+2) ≤ r^k :=
    Real.rpow_le_rpow_of_exponent_ge hr (by linarith) (by linarith)
  calc
    _ ≤ α*f (2*r)+A*α⁻¹*(r⁻¹)^4+B*(r⁻¹)^2*f (2*r) := hb r hr hr2 α hα
    _ ≤ α*(Cψ*(2*r)^(2*k+4))+A*α⁻¹*(r⁻¹)^4+
        B*(r⁻¹)^2*(Cψ*(2*r)^(2*k+4)) := by
      gcongr
      · exact hdec (2*r) (by positivity) (by linarith)
      · exact hdec (2*r) (by positivity) (by linarith)
    _ = Cψ*(2:ℝ)^(2*k+4)*r^k+A*r^k+B*Cψ*(2:ℝ)^(2*k+4)*r^(2*k+2) := by
      calc
        _ = Cψ*(α*(2*r)^(2*k+4))+A*(α⁻¹*(r⁻¹)^4)+
            B*Cψ*((r⁻¹)^2*(2*r)^(2*k+4)) := by ring
        _ = _ := by rw [hpowa,hpowd,hpowg]; ring
    _ ≤ Cψ*(2:ℝ)^(2*k+4)*r^k+A*r^k+B*Cψ*(2:ℝ)^(2*k+4)*r^k :=
      add_le_add le_rfl (mul_le_mul_of_nonneg_left hpowle
        (show 0 ≤ B*Cψ*(2:ℝ)^(2*k+4) by positivity))
    _ ≤ C*r^k := by dsimp [C]; nlinarith only [Real.rpow_nonneg hr.le k]

end ProjectKoios.Asymptotics

/-!
## E. Interpolation proof schematic

```mermaid
flowchart TD
    flat["Original real profile: every nonnegative real upper decay order"]
    parameter["ASYMPTOTIC002: input order 2k+4; positive parameter r to minus k minus 4"]
    powers["Exact native real-power products; r at most one compares exponents"]
    half["Positive constant before every tested radius at most one half"]
    guard["Actual uniform unit-radius upper bound"]
    unit["ASYMPTOTIC001: enlarge constant; include unit and order-zero endpoints"]
    flat --> parameter --> powers --> half --> unit
    guard --> unit
```
-/
