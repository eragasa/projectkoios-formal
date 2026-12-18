/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Physlib.Units.WithDim.Energy
public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.FiniteDifference

/-!
# Unit-aware finite Dirichlet-box Hamiltonian

Dimension-typed physical inputs give an energy-valued matrix with a checked unit-change law.

## i. Overview

This model-specific binding keeps the existing real matrix API and uses Physlib's `WithDim`,
`Dimensionful`, and LTMCT unit choices. Its semantic home is the finite Dirichlet box in
`ProjectKoios.QuantumMechanics.Piab1d`; the adopted quantity APIs live in Physlib's
`Units/WithDim/Basic.lean`, `Units/WithDim/Energy.lean`, and `Units/UnitDependent.lean`.
No new dimension algebra, quantity carrier, coefficient field, or unit registry is introduced.

For box length `L`, mass `m`, and supplied action parameter `a`, form `E₀ = a² / (m L²)`.
The dimensionless matrix uses interior spacing `1 / (N + 1)` and kinetic scale `-1/2`.
Multiplying it by `E₀` gives the finite energy-valued Hamiltonian. The parameter `a` represents
`ℏ` in the physical box model; this module does not bind it to the legacy numerical Planck
constant or to a runtime word. Positivity is a physical admissibility hypothesis, not a consequence
of a dimension tag. The algebraic constructors retain real division's totalized zero cases.

## ii. Key results

- `boxEnergyScale_scaleUnit`: consistent input conversion gives the energy conversion law.
- `boxEnergyQuantity`: the energy scale as one proof-carrying quantity across unit choices.
- `dirichletHamiltonianWithUnits_val`: the exact existing signed-stencil representation.
- `dirichletHamiltonianWithUnits_scaleUnit`: finite matrix unit covariance in fixed coefficients.
- `dirichletHamiltonianQuantity`: the energy-valued Hamiltonian as one coherent quantity.

## iii. Table of contents

- A. Conventions and scope
- B. Proof schematic
- C. Energy scale
- D. Finite Hamiltonian

## iv. References

- Pinned Physlib `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`, the adopted modules above:
  `WithDim.cast`, `DMul.hMul_scaleUnit`, `WithDim.div_scaleUnit`, `HasDimension`, and
  `HasDim.scaleUnit_apply_units`. Library provenance: `AUD-SRC-067`.
- Working monograph Appendix D, finite Dirichlet realization, source lines 80–156, as observed
  in `AUD-SRC-066`. The unit-aware factorization here is a derived adaptation, not a claimed
  source theorem or a binding to its Python execution.
- Complete companion: `proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-UNITS-LEM-004-unit-aware-hamiltonian.tex`.

## A. Conventions and scope

Matrices have dimensionless finite coefficient labels and real entries at each fixed unit choice.
The whole homogeneous matrix carries the energy tag; its entries do not become a new scalar field.
A change of length units must also convert the action input, not just the spacing. The constructors
of `Dimensionful` quantities evaluate all inputs at the same unit choice and prove consistency.
Unit conversion is energy rescaling, not a unitary frame gauge or an independent basis change.

The matrix identity requires positive length and mass; it allows zero action and empty coordinate
sets. Physical use additionally takes positive action. No spatial sampling, normalized sine basis,
continuum Hilbert-space dilation, partial operator domain, spectral completeness, temperature,
observable tolerance, or arithmetic authentication is established here.

## B. Proof schematic

```mermaid
flowchart TD
    inputs["Length, mass and action<br/>Physlib dimension-tagged inputs"]
    scale["DEF-001; LEM-001/002/003<br/>Energy scale, value, positivity and covariance"]
    energy["DEF-002<br/>Coherent energy quantity"]
    matrix["DEF-003<br/>Energy scale times existing dimensionless stencil"]
    bridge["LEM-004<br/>Positive length and mass: physical signed-stencil identity"]
    covariance["LEM-005<br/>Energy rescaling in fixed finite coefficients"]
    quantity["DEF-004<br/>Coherent Hamiltonian quantity"]
    inputs --> scale
    scale --> energy
    scale --> matrix
    matrix --> bridge
    matrix --> covariance
    scale --> covariance
    covariance --> quantity
```

All abbreviated IDs in the schematic have prefix `PIAB1D-UNITS-`.

## C. Energy scale
-/

@[expose] public section

namespace ProjectKoios.QuantumMechanics.Piab1d

