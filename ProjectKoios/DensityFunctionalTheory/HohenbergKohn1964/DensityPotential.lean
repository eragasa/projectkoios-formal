/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.DensityFunctionalTheory.Foundations.Variational
public import ProjectKoios.DensityFunctionalTheory.Foundations.SharedEigenstate

/-!
# Density–potential uniqueness by the original HK argument

The first HK contradiction is composed with actual shared-eigenstate cancellation.

## i. Overview

This paper-specific module follows Hohenberg and Kohn's Part I, §1 argument: if the potentials
have no constant shift, their ground states cannot coincide; two strict variational inequalities
at a common density then give a contradiction. It reuses the existing variational core and the
domain-aware shared-state bridge instead of assuming the old model-wide shared-state premise.

The variational data are still supplied by `VariationalDensityModel`. Its state carrier must be
interpreted in a fixed particle sector, with irrelevant phase already identified for a physical
application. The supplied representative map binds states to the adopted Physlib Hilbert space.
The eigenvalue equations use the model's actual total-energy values, not unrelated free energies.
Domain membership, a.e. nonvanishing, positive coordinate count, coordinate transport and separated
potential action are explicit. The conclusion is equality of one-body potentials a.e. modulo a
constant. No concrete Coulomb realization, physical phase quotient, density pairing, nonvanishing
from unique continuation, or pointwise upgrade is constructed here.

## ii. Key results

- `state_eq_of_same_density`: the two-inequality argument also determines the supplied state.
- `potentialShift_of_same_density`: the first HK conclusion with explicit operator bindings,
  proved by the paper's reductio and not by an assumed potential-uniqueness predicate.

## iii. Table of contents

- A. State determination by the two variational inequalities
- B. Potential determination by reductio
- C. Proof schematic

## iv. References

- [HohenbergKohn1964] P. Hohenberg and W. Kohn, “Inhomogeneous Electron Gas,” *Physical Review*
  136, B864–B871 (1964), DOI `10.1103/PhysRev.136.B864`, Part I, §1, B865/PDF2,
  the shared-Schrödinger-state step and equations (5)–(8).
- Complete proof companion:
  `proofs/DensityFunctionalTheory/HohenbergKohn1964/DFT-HK1964-THM-001-density-potential-uniqueness.tex`.

## A. State determination by the two variational inequalities
-/

@[expose] public section

open MeasureTheory Filter
open scoped BigOperators LinearPMap
open ProjectKoios.DensityFunctionalTheory.Foundations

namespace ProjectKoios.DensityFunctionalTheory.HohenbergKohn1964

variable {State Density Potential : Type*}

/--
Equal densities of two strict ground states determine the same supplied state.

Project Koios declaration ID: `DFT-HK1964-LEM-001`.

This is the contrapositive of the checked strict variational contradiction, HK Part I, §1,
equations (6)–(8). It needs no potential-uniqueness premise. Equality is in the supplied state
carrier; normalized raw vectors have not thereby been quotiented by phase.
-/
lemma state_eq_of_same_density {model : VariationalDensityModel State Density Potential}
    {potential₁ potential₂ : Potential} {state₁ state₂ : State}
    (hstate₁ : model.IsStrictGroundState potential₁ state₁)
    (hstate₂ : model.IsStrictGroundState potential₂ state₂)
    (hdensity : model.density state₁ = model.density state₂) : state₁ = state₂ := by
  by_contra hstates
  exact (model.density_ne_of_strictGroundStates hstate₁ hstate₂ hstates) hdensity

/-!
## B. Potential determination by reductio
-/

variable {Position : Type*} [MeasurableSpace Position]
variable {μ : Measure Position} [SigmaFinite μ] [NeZero μ]
variable {d N : ℕ} {ν : Measure (Space d)} {W₁ W₂ : Space d → ℝ}

local notation "H" => _root_.QuantumMechanics.SpaceDHilbertSpace d ν
local notation "M₁" =>
  _root_.QuantumMechanics.SpaceDHilbertSpace.mulOperator ν (fun x => (W₁ x : ℂ))
local notation "M₂" =>
  _root_.QuantumMechanics.SpaceDHilbertSpace.mulOperator ν (fun x => (W₂ x : ℂ))

