/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.DensityFunctionalTheory.KohnSham.ContinuumDensity
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.ParametricIntegral

/-!
# The local-density equations of Kohn and Sham

Concrete Hartree and local exchange-correlation expressions follow the 1965 paper's Section II.A.

## i. Overview

The density profile is on Physlib `Space 3`, in the Hartree atomic-unit convention displayed in
Kohn--Sham (1965), equations (2.1)--(2.10). The Coulomb kernel, Hartree potential, local energy,
chemical potential, and effective potential are explicit. The local approximation (2.3) is not
identified with the exact exchange-correlation remainder of `FunctionalDecomposition.lean`.

Real integrals and `deriv` are total in Lean. Analytic uses must provide the stated integrability
and differentiability conditions; writing an integral is not a finiteness proof. The inverse-norm
kernel is zero at coincidence by Lean's inverse convention, without a pointwise singular-value
claim. Almost-everywhere congruence makes the potential construction representative-safe.

## ii. Key results

- `ldaChemicalPotential_eq`: the derivative in (2.7) is `ε(n) + n ε'(n)`.
- `integral_densityVariation_eq`: zero-integral directions preserve particle number, as in (2.4).
- `hasDerivAt_ldaExchangeCorrelationEnergy`: the local functional's directional derivative is
  the integral against `μxc`, under explicit neighborhood, measurability, and domination hypotheses.
- `hartreePotential_congr_ae`, `ldaEffectivePotential_congr_ae`: profile changes on null sets do
  not change the operator-relevant potential.
- `ldaTotalEnergy_eq_eigenvalueSum`: (2.10) follows from an explicit spectral band-sum identity;
  that identity, orbital existence, and self-consistent convergence are not assumed proved here.

## iii. Table of contents

- A. Local exchange-correlation energy and derivative
- B. Coulomb and effective potentials
- C. Total energy and double-counting correction
- D. Proof schematic

## iv. References

- W. Kohn and L. J. Sham, Physical Review 140, A1133--A1138 (1965),
  DOI `10.1103/PhysRev.140.A1133`, Section II.A: (2.3), (2.6), (2.7), (2.10).
  The inspected scan and exact source identity are recorded in `AUD-SRC-030`.
- Mathlib at the pinned revision: ordinary real differentiation and Lebesgue integral congruence.

## D. Proof schematic

```mermaid
flowchart TD
    inputs["Supplied real density, external field, εxc<br/>Hartree atomic coordinates"]
    mu["DFT-KS-LDA-LEM-002<br/>μxc = εxc + n εxc'<br/>requires differentiability at n"]
    potential["DFT-KS-LDA-DEF-004/008<br/>Hartree + external + local μxc<br/>a.e. congruence; finiteness not inferred"]
    variation["DFT-KS-LDA-LEM-007/008<br/>Local derivative: differentiability along path,<br/>measurability and integrable domination<br/>Mass preservation: integrable zero-mass direction"]
    energy["DFT-KS-LDA-LEM-006<br/>Conditional double-counting identity<br/>Requires spectral band balance<br/>and integrable local subtraction terms"]
    inputs --> mu
    inputs --> potential
    mu --> variation
    potential --> energy
```
-/

@[expose] public section

namespace ProjectKoios.DensityFunctionalTheory.KohnSham

open MeasureTheory

noncomputable section

/-! ## A. Local exchange-correlation energy and derivative -/

/-- Local energy density in (2.3). Project Koios ID: `DFT-KS-LDA-DEF-001`. -/
def ldaEnergyDensity (εxc : ℝ → ℝ) (n : ℝ) : ℝ := n * εxc n

/-- Chemical potential in (2.7), with ordinary differentiability required in its calculus lemma.
Project Koios ID: `DFT-KS-LDA-DEF-002`. -/
def ldaChemicalPotential (εxc : ℝ → ℝ) (n : ℝ) : ℝ := deriv (ldaEnergyDensity εxc) n

/-- Product-rule derivative of the local energy density.
Project Koios ID: `DFT-KS-LDA-LEM-001`. -/
lemma hasDerivAt_ldaEnergyDensity {εxc : ℝ → ℝ} {n : ℝ}
    (hε : DifferentiableAt ℝ εxc n) :
    HasDerivAt (ldaEnergyDensity εxc) (εxc n + n * deriv εxc n) n := by
  unfold ldaEnergyDensity
  convert (hasDerivAt_id n).mul hε.hasDerivAt using 1
  · rfl
  · simp only [one_mul, id_eq]