open Dimension UnitDependent

/--
Construct the box energy scale from dimension-tagged length, mass and action.

Project Koios declaration ID: `PIAB1D-UNITS-DEF-001`.

The value is `a² / (m L²)`, with energy dimension `M L² T⁻²`; the factor `1/2` belongs to
Hamiltonian scaling instead. Inputs describe numerical values in one common unit context.
The supplied action is a model parameter, not an authenticated physical constant. This algebraic
construction uses totalized real division; physical admissibility requires positive inputs.
-/
noncomputable def boxEnergyScale
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) :
    WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹ * T𝓭⁻¹) ℝ :=
  WithDim.cast ((action * action) / (mass * (length * length)))

/--
Expose the numerical coordinate of the dimension-checked box energy scale.

Project Koios declaration ID: `PIAB1D-UNITS-LEM-001`.

This identity forgets tags in a fixed unit context; it is not a conversion between unit choices.
-/
lemma boxEnergyScale_val
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) :
    (boxEnergyScale length mass action).val =
      action.val ^ 2 / (mass.val * length.val ^ 2) := by
  simp only [pow_two]
  rfl

/--
Positive length, mass and action give a strictly positive energy scale.

Project Koios declaration ID: `PIAB1D-UNITS-LEM-002`.

The hypotheses exclude the totalized denominator cases and justify the physical energy unit;
positivity is checked separately from the dimensional algebra.
-/
lemma boxEnergyScale_pos
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ)
    (hL : 0 < length.val) (hm : 0 < mass.val) (ha : 0 < action.val) :
    0 < (boxEnergyScale length mass action).val := by
  rw [boxEnergyScale_val]
  exact div_pos (sq_pos_of_pos ha) (mul_pos hm (sq_pos_of_pos hL))

/--
Consistently converting length, mass and action converts the resulting scale as an energy.

Project Koios declaration ID: `PIAB1D-UNITS-LEM-003`.

This is covariance for arbitrary Physlib LTMCT unit choices, including totalized zero inputs;
it does not keep a numerical action constant fixed while converting only length.
-/
lemma boxEnergyScale_scaleUnit (u v : LTMCTUnitChoices)
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) :
    boxEnergyScale (scaleUnit u v length) (scaleUnit u v mass) (scaleUnit u v action) =
      scaleUnit u v (boxEnergyScale length mass action) := by
  simp only [boxEnergyScale, DMul.hMul_scaleUnit, WithDim.div_scaleUnit,
    WithDim.cast_scaleUnit]

/--
Construct one box energy quantity with a verified value in every unit context.

Project Koios declaration ID: `PIAB1D-UNITS-DEF-002`.

All three input quantities are read at the same unit choice, and their native transformation
proofs supply the output's `HasDimension` field. No positivity or SI-value binding is stored.
-/
noncomputable def boxEnergyQuantity
    (length : Dimensionful (WithDim L𝓭 ℝ))
    (mass : Dimensionful (WithDim M𝓭 ℝ))
    (action : Dimensionful (WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ)) : DimEnergy :=
  ⟨fun u => boxEnergyScale (length u) (mass u) (action u), by
    intro u v
    have hL : length v = scaleUnit u v (length u) := by
      simpa only [HasDim.scaleUnit_apply_units] using length.property u v
    have hm : mass v = scaleUnit u v (mass u) := by
      simpa only [HasDim.scaleUnit_apply_units] using mass.property u v
    have ha : action v = scaleUnit u v (action u) := by
      simpa only [HasDim.scaleUnit_apply_units] using action.property u v
    change boxEnergyScale (length v) (mass v) (action v) = _
    rw [hL, hm, ha, boxEnergyScale_scaleUnit]
    exact HasDim.scaleUnit_apply_units u v _⟩

/-! ## D. Finite Hamiltonian -/

/--
Construct the energy-valued finite box Hamiltonian in dimensionless coefficient coordinates.

Project Koios declaration ID: `PIAB1D-UNITS-DEF-003`.

Scale the existing Dirichlet matrix with spacing `1/(N+1)` and kinetic coefficient `-1/2` by
`boxEnergyScale`. The homogeneous matrix, not its scalar field, receives the energy tag.
The algebraic definition permits empty matrices and zero denominators; its physical signed-stencil
interpretation is stated separately under positive length and mass.
-/
noncomputable def dirichletHamiltonianWithUnits (N : ℕ)
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) :
    WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹ * T𝓭⁻¹) (Matrix (Fin N) (Fin N) ℝ) :=
  ⟨(boxEnergyScale length mass action).val •
    dirichletHamiltonian N (1 / ((N : ℝ) + 1)) (-1 / 2)⟩

