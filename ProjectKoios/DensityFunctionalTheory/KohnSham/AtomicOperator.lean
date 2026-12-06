/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.DensityFunctionalTheory.KohnSham.LocalDensity
public import ProjectKoios.QuantumMechanics.Operator.Schrodinger
public import Physlib.QuantumMechanics.QuantumSystem.Basic

/-!
# The atomic-unit Kohn--Sham operator of 1965

The paper's local one-particle equation uses Physlib partial operators, not an oscillator model.

## i. Overview

Equation (2.8) has kinetic coefficient `-1/2` and potential `φ + μxc`. We normalize Physlib's
momentum-square operator by `1/(2ℏ²)`, explicitly cancelling its native `-iℏ` momentum convention.
No physical constant is redefined or asserted equal to one. The Hilbert carrier, momentum square,
maximal multiplication operator, intersection domain, and symmetry APIs are all reused upstream.

The fixed-density construction is a Schwartz-core operator, not automatically a self-adjoint
Hamiltonian. With separately supplied essential self-adjointness, Physlib `QuantumSystem.mkESA`
selects exactly its closure. No such analytic condition is established for general KS densities.
The self-consistency predicate couples that selected closure to the existing representative-safe
density of exactly `N` supplied scalar orbitals, as in (2.9), with normalization, orthogonality,
and closure-domain membership explicit. It does not establish existence, lowest-level filling,
energy minimality, a numerical algorithm, or convergence.

## ii. Key results

- `atomicKineticOperator_domain`, `ldaKohnShamOperator_domain`: exact core/intersection domains.
- `atomicMomentumSquare_schwartz`, `atomicKineticExpression_schwartz`: checked cancellation to
  the paper's `-1/2` second-derivative expression.
- `ldaKohnShamOperator_isSymmetric`: measurable real effective potentials give symmetry.
- `ldaKohnShamOperator_congr_ae`: null-set changes in density profiles leave the operator unchanged.
- `ldaKohnShamOperator_apply_schwartz_ae`: actual core action is the source PDE a.e.
- `ldaKohnShamQuantumSystem_hamiltonian`: the conditional package selects exactly the closure.
- `isLdaKohnShamSolution_particleNumber`: a supplied normalized solution has the required integral.

## iii. Table of contents

- A. Atomic kinetic and local effective operators
- B. Symmetry, representatives, and differential expression
- C. The source self-consistency equations
- D. Proof schematic

## iv. References

- Kohn--Sham (1965), DOI `10.1103/PhysRev.140.A1133`, Section II.A (2.6)--(2.9), p. A1134.
- Pinned Physlib `Operators/Momentum.lean`, `Operators/Multiplication.lean` and Schwartz calculus.
- Local symmetry bridge: `ProjectKoios/QuantumMechanics/Operator/Schrodinger.lean`.

## D. Proof schematic

```mermaid
flowchart TD
    momentum["Physlib p = -iℏ∂ on Schwartz space"]
    atomic["DFT-KS-OPERATOR-LEM-006<br/>Normalize p²; obtain -Δ/2"]
    potential["Source φ + μxc from LocalDensity<br/>Coulomb finiteness not derived"]
    core["DFT-KS-OPERATOR-DEF-002<br/>Actual LinearPMap; intersection domain"]
    action["DFT-KS-OPERATOR-LEM-003/008<br/>Real measurable potential: core symmetry<br/>Schwartz function in domain: PDE a.e."]
    selected["DFT-KS-OPERATOR-DEF-003/LEM-009<br/>Requires a separate ESA proof<br/>QuantumSystem.mkESA; exactly the closure"]
    scf["DFT-KS-OPERATOR-DEF-004<br/>If N orthonormal closure-domain orbitals,<br/>eigen-equations and occupied L1 density supplied"]
    number["DFT-KS-OPERATOR-LEM-007<br/>Density integral = N<br/>No existence or convergence inferred"]
    momentum --> atomic
    atomic --> core
    potential --> core
    core --> action
    core --> selected
    selected --> scf
    scf --> number
```
-/

@[expose] public section

namespace ProjectKoios.DensityFunctionalTheory.KohnSham