/--
The density of a strict ground state determines its one-body potential modulo a constant a.e.

Project Koios declaration ID: `DFT-HK1964-THM-001`.

## Mathematical statement

For two strict variational ground states of equal density, suppose their representatives solve
the actual partial sums `T + M(W₁)` and `T + M(W₂)` with eigenvalues equal to their model energies.
The explicit product-coordinate, separated-potential and nonvanishing hypotheses then imply
`∃ c, v₁ = v₂ + c` a.e.

## Assumptions

`hN` and the nonzero sigma-finite measure fix the product-measure step. `hcoordinates` and
`hseparated` bind configuration multiplication to one-body potentials. All operator domains and
eigenvalue equations are supplied. `hnonzero` is a.e. nonvanishing of the first representative,
not a consequence of normalization. Physical fixed-particle/ray/density/energy semantics require
a concrete instance of the supplied model and representative map.

## Source

HK (1964), Part I, §1, B865/PDF2, shared-state argument followed by equations (6)–(8).
The reductio follows that order. The source's potential conclusion is encoded a.e.; the remaining
analytic/physical bindings are not claimed to follow merely from the paper's informal assertion.
-/
theorem potentialShift_of_same_density
    (model : VariationalDensityModel State Density (Position → ℝ)) (wavefunction : State → H)
    (hN : 0 < N) (coordinates : (Fin N → Position) → Space d)
    (hcoordinates : QuasiMeasurePreserving coordinates (Measure.pi (fun _ : Fin N => μ)) ν)
    {v₁ v₂ : Position → ℝ}
    (hseparated : ∀ᵐ x ∂Measure.pi (fun _ : Fin N => μ),
      W₁ (coordinates x) - W₂ (coordinates x) = ∑ i, (v₁ (x i) - v₂ (x i)))
    (T : H →ₗ.[ℂ] H) {state₁ state₂ : State}
    (hstate₁ : model.IsStrictGroundState v₁ state₁)
    (hstate₂ : model.IsStrictGroundState v₂ state₂)
    (hdensity : model.density state₁ = model.density state₂)
    (hT₁ : wavefunction state₁ ∈ T.domain) (hT₂ : wavefunction state₂ ∈ T.domain)
    (hW₁ : wavefunction state₁ ∈ (M₁).domain) (hW₂ : wavefunction state₂ ∈ (M₂).domain)
    (heig₁ : (T + M₁) ⟨wavefunction state₁, ⟨hT₁, hW₁⟩⟩ =
      (model.totalEnergy v₁ state₁ : ℂ) • wavefunction state₁)
    (heig₂ : (T + M₂) ⟨wavefunction state₂, ⟨hT₂, hW₂⟩⟩ =
      (model.totalEnergy v₂ state₂ : ℂ) • wavefunction state₂)
    (hnonzero : ∀ᵐ x ∂ν, wavefunction state₁ x ≠ 0) :
    ∃ c : ℝ, ∀ᵐ x ∂μ, v₁ x = v₂ x + c := by
  by_contra hshift
  have hstates : state₁ ≠ state₂ := by
    intro hs
    subst state₂
    obtain ⟨c, hc, _⟩ := Foundations.exists_ae_potentialShift_of_sharedEigenstate hN
      coordinates hcoordinates hseparated T (wavefunction state₁) hT₁ hW₁ hW₂
      heig₁ heig₂ hnonzero
    exact hshift ⟨c, hc⟩
  exact (model.density_ne_of_strictGroundStates hstate₁ hstate₂ hstates) hdensity

/-!
## C. Proof schematic

```mermaid
flowchart TD
    data["Supplied strict ground states<br/>equal density and operator bindings"]
    reductio["Assume no one-body constant shift"]
    shared["Explicit nonvanishing and domains<br/>DFT-HK-SHARED-LEM-002<br/>a shared state would give a shift"]
    distinct["The two states must differ"]
    inequalities["DFT-VARIATIONAL-THM-001<br/>two strict variational inequalities<br/>HK 6–8 contradiction"]
    result["DFT-HK1964-THM-001<br/>potential shift a.e."]
    data --> reductio --> shared --> distinct --> inequalities --> result
```
-/

end ProjectKoios.DensityFunctionalTheory.HohenbergKohn1964
