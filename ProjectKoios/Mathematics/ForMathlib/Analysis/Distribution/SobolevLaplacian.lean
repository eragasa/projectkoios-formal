/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.Distribution.Sobolev
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.TemperedLocalization

/-!
# Global H² regularity from the weak Laplacian

An L² distribution has global H² regularity exactly when its distributional Laplacian is in L².

## i. Overview

This source-neutral extension uses Mathlib's existing tempered distributions, L² classes and
Bessel-potential Sobolev predicate. The key identity is `J² u = u - (2π)⁻² Δu`: the factor `2π`
is necessary for Mathlib's Fourier convention. The converse follows by exhibiting this linear
combination as an actual L² class. The forward direction reuses `MemSobolev.laplacian` and
`MemSobolev.mono`, rather than implementing those library results again.

The domain is a finite-dimensional real inner-product space with Lebesgue volume. The codomain
is a complete complex inner-product space. No positive-dimension assumption is needed. The
localization result permits a nonsmooth H² input and a Schwartz multiplier; it uses the weak
product rule and the boundedness of the multiplier's Schwartz derivatives. In particular smooth
compactly supported multipliers are admitted through the existing Schwartz construction.

Promotion target: Mathlib `Analysis/Distribution/Sobolev.lean`, in namespace
`TemperedDistribution`. The local staging path mirrors Physlib's `Mathematics/ForMathlib` space.
Its only local dependency is in that same staging space; the Physlib-carrier consumer stays
outside it. Removing `ProjectKoios` recovers the intended upstream semantic namespace.
An upstream toolchain port, contribution submission and acceptance are not asserted.

These are global regularity and localization facts. They do not construct a local Sobolev carrier,
prove a Caccioppoli or fractional Sobolev estimate, select a self-adjoint Laplacian, or prove unique
continuation. The companion for `ANALYSIS-SOBOLEV-LEM-004` contains the complete characterization
argument and explains the localization calculation separately.

## ii. Key results

- `besselPotential_two_apply`: the exact Bessel/Laplacian identity.
- `memSobolev_two_of_laplacian`: the missing converse from two order-zero memberships.
- `memSobolev_two_iff_exists_laplacian`: characterization on the adopted L² carrier.
- `memSobolev_two_smulLeftCLM_schwartz`: Schwartz localization preserves global H².

## iii. Table of contents

- A. Bessel identity and regularity characterization
- B. Nonsmooth Sobolev localization
- C. Proof schematic

## iv. References

- Pinned Mathlib `Analysis/Distribution/Sobolev.lean`, `besselPotential`, `MemSobolev`,
  `memSobolev_zero_iff`, `MemSobolev.laplacian` and `MemSobolev.mono`.
- Pinned Mathlib `Analysis/Distribution/FourierMultiplier.lean`,
  `TemperedDistribution.laplacian_eq_fourierMultiplierCLM`; the symbol is `−(2π)²‖ξ‖²`.
- `TemperedLocalization.lean`: distributional product rules for nonsmooth inputs.
- `AUD-SRC-037`: internal derivation from pinned APIs, not a Garrigue or Pauli–Fierz theorem.

## A. Bessel identity and regularity characterization
-/

@[expose] public section

open MeasureTheory TemperedDistribution FourierTransform
open scoped SchwartzMap Laplacian LineDeriv

namespace ProjectKoios.TemperedDistribution

variable {E F : Type*}
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F]

/--
The order-two Bessel potential equals the identity minus the Fourier-normalized Laplacian.

Project Koios declaration ID: `ANALYSIS-SOBOLEV-LEM-001`.