open _root_.QuantumMechanics _root_.QuantumMechanics.SpaceDHilbertSpace MeasureTheory SchwartzMap
open scoped InnerProductSpace

noncomputable section

/-! ## A. Atomic kinetic and local effective operators -/

/-- Atomic kinetic operator, with Physlib's native momentum scale explicitly cancelled.
Project Koios ID: `DFT-KS-OPERATOR-DEF-001`. -/
def atomicKineticOperator : SpaceDHilbertSpace 3 →ₗ.[ℂ] SpaceDHilbertSpace 3 :=
  ((2 * (Constants.ℏ : ℝ) ^ 2)⁻¹ : ℝ) • momentumSqOperator

/-- Fixed-density local KS operator in (2.8), on the actual intersection domain.
Project Koios ID: `DFT-KS-OPERATOR-DEF-002`. -/
def ldaKohnShamOperator (external : Space 3 → ℝ) (εxc : ℝ → ℝ)
    (density : Space 3 → ℝ) : SpaceDHilbertSpace 3 →ₗ.[ℂ] SpaceDHilbertSpace 3 :=
  atomicKineticOperator + mulOperator volume
    (fun r => (ldaEffectivePotential external εxc density r : ℂ))

/-- The atomic kinetic core is exactly the upstream Schwartz submodule.
Project Koios ID: `DFT-KS-OPERATOR-LEM-001`. -/
lemma atomicKineticOperator_domain : atomicKineticOperator.domain = SchwartzSubmodule 3 := by
  rw [atomicKineticOperator, LinearPMap.smul_domain, momentumSqOperator_domain_eq]

/-- The effective potential does not disappear from the operator domain.
Project Koios ID: `DFT-KS-OPERATOR-LEM-002`. -/
lemma ldaKohnShamOperator_domain (external : Space 3 → ℝ) (εxc : ℝ → ℝ)
    (density : Space 3 → ℝ) :
    (ldaKohnShamOperator external εxc density).domain = SchwartzSubmodule 3 ⊓
      (mulOperator volume (fun r => (ldaEffectivePotential external εxc density r : ℂ))).domain := by
  rw [ldaKohnShamOperator, LinearPMap.add_domain, atomicKineticOperator_domain]

/-! ## B. Symmetry, representatives, and differential expression -/

/-- Real measurable effective potentials give a symmetric operator, not an ESA claim.
Project Koios ID: `DFT-KS-OPERATOR-LEM-003`. -/
lemma ldaKohnShamOperator_isSymmetric (external : Space 3 → ℝ) (εxc : ℝ → ℝ)
    (density : Space 3 → ℝ)
    (hV : AEStronglyMeasurable (ldaEffectivePotential external εxc density) volume) :
    (ldaKohnShamOperator external εxc density).IsSymmetric := by
  have hK : atomicKineticOperator.IsSymmetric :=
    ProjectKoios.QuantumMechanics.momentumSqOperator_isSymmetric.real_smul _
  have hM : IsSelfAdjoint (mulOperator volume
      (fun r => (ldaEffectivePotential external εxc density r : ℂ))) :=
    mulOperator_isSelfAdjoint_ofReal (Complex.continuous_ofReal.comp_aestronglyMeasurable hV)
      (by ext; simp)
  exact hK.add (LinearPMap.IsSelfAdjoint.isSymmetric hM)

/-- Operator construction respects a.e. density equality.
Project Koios ID: `DFT-KS-OPERATOR-LEM-004`. -/
lemma ldaKohnShamOperator_congr_ae (external : Space 3 → ℝ) (εxc : ℝ → ℝ)
    {density₁ density₂ : Space 3 → ℝ} (h : density₁ =ᵐ[volume] density₂) :
    ldaKohnShamOperator external εxc density₁ = ldaKohnShamOperator external εxc density₂ := by
  unfold ldaKohnShamOperator
  congr 1
  apply mulOperator_eq_of_congr_ae
  filter_upwards [ldaEffectivePotential_congr_ae external εxc h] with r hr
  rw [hr]