/--
Identify the energy-tagged Hamiltonian with the existing physically scaled Dirichlet stencil.

Project Koios declaration ID: `PIAB1D-UNITS-LEM-004`.

Positive length and mass give spacing `L/(N+1)` and kinetic coefficient `-a²/(2m)` in the
unchanged scalar API. The sign compensates its negative-diagonal second-derivative convention.
Action need not be positive for this exact identity, and `N = 0` is allowed. This is a finite
coordinate identity, not a continuum discretization or sampling theorem.
-/
lemma dirichletHamiltonianWithUnits_val (N : ℕ)
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ)
    (hL : 0 < length.val) (hm : 0 < mass.val) :
    (dirichletHamiltonianWithUnits N length mass action).val =
      dirichletHamiltonian N (length.val / ((N : ℝ) + 1))
        (-(action.val ^ 2 / (2 * mass.val))) := by
  have hN : (N : ℝ) + 1 ≠ 0 := by positivity
  ext i j
  simp only [dirichletHamiltonianWithUnits, boxEnergyScale_val, dirichletHamiltonian,
    Matrix.smul_apply, smul_eq_mul,
    ProjectKoios.QuantumMechanics.FiniteDifference.centeredDirichletLaplacian1D]
  split_ifs <;> field_simp [ne_of_gt hL, ne_of_gt hm, hN]
  ring

/--
A consistent input-unit change rescales the finite Hamiltonian by its energy conversion factor.

Project Koios declaration ID: `PIAB1D-UNITS-LEM-005`.

The finite coefficient basis and index set stay fixed. This is positive energy-unit rescaling,
not unitary gauge conjugation or transport of a continuum wavefunction and its measure.
-/
lemma dirichletHamiltonianWithUnits_scaleUnit (u v : LTMCTUnitChoices) (N : ℕ)
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) :
    dirichletHamiltonianWithUnits N
        (scaleUnit u v length) (scaleUnit u v mass) (scaleUnit u v action) =
      scaleUnit u v (dirichletHamiltonianWithUnits N length mass action) := by
  apply WithDim.ext
  have he := congrArg WithDim.val (boxEnergyScale_scaleUnit u v length mass action)
  simp only [WithDim.scaleUnit_val] at he ⊢
  change (boxEnergyScale (scaleUnit u v length) (scaleUnit u v mass)
      (scaleUnit u v action)).val • _ = _
  rw [he]
  simp [dirichletHamiltonianWithUnits, NNReal.smul_def, smul_smul]

/--
Construct the finite Hamiltonian as one energy-valued quantity across all unit choices.

Project Koios declaration ID: `PIAB1D-UNITS-DEF-004`.

Length, mass and action are coherent quantities; all are evaluated in the same context before
constructing the matrix. The output carries its actual `HasDimension` proof. It encodes no
continuum state-space transport, physical constant identification or runtime matrix provenance.
-/
noncomputable def dirichletHamiltonianQuantity (N : ℕ)
    (length : Dimensionful (WithDim L𝓭 ℝ))
    (mass : Dimensionful (WithDim M𝓭 ℝ))
    (action : Dimensionful (WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ)) :
    Dimensionful
      (WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹ * T𝓭⁻¹) (Matrix (Fin N) (Fin N) ℝ)) :=
  ⟨fun u => dirichletHamiltonianWithUnits N (length u) (mass u) (action u), by
    intro u v
    have hL : length v = scaleUnit u v (length u) := by
      simpa only [HasDim.scaleUnit_apply_units] using length.property u v
    have hm : mass v = scaleUnit u v (mass u) := by
      simpa only [HasDim.scaleUnit_apply_units] using mass.property u v
    have ha : action v = scaleUnit u v (action u) := by
      simpa only [HasDim.scaleUnit_apply_units] using action.property u v
    change dirichletHamiltonianWithUnits N (length v) (mass v) (action v) = _
    rw [hL, hm, ha, dirichletHamiltonianWithUnits_scaleUnit]
    exact HasDim.scaleUnit_apply_units u v _⟩

end ProjectKoios.QuantumMechanics.Piab1d