/-- The explicit local contribution to the effective potential, not an exact general XC derivative.
Project Koios ID: `DFT-KS-LDA-LEM-002`. -/
lemma ldaChemicalPotential_eq {εxc : ℝ → ℝ} {n : ℝ}
    (hε : DifferentiableAt ℝ εxc n) :
    ldaChemicalPotential εxc n = εxc n + n * deriv εxc n :=
  (hasDerivAt_ldaEnergyDensity hε).deriv

/-! ## B. Coulomb and effective potentials -/

/-- Atomic-unit inverse-distance kernel. Project Koios ID: `DFT-KS-LDA-DEF-003`. -/
def coulombKernel (r r' : Space 3) : ℝ := ‖r - r'‖⁻¹

/-- Hartree potential in (2.6). Integrability is not inferred from this definition.
Project Koios ID: `DFT-KS-LDA-DEF-004`. -/
def hartreePotential (density : Space 3 → ℝ) (r : Space 3) : ℝ :=
  ∫ r', density r' * coulombKernel r r'

/-- Local approximation (2.3), kept distinct from the exact remainder definition.
Project Koios ID: `DFT-KS-LDA-DEF-005`. -/
def ldaExchangeCorrelationEnergy (εxc : ℝ → ℝ) (density : Space 3 → ℝ) : ℝ :=
  ∫ r, ldaEnergyDensity εxc (density r)

/-- Classical Coulomb energy with the paper's one-half factor.
Project Koios ID: `DFT-KS-LDA-DEF-006`. -/
def hartreeEnergy (density : Space 3 → ℝ) : ℝ :=
  (1 / 2 : ℝ) * ∫ r, density r * hartreePotential density r

/-- The potential `φ` in (2.6). Project Koios ID: `DFT-KS-LDA-DEF-007`. -/
def electrostaticPotential (external density : Space 3 → ℝ) (r : Space 3) : ℝ :=
  external r + hartreePotential density r

/-- Effective local potential in the one-particle equation (2.8).
Project Koios ID: `DFT-KS-LDA-DEF-008`. -/
def ldaEffectivePotential (external : Space 3 → ℝ) (εxc : ℝ → ℝ)
    (density : Space 3 → ℝ) (r : Space 3) : ℝ :=
  electrostaticPotential external density r + ldaChemicalPotential εxc (density r)

/-- Hartree potentials agree for a.e.-equal input profiles, including the totalized-integral cases.
Project Koios ID: `DFT-KS-LDA-LEM-003`. -/
lemma hartreePotential_congr_ae {density₁ density₂ : Space 3 → ℝ}
    (h : density₁ =ᵐ[volume] density₂) : hartreePotential density₁ = hartreePotential density₂ := by
  funext r
  apply integral_congr_ae
  filter_upwards [h] with r' hr'
  simp only [hr']

/-- Effective potentials agree a.e.; local profile evaluation is not asserted pointwise invariant.
Project Koios ID: `DFT-KS-LDA-LEM-004`. -/
lemma ldaEffectivePotential_congr_ae (external : Space 3 → ℝ) (εxc : ℝ → ℝ)
    {density₁ density₂ : Space 3 → ℝ} (h : density₁ =ᵐ[volume] density₂) :
    ldaEffectivePotential external εxc density₁ =ᵐ[volume]
      ldaEffectivePotential external εxc density₂ := by
  have hH := hartreePotential_congr_ae h
  filter_upwards [h] with r hr
  simp only [ldaEffectivePotential, electrostaticPotential, hH, hr]

/-- The three terms of the source's local effective potential.
Project Koios ID: `DFT-KS-LDA-LEM-005`. -/
lemma ldaEffectivePotential_eq (external : Space 3 → ℝ) (εxc : ℝ → ℝ)
    (density : Space 3 → ℝ) (r : Space 3) :
    ldaEffectivePotential external εxc density r = external r +
      (∫ r', density r' * coulombKernel r r') + ldaChemicalPotential εxc (density r) := rfl

/-- The source's zero-integral density direction preserves total particle number along its
linear path. Nonnegativity along the path is a separate admissibility requirement.
Project Koios ID: `DFT-KS-LDA-LEM-008`. -/
lemma integral_densityVariation_eq (density direction : Space 3 → ℝ)
    (hρ : Integrable density) (hη : Integrable direction) (hzero : (∫ r, direction r) = 0)
    (t : ℝ) : (∫ r, density r + t * direction r) = ∫ r, density r := by
  rw [integral_add hρ (hη.const_mul t), integral_const_mul, hzero, mul_zero, add_zero]

/-- Local XC directional derivative under the precise hypotheses of Mathlib's dominated
parametric-integral theorem. This is a derivative along a density path, not a general Fréchet
differentiability theorem on `L¹` or a variational derivative of the noninteracting kinetic energy.
Project Koios ID: `DFT-KS-LDA-LEM-007`. -/
lemma hasDerivAt_ldaExchangeCorrelationEnergy (εxc : ℝ → ℝ)
    (density direction bound : Space 3 → ℝ) (s : Set ℝ)
    (hs : s ∈ nhds (0 : ℝ))
    (hmeas : ∀ᶠ t in nhds (0 : ℝ), AEStronglyMeasurable
      (fun r => ldaEnergyDensity εxc (density r + t * direction r)) volume)
    (hint : Integrable (fun r => ldaEnergyDensity εxc (density r)))
    (hμmeas : AEStronglyMeasurable
      (fun r => ldaChemicalPotential εxc (density r) * direction r) volume)
    (hbound : ∀ᵐ r, ∀ t ∈ s,
      ‖ldaChemicalPotential εxc (density r + t * direction r) * direction r‖ ≤ bound r)
    (hb : Integrable bound)
    (hε : ∀ᵐ r, ∀ t ∈ s, DifferentiableAt ℝ εxc (density r + t * direction r)) :
    Integrable (fun r => ldaChemicalPotential εxc (density r) * direction r) ∧
      HasDerivAt (fun t => ldaExchangeCorrelationEnergy εxc
        (fun r => density r + t * direction r))
        (∫ r, ldaChemicalPotential εxc (density r) * direction r) 0 := by
  have hdiff : ∀ᵐ r, ∀ t ∈ s,
      HasDerivAt (fun t => ldaEnergyDensity εxc (density r + t * direction r))
        (ldaChemicalPotential εxc (density r + t * direction r) * direction r) t := by
    filter_upwards [hε] with r hr
    intro t ht
    have hp : HasDerivAt (fun t : ℝ => density r + t * direction r) (direction r) t := by
      simpa using ((hasDerivAt_id t).mul_const (direction r)).const_add (density r)
    have hc := (hasDerivAt_ldaEnergyDensity (hr t ht)).comp t hp
    convert hc using 1
    · rfl
    · rw [ldaChemicalPotential_eq (hr t ht)]
  simpa only [zero_mul, add_zero, ldaExchangeCorrelationEnergy] using
    (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume)
      (F := fun t r => ldaEnergyDensity εxc (density r + t * direction r))
      (F' := fun t r => ldaChemicalPotential εxc (density r + t * direction r) * direction r)
      hs hmeas (by simpa only [zero_mul, add_zero] using hint)
      (by simpa only [zero_mul, add_zero] using hμmeas) hbound hb hdiff)

/-! ## C. Total energy and double-counting correction -/

/-- Energy (2.1) with the local choice (2.3); the noninteracting kinetic value is supplied.
Project Koios ID: `DFT-KS-LDA-DEF-009`. -/
def ldaTotalEnergy (kinetic : ℝ) (external : Space 3 → ℝ) (εxc : ℝ → ℝ)
    (density : Space 3 → ℝ) : ℝ :=
  kinetic + (∫ r, external r * density r) + hartreeEnergy density +
    ldaExchangeCorrelationEnergy εxc density

/-- The local correction integral in (2.10).
Project Koios ID: `DFT-KS-LDA-DEF-010`. -/
def ldaDoubleCountingCorrection (εxc : ℝ → ℝ) (density : Space 3 → ℝ) : ℝ :=
  ∫ r, density r * (εxc (density r) - ldaChemicalPotential εxc (density r))

/-- Conditional energy formula (2.10). The spectral band-sum identity is an explicit input, not
an asserted consequence of writing down the KS equations or of numerical solver output.
Project Koios ID: `DFT-KS-LDA-LEM-006`. -/
lemma ldaTotalEnergy_eq_eigenvalueSum (kinetic bandSum : ℝ) (external : Space 3 → ℝ)
    (εxc : ℝ → ℝ) (density : Space 3 → ℝ)
    (hε : Integrable (fun r => density r * εxc (density r)))
    (hμ : Integrable (fun r => density r * ldaChemicalPotential εxc (density r)))
    (hband : bandSum = kinetic + (∫ r, external r * density r) +
      2 * hartreeEnergy density + ∫ r, density r * ldaChemicalPotential εxc (density r)) :
    ldaTotalEnergy kinetic external εxc density =
      bandSum - hartreeEnergy density + ldaDoubleCountingCorrection εxc density := by
  rw [hband]
  simp only [ldaTotalEnergy, ldaExchangeCorrelationEnergy, ldaEnergyDensity,
    ldaDoubleCountingCorrection, mul_sub]
  rw [integral_sub hε hμ]
  ring

end
end ProjectKoios.DensityFunctionalTheory.KohnSham