/-- Two upstream Schwartz momentum actions give the coordinate second derivative with factor
`-ℏ²`. Project Koios ID: `DFT-KS-OPERATOR-LEM-005`. -/
lemma atomicMomentumSquare_schwartz (i : Fin 3) (f : 𝓢(Space 3, ℂ)) (x : Space 3) :
    momentumCLM i (momentumCLM i f) x =
      -(Constants.ℏ : ℂ) ^ 2 * Space.deriv i (Space.deriv i f) x := by
  let D : 𝓢(Space 3, ℂ) →L[ℂ] 𝓢(Space 3, ℂ) :=
    (SchwartzMap.evalCLM ℂ (Space 3) ℂ (Space.basis i)) ∘L
      (SchwartzMap.fderivCLM ℂ (Space 3) ℂ)
  change ((-Complex.I * Constants.ℏ) • D ((-Complex.I * Constants.ℏ) • D f)) x =
    -(Constants.ℏ : ℂ) ^ 2 * (D (D f)) x
  rw [map_smul, smul_smul]
  have hc : (-Complex.I * (Constants.ℏ : ℂ)) * (-Complex.I * Constants.ℏ) =
      -(Constants.ℏ : ℂ) ^ 2 := by
    calc
      _ = (-Complex.I) ^ 2 * (Constants.ℏ : ℂ) ^ 2 := by ring
      _ = _ := by simp only [neg_sq, Complex.I_sq, neg_one_mul]
  rw [hc]
  rfl

/-- The normalized Schwartz expression has the source's atomic kinetic coefficient `-1/2`.
Project Koios ID: `DFT-KS-OPERATOR-LEM-006`. -/
lemma atomicKineticExpression_schwartz (f : 𝓢(Space 3, ℂ)) (x : Space 3) :
    ((2 * (Constants.ℏ : ℂ) ^ 2)⁻¹) * (∑ i, momentumCLM i (momentumCLM i f) x) =
      -(1 / 2 : ℂ) * ∑ i, Space.deriv i (Space.deriv i f) x := by
  simp_rw [atomicMomentumSquare_schwartz]
  rw [← Finset.mul_sum]
  field_simp [Constants.ℏ_ofReal_ne_zero]

/-- The actual core operator acts by the source PDE on a Schwartz wavefunction in its domain.
The proof specializes an upstream scalar-coefficient identity, not a physical electron-mass value.
Project Koios ID: `DFT-KS-OPERATOR-LEM-008`. -/
lemma ldaKohnShamOperator_apply_schwartz_ae (external : Space 3 → ℝ) (εxc : ℝ → ℝ)
    (density : Space 3 → ℝ) (f : 𝓢(Space 3, ℂ))
    (h : (schwartzEquiv volume f : SpaceDHilbertSpace 3) ∈
      (ldaKohnShamOperator external εxc density).domain) :
    ⇑(ldaKohnShamOperator external εxc density ⟨schwartzEquiv volume f, h⟩) =ᵐ[volume]
      fun x => -(1 / 2 : ℂ) * (∑ i, Space.deriv i (Space.deriv i f) x) +
        (ldaEffectivePotential external εxc density x : ℂ) * f x := by
  -- This auxiliary scalar parameter only reuses the general kinetic-action identity.
  let Q : SpaceDQuantumSystem 3 :=
    ⟨(Constants.ℏ : ℝ) ^ 2, sq_pos_of_pos Constants.ℏ_pos,
      ldaEffectivePotential external εxc density⟩
  have hQ : Q.hamiltonianOperator = ldaKohnShamOperator external εxc density := by
    simp only [SpaceDQuantumSystem.hamiltonianOperator, SpaceDQuantumSystem.kineticOperator,
      SpaceDQuantumSystem.potentialOperator, ldaKohnShamOperator, atomicKineticOperator, Q]
    congr 1
  have hh : (schwartzEquiv volume f : SpaceDHilbertSpace 3) ∈ Q.hamiltonianOperator.domain :=
    hQ.symm ▸ h
  have ha :=
    ProjectKoios.QuantumMechanics.SpaceDQuantumSystem.hamiltonianOperator_apply_schwartz_ae
      (Q := Q) f hh
  have heval : ∀ (T : SpaceDHilbertSpace 3 →ₗ.[ℂ] SpaceDHilbertSpace 3)
      (heq : T = ldaKohnShamOperator external εxc density)
      (hf : (schwartzEquiv volume f : SpaceDHilbertSpace 3) ∈ T.domain),
      T ⟨schwartzEquiv volume f, hf⟩ =
        ldaKohnShamOperator external εxc density ⟨schwartzEquiv volume f, h⟩ := by
    intro T heq hf
    subst T
    rfl
  rw [heval _ hQ hh] at ha
  filter_upwards [ha] with x hx
  rw [hx]
  change (((2 * (Constants.ℏ : ℝ) ^ 2)⁻¹ : ℝ) : ℂ) * _ + _ = _
  rw [Complex.ofReal_inv, Complex.ofReal_mul, Complex.ofReal_pow, Complex.ofReal_ofNat,
    atomicKineticExpression_schwartz]

