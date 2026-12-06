/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.DensityFunctionalTheory.HohenbergKohn1964.DensityPotential
public import Mathlib.Order.Filter.Extr

/-!
# The original HK universal functional and density variational principle

The internal energy of the density's associated ground state defines the HK functional.

## i. Overview

This module follows Part I, §2 of Hohenberg and Kohn (1964). The admissible densities are exactly
those of supplied nondegenerate ground states for some external potential. The two-inequality
argument in §1 determines the associated state uniquely. Its potential-independent internal
energy defines `F[n]`, and the ordinary state variational inequality proves that
`E_v[n] = externalEnergy v n + F[n]` is minimized at the correct density.

This is the paper's ground-state construction, not an infimum over all states with a fixed density.
No constrained-search module is imported. A density with a representing state need not belong to
this smaller domain; footnote 12's representability question is not resolved here. The domain may
be empty unless a suitable ground state is supplied.

The existing abstract model supplies finite real energy data. A physical instance must fix one
particle-number sector and identify irrelevant phase in its state carrier; it must also establish
the density and external-energy pairing. The source's integral constraint on particle number is
not inferred from an arbitrary state/density map. No concrete electronic Hamiltonian or physical
phase quotient is constructed. Equalities of densities use the supplied carrier, which may be an
a.e.-equivalence-class carrier in a later concrete instance.

## ii. Key results

- `NondegenerateVRepresentableDensity`: the source's admissible density domain.
- `groundStateOfDensity_eq`: the associated state is independent of the representing potential.
- `universalFunctional_eq_internalEnergy`: the selected construction agrees with every witness.
- `densityEnergy_lt_of_ne_density`: the strict state comparison of source equation (13).
- `density_variational_principle`: the correct density minimizes the original HK energy functional.

## iii. Table of contents

- A. Admissible densities and their associated states
- B. Universal internal and total density energy
- C. The density variational principle
- D. Proof schematic

## iv. References

- [HohenbergKohn1964] P. Hohenberg and W. Kohn, “Inhomogeneous Electron Gas,” *Physical Review*
  136, B864–B871 (1964), DOI `10.1103/PhysRev.136.B864`, Part I, §§1–2, B865/PDF2,
  equations (6)–(13) and footnote 12. The actual source domain is retained; all continuum
  state/energy/particle-number bindings remain external.
- Complete proof companion:
  `proofs/DensityFunctionalTheory/HohenbergKohn1964/DFT-HK1964-THM-002-density-variational-principle.tex`.

## A. Admissible densities and their associated states
-/

@[expose] public section

open ProjectKoios.DensityFunctionalTheory.Foundations

namespace ProjectKoios.DensityFunctionalTheory.HohenbergKohn1964

variable {State Density Potential : Type*}

/--
A density is nondegenerate v-representable when it is the density of some strict ground state.

Project Koios declaration ID: `DFT-HK1964-DEF-001`.

The state carrier is fixed, so a physical interpretation must already fix particle number and
physical state equivalence. No existence of a representing potential is assumed for other densities.
-/
def IsNondegenerateVRepresentable (model : VariationalDensityModel State Density Potential)
    (density : Density) : Prop :=
  ∃ potential state, model.IsStrictGroundState potential state ∧ model.density state = density

/--
The original HK functional is defined on densities of nondegenerate ground states.

Project Koios declaration ID: `DFT-HK1964-DEF-002`.