The coefficient is the complex coercion of the reciprocal of `(2π)²`. No regularity or L²
membership of the tempered distribution is required, and the codomain need not be complete.
-/
lemma besselPotential_two_apply (u : 𝓢'(E, F)) :
    besselPotential E F 2 u = u - (((2 * Real.pi) ^ 2)⁻¹ : ℂ) • Δ u := by
  have hs : (fun x : E => (((1 + ‖x‖ ^ 2) ^ ((2 : ℝ) / 2) : ℝ) : ℂ)) =
      (fun _ : E => (1 : ℂ)) + (fun x : E => ((‖x‖ ^ 2 : ℝ) : ℂ)) := by
    ext x
    norm_num
  rw [besselPotential, hs, fourierMultiplierCLM_apply,
    _root_.TemperedDistribution.smulLeftCLM_add (by fun_prop) (by fun_prop)]
  simp only [add_apply, _root_.TemperedDistribution.smulLeftCLM_const, one_smul]
  rw [_root_.TemperedDistribution.laplacian_eq_fourierMultiplierCLM]
  simp only [smul_smul, sub_eq_add_neg, ← Complex.coe_smul]
  simp [fourierMultiplierCLM_apply]

variable [CompleteSpace F]

/--
An L²-representable distribution with L²-representable weak Laplacian belongs to global H².

Project Koios declaration ID: `ANALYSIS-SOBOLEV-LEM-002`.

Order-zero Sobolev membership means actual L² representability by the existing library predicate.
Both memberships are needed; a distribution with zero Laplacian need not itself be in L².
-/
lemma memSobolev_two_of_laplacian {u : 𝓢'(E, F)}
    (hu : MemSobolev 0 2 u) (hΔu : MemSobolev 0 2 (Δ u)) : MemSobolev 2 2 u := by
  have h : MemSobolev 0 2 (besselPotential E F 2 u) := by
    rw [besselPotential_two_apply]
    exact hu.sub (hΔu.smul _)
  simpa only [memSobolev_besselPotential_iff, add_zero] using h

/--
Global order-two Sobolev membership is equivalent to order-zero membership of the distribution
and its Laplacian.

Project Koios declaration ID: `ANALYSIS-SOBOLEV-LEM-003`.

The forward implication is the adopted Mathlib derivative/order monotonicity result. The converse
uses the explicit Bessel identity, not an assumed elliptic-regularity theorem.
-/
lemma memSobolev_two_iff {u : 𝓢'(E, F)} :
    MemSobolev 2 2 u ↔ MemSobolev 0 2 u ∧ MemSobolev 0 2 (Δ u) := by
  constructor
  · intro h
    exact ⟨h.mono (by norm_num), by simpa using h.laplacian⟩
  · rintro ⟨hu, hΔu⟩
    exact memSobolev_two_of_laplacian hu hΔu

/--
An adopted L² class is in global H² exactly when its weak Laplacian has an L² representative.

Project Koios declaration ID: `ANALYSIS-SOBOLEV-LEM-004`.

## Scope

The left side concerns the class's injective tempered-distribution image; the right side supplies
an actual L² class representing its distributional Laplacian. It is not a statement about the
pointwise second derivative of an arbitrarily chosen representative, nor a physical Hamiltonian
or local regularity theorem. The zero-dimensional domain is included. Full proof:
`proofs/Mathematics/ForMathlib/Analysis/Distribution/ANALYSIS-SOBOLEV-LEM-004-h2-laplacian-characterization.tex`.
-/
lemma memSobolev_two_iff_exists_laplacian (u : Lp F 2 (volume : Measure E)) :
    MemSobolev 2 2 (u : 𝓢'(E, F)) ↔
      ∃ v : Lp F 2 (volume : Measure E), Δ (u : 𝓢'(E, F)) = v := by
  rw [memSobolev_two_iff, memSobolev_zero_iff, memSobolev_zero_iff]
  exact and_iff_right ⟨u, rfl⟩

/-!
## B. Nonsmooth Sobolev localization
-/

/--
Multiplication by a Schwartz function preserves order-zero Sobolev membership.

Project Koios declaration ID: `ANALYSIS-SOBOLEV-LEM-005`.

The proof uses the actual L∞-by-L² product and its existing distributional embedding identity.
No boundedness of the distribution itself is assumed.
-/
lemma memSobolev_zero_smulLeftCLM_schwartz (g : 𝓢(E, ℂ)) {u : 𝓢'(E, F)}
    (hu : MemSobolev 0 2 u) :
    MemSobolev 0 2 (_root_.TemperedDistribution.smulLeftCLM F g u) := by
  obtain ⟨v, rfl⟩ := memSobolev_zero_iff.mp hu
  apply memSobolev_zero_iff.mpr
  exact ⟨(g.memLp_top volume).toLp g • v,
    (Lp.toTemperedDistribution_smul_eq g.hasTemperateGrowth (g.memLp_top volume) v).symm⟩

/--
Schwartz localization preserves global H² even when the input is not classically smooth.

Project Koios declaration ID: `ANALYSIS-SOBOLEV-LEM-006`.

The multiplier and its first and second derivatives are bounded because they are Schwartz.
The weak product expansion and L² representability of the input derivatives establish the H²
conclusion. This is not yet an equivalence with a source-defined local H² predicate, a scaled
cutoff estimate or a statement about a singular potential multiplying the wavefunction.
-/
lemma memSobolev_two_smulLeftCLM_schwartz (g : 𝓢(E, ℂ)) {u : 𝓢'(E, F)}
    (hu : MemSobolev 2 2 u) :
    MemSobolev 2 2 (_root_.TemperedDistribution.smulLeftCLM F g u) := by
  have hu0 : MemSobolev 0 2 u := hu.mono (by norm_num)
  have hΔu : MemSobolev 0 2 (Δ u) := by simpa using hu.laplacian
  apply memSobolev_two_of_laplacian (memSobolev_zero_smulLeftCLM_schwartz g hu0)
  rw [laplacian_smulLeftCLM_schwartz (stdOrthonormalBasis ℝ E)]
  have hcross : MemSobolev 0 2
      (∑ i, _root_.TemperedDistribution.smulLeftCLM F
        (∂_{(stdOrthonormalBasis ℝ E) i} g : 𝓢(E, ℂ))
        (∂_{(stdOrthonormalBasis ℝ E) i} u)) := by
    classical
    apply Finset.sum_induction
    · intro a b ha hb
      exact ha.add hb
    · exact memSobolev_fun_zero E F 0 2
    · intro i _
      apply memSobolev_zero_smulLeftCLM_schwartz
      have hi := _root_.TemperedDistribution.MemSobolev.lineDerivOp
        (s := 2) (m := (stdOrthonormalBasis ℝ E) i) hu
      exact hi.mono (by norm_num)
  exact ((memSobolev_zero_smulLeftCLM_schwartz g hΔu).add (hcross.smul (2 : ℂ))).add
    (memSobolev_zero_smulLeftCLM_schwartz (Δ g) hu0)

/-!
## C. Proof schematic

```mermaid
flowchart TD
    symbols["Pinned Fourier symbols<br/>J2 = I - (2 pi)^-2 Delta"]
    identity["ANALYSIS-SOBOLEV-LEM-001<br/>exact Bessel identity"]
    converse["ANALYSIS-SOBOLEV-LEM-002<br/>L2 input and weak Laplacian give H2"]
    forward["Pinned derivative/order lemmas<br/>H2 gives L2 and L2 Laplacian"]
    characterization["ANALYSIS-SOBOLEV-LEM-003/004<br/>global H2 characterization"]
    products["Weak product rule<br/>and bounded Schwartz derivatives"]
    localization["ANALYSIS-SOBOLEV-LEM-005/006<br/>L2 and H2 localization"]
    symbols --> identity
    identity --> converse
    converse --> characterization
    forward --> characterization
    converse --> localization
    products --> localization
```
-/

end ProjectKoios.TemperedDistribution