/-! ## C. The source self-consistency equations -/

/-- Upstream self-adjoint-system package, conditional on an explicit analytic ESA proof.
Project Koios ID: `DFT-KS-OPERATOR-DEF-003`. -/
def ldaKohnShamQuantumSystem (external : Space 3 → ℝ) (εxc : ℝ → ℝ)
    (density : Space 3 → ℝ)
    (hESA : LinearPMap.IsEssentiallySelfAdjoint (ldaKohnShamOperator external εxc density)) :
    QuantumSystem := QuantumSystem.mkESA hESA

/-- No alternative extension is selected: the Hamiltonian is exactly the core's closure.
Project Koios ID: `DFT-KS-OPERATOR-LEM-009`. -/
lemma ldaKohnShamQuantumSystem_hamiltonian (external : Space 3 → ℝ) (εxc : ℝ → ℝ)
    (density : Space 3 → ℝ)
    (hESA : LinearPMap.IsEssentiallySelfAdjoint (ldaKohnShamOperator external εxc density)) :
    (ldaKohnShamQuantumSystem external εxc density hESA).ℋ =
      (ldaKohnShamOperator external εxc density).closure := rfl

/-- Equations (2.8)--(2.9) for supplied scalar orbitals and the selected closure, including explicit
normalization, orthogonality, and domain membership. No existence or ground-state filling is asserted.
Project Koios ID: `DFT-KS-OPERATOR-DEF-004`. -/
def IsLdaKohnShamSolution {N : ℕ} (external : Space 3 → ℝ) (εxc : ℝ → ℝ)
    (density : ContinuumDensity 3)
    (hESA : LinearPMap.IsEssentiallySelfAdjoint (ldaKohnShamOperator external εxc density))
    (orbitals : Fin N → SpaceDHilbertSpace 3) (energies : Fin N → ℝ) : Prop :=
  density = continuumOccupiedDensity orbitals ∧
    (∀ i, ‖orbitals i‖ = 1) ∧
    (∀ i j, i ≠ j → ⟪orbitals i, orbitals j⟫_ℂ = 0) ∧
    ∃ hdom : ∀ i, orbitals i ∈ (ldaKohnShamQuantumSystem external εxc density hESA).ℋ.domain,
      ∀ i, (ldaKohnShamQuantumSystem external εxc density hESA).ℋ ⟨orbitals i, hdom i⟩ =
        (energies i : ℂ) • orbitals i

/-- The source electron count follows for a supplied normalized solution; no spin factor is added.
Project Koios ID: `DFT-KS-OPERATOR-LEM-007`. -/
lemma isLdaKohnShamSolution_particleNumber {N : ℕ} (external : Space 3 → ℝ) (εxc : ℝ → ℝ)
    (density : ContinuumDensity 3)
    (hESA : LinearPMap.IsEssentiallySelfAdjoint (ldaKohnShamOperator external εxc density))
    (orbitals : Fin N → SpaceDHilbertSpace 3) (energies : Fin N → ℝ)
    (h : IsLdaKohnShamSolution external εxc density hESA orbitals energies) :
    L1.integral density = N := by
  rw [h.1, continuumOccupiedDensity_integral_of_normalized orbitals h.2.1]
  simp

end
end ProjectKoios.DensityFunctionalTheory.KohnSham