This subtype is the domain used after source equation (13), subject to the fixed state carrier.
It is not the domain of all densities represented by arbitrary states.
-/
def NondegenerateVRepresentableDensity (model : VariationalDensityModel State Density Potential) :=
  { density // IsNondegenerateVRepresentable model density }

/--
Choose a ground state associated with an admissible density.

Project Koios declaration ID: `DFT-HK1964-DEF-003`.

The subtype supplies existence; `groundStateOfDensity_eq` proves independence from the selected
representing potential and witness. This does not produce a ground state for an arbitrary potential.
-/
noncomputable def groundStateOfDensity (model : VariationalDensityModel State Density Potential)
    (density : NondegenerateVRepresentableDensity model) : State :=
  density.property.choose_spec.choose

/--
The chosen state is a strict ground state for some potential and has the specified density.

Project Koios declaration ID: `DFT-HK1964-LEM-002`.
-/
lemma groundStateOfDensity_spec (model : VariationalDensityModel State Density Potential)
    (density : NondegenerateVRepresentableDensity model) :
    ∃ potential, model.IsStrictGroundState potential (groundStateOfDensity model density) ∧
      model.density (groundStateOfDensity model density) = density.val :=
  ⟨density.property.choose, density.property.choose_spec.choose_spec⟩

/--
Every nondegenerate ground state representing one admissible density is its chosen state.

Project Koios declaration ID: `DFT-HK1964-LEM-003`.

This proves that the state's choice is harmless, using the source's two strict inequalities,
not a supplied injectivity or functional-existence hypothesis.
-/
lemma groundStateOfDensity_eq {model : VariationalDensityModel State Density Potential}
    (density : NondegenerateVRepresentableDensity model) {potential : Potential} {state : State}
    (hstate : model.IsStrictGroundState potential state) (hdensity : model.density state = density.val) :
    groundStateOfDensity model density = state := by
  obtain ⟨chosenPotential, hchosen, hchosenDensity⟩ := groundStateOfDensity_spec model density
  exact state_eq_of_same_density hchosen hstate (hchosenDensity.trans hdensity.symm)

/-!
## B. Universal internal and total density energy
-/

/--
The HK universal functional is the internal energy of the ground state associated with the density.

Project Koios declaration ID: `DFT-HK1964-DEF-004`.

This adapts source equation (9). It has no target external-potential argument; its well-definedness
is proved by agreement with every representing strict ground state. No infimum is used.
-/
noncomputable def universalFunctional (model : VariationalDensityModel State Density Potential)
    (density : NondegenerateVRepresentableDensity model) : ℝ :=
  model.internalEnergy (groundStateOfDensity model density)

/--
The original HK density energy is the external pairing plus its universal internal functional.

Project Koios declaration ID: `DFT-HK1964-DEF-005`.

This adapts source equation (10). The external pairing is supplied real-valued data, not an
unchecked totalized integral claimed to be finite.
-/
noncomputable def densityEnergy (model : VariationalDensityModel State Density Potential)
    (potential : Potential) (density : NondegenerateVRepresentableDensity model) : ℝ :=
  model.externalEnergy potential density.val + universalFunctional model density

/--
A supplied strict ground state carries an admissible density in the original HK domain.

Project Koios declaration ID: `DFT-HK1964-DEF-006`.
-/
def groundStateDensity {model : VariationalDensityModel State Density Potential}
    {potential : Potential} {state : State} (hstate : model.IsStrictGroundState potential state) :
    NondegenerateVRepresentableDensity model :=
  ⟨model.density state, potential, state, hstate, rfl⟩

/--
The universal functional equals the internal energy of any representing strict ground state.

Project Koios declaration ID: `DFT-HK1964-LEM-004`.
-/
lemma universalFunctional_eq_internalEnergy {model : VariationalDensityModel State Density Potential}
    (density : NondegenerateVRepresentableDensity model) {potential : Potential} {state : State}
    (hstate : model.IsStrictGroundState potential state) (hdensity : model.density state = density.val) :
    universalFunctional model density = model.internalEnergy state := by
  unfold universalFunctional
  rw [groundStateOfDensity_eq density hstate hdensity]

/--
The density energy equals the associated state's energy in any target potential.

Project Koios declaration ID: `DFT-HK1964-LEM-005`.

The representing potential need not equal the target potential. This is the substitution in
source equation (13), not an inference that the trial state minimizes the target energy.
-/
lemma densityEnergy_eq_totalEnergy {model : VariationalDensityModel State Density Potential}
    (density : NondegenerateVRepresentableDensity model) (target : Potential)
    {representing : Potential} {state : State} (hstate : model.IsStrictGroundState representing state)
    (hdensity : model.density state = density.val) :
    densityEnergy model target density = model.totalEnergy target state := by
  unfold densityEnergy VariationalDensityModel.totalEnergy
  rw [universalFunctional_eq_internalEnergy density hstate hdensity, hdensity, add_comm]

/--
At the correct density the HK density energy equals the supplied ground-state energy.

Project Koios declaration ID: `DFT-HK1964-LEM-006`.
-/
lemma densityEnergy_groundStateDensity {model : VariationalDensityModel State Density Potential}
    {potential : Potential} {state : State} (hstate : model.IsStrictGroundState potential state) :
    densityEnergy model potential (groundStateDensity hstate) = model.totalEnergy potential state :=
  densityEnergy_eq_totalEnergy (groundStateDensity hstate) potential hstate rfl

/-!
## C. The density variational principle
-/

/--
Rayleigh–Ritz bounds the HK density energy from below at every admissible trial density.

Project Koios declaration ID: `DFT-HK1964-LEM-007`.

A ground state in the target potential is supplied. The trial density supplies its own associated
state, which is evaluated in the target potential exactly as in source equations (12)–(13).
-/
lemma totalEnergy_le_densityEnergy {model : VariationalDensityModel State Density Potential}
    {potential : Potential} {state : State} (hstate : model.IsGroundState potential state)
    (density : NondegenerateVRepresentableDensity model) :
    model.totalEnergy potential state ≤ densityEnergy model potential density := by
  obtain ⟨representing, htrial, htrialDensity⟩ := groundStateOfDensity_spec model density
  rw [densityEnergy_eq_totalEnergy density potential htrial htrialDensity]
  exact hstate (groundStateOfDensity model density)

/--
A different admissible density has strictly larger energy than the supplied strict ground state.

Project Koios declaration ID: `DFT-HK1964-LEM-008`.

This is the strict comparison of source equation (13), restricted explicitly to a density different
from the correct one. A different potential alone need not give a different state or density.
-/
lemma densityEnergy_lt_of_ne_density {model : VariationalDensityModel State Density Potential}
    {potential : Potential} {state : State} (hstate : model.IsStrictGroundState potential state)
    (density : NondegenerateVRepresentableDensity model) (hne : density.val ≠ model.density state) :
    model.totalEnergy potential state < densityEnergy model potential density := by
  obtain ⟨representing, htrial, htrialDensity⟩ := groundStateOfDensity_spec model density
  rw [densityEnergy_eq_totalEnergy density potential htrial htrialDensity]
  apply hstate
  intro hstates
  exact hne (htrialDensity.symm.trans (congrArg model.density hstates))

/--
Equality with the supplied ground-state energy holds exactly at the correct density.

Project Koios declaration ID: `DFT-HK1964-LEM-009`.
-/
lemma densityEnergy_eq_groundStateEnergy_iff {model : VariationalDensityModel State Density Potential}
    {potential : Potential} {state : State} (hstate : model.IsStrictGroundState potential state)
    (density : NondegenerateVRepresentableDensity model) :
    densityEnergy model potential density = model.totalEnergy potential state ↔
      density.val = model.density state := by
  constructor
  · intro heq
    by_contra hne
    exact (ne_of_lt (densityEnergy_lt_of_ne_density hstate density hne)) heq.symm
  · intro hdensity
    exact densityEnergy_eq_totalEnergy density potential hstate hdensity.symm

/--
The correct density minimizes the original HK density energy on the nondegenerate v-representable domain.

Project Koios declaration ID: `DFT-HK1964-THM-002`.

## Mathematical statement

`E_v[n] = externalEnergy v n + F[n]` has a global minimum at the density of the supplied strict
ground state. `densityEnergy_groundStateDensity` identifies its value with that state's energy;
`densityEnergy_eq_groundStateEnergy_iff` identifies the equality case.

## Source

HK (1964), Part I, §2, B865/PDF2, equations (9)–(13) and footnote 12. The proof evaluates each
trial density's associated ground state in the target potential and applies the ordinary state
variational inequality. It does not replace the original construction by constrained search.

## Scope

The admissible density subtype and fixed supplied state carrier are essential. No claim about
all positive densities of integral particle number, continuum representability, or independent
existence of a ground state is made. Physical particle-number and phase semantics remain to be bound.
-/
theorem density_variational_principle {model : VariationalDensityModel State Density Potential}
    {potential : Potential} {state : State} (hstate : model.IsStrictGroundState potential state) :
    IsMinOn (densityEnergy model potential) Set.univ (groundStateDensity hstate) := by
  apply isMinOn_univ_iff.mpr
  intro density
  rw [densityEnergy_groundStateDensity hstate]
  exact totalEnergy_le_densityEnergy hstate.isGroundState density

/-!
## D. Proof schematic

```mermaid
flowchart TD
    domain["Supplied nondegenerate<br/>v-representable density"]
    state["DFT-HK1964-LEM-001<br/>two-inequality state uniqueness"]
    chosen["DEF-003 and LEM-003<br/>associated state is independent<br/>of the representing potential"]
    functional["DEF-004/005 and LEM-005<br/>F is internal energy<br/>E_v equals trial state energy"]
    rr["Use supplied target ground state<br/>and state variational inequality"]
    result["DFT-HK1964-THM-002<br/>correct density minimizes E_v"]
    domain --> state --> chosen --> functional --> rr --> result
```
-/

end ProjectKoios.DensityFunctionalTheory.HohenbergKohn1964
