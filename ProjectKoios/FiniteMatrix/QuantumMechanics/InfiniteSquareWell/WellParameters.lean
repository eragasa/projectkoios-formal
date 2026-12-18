/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.DirichletProblem
public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.Units

/-!
# Parameter correspondence for the adopted finite well

The existing well's declared SI parameters specialize the dimension-tagged stencil constructor.

## i. Overview

This is a construction-level correspondence under the single finite-matrix infinite-square-well
owner. The adopted Physlib well remains the physical specification; no second mass/bounds record
is introduced. Numerical endpoints and mass in `DirichletProblem` have the documented SI
interpretation. The explicitly named SI tags below record that same convention, and the supplied
action is exactly the existing scalar `Constants.ℏ`. This does not turn the legacy constant into
an authenticated runtime word or a globally coherent `Dimensionful` constant.

This SI-specific correspondence remains a local Koios binding to Physlib, under this source file
and namespace `ProjectKoios.QuantumMechanics.InfiniteSquareWell`; it is not a proposed upstream
units/constant implementation. The finite discretization owner is not a new physical specification.

## ii. Key results

- `DirichletGrid.typedHamiltonian_eq_hamiltonianMatrix`: actual matrix equality, not a name match.

## iii. Table of contents

- A. Proof schematic

## iv. References

- Adopted `DirichletProblem` and the unchanged `PIAB1D-UNITS-LEM-004` exact signed-stencil identity.
- Source integration and dirty-candidate limits: `AUD-SRC-071`.

## A. Proof schematic

```mermaid
flowchart TD
    well["Adopted Physlib well<br/>ordered endpoints and positive mass"]
    tags["Explicit SI width, mass and existing scalar ℏ tags"]
    old["Existing finite DirichletGrid Hamiltonian<br/>actual spacing and zero interior potential"]
    typed["Previously proved dimension-tagged signed-stencil identity"]
    same["FM-ISW-UNITS-LEM-001<br/>The two actual finite matrices are equal"]
    well --> tags
    well --> old
    tags --> same
    typed --> same
    old --> same
```

Only a finite numerical parameter/operator correspondence is proved. No continuum Hamiltonian,
state transport, coordinate-unit authentication or scientific validation follows.
-/

@[expose] public section
open Dimension
open ProjectKoios.QuantumMechanics.Piab1d

namespace ProjectKoios.QuantumMechanics.InfiniteSquareWell

/-- Widths of the adopted well, tagged with the construction's explicit SI length convention.

Project Koios declaration ID: `FM-ISW-UNITS-DEF-001`.

The numerical endpoints are unchanged. This is not automatic metre/mile identification. -/
noncomputable def sideLengthSI {d : ℕ} (Q : _root_.QuantumMechanics.InfiniteSquareWell d)
    (a : Fin d) : WithDim L𝓭 ℝ := ⟨Q.upper a - Q.lower a⟩

/-- The adopted positive mass, with the finite construction's declared SI mass convention.

Project Koios declaration ID: `FM-ISW-UNITS-DEF-002`.

No independent mass is selected and no runtime unit metadata is authenticated. -/
noncomputable def massSI {d : ℕ} (Q : _root_.QuantumMechanics.InfiniteSquareWell d) :
    WithDim M𝓭 ℝ := ⟨Q.m⟩

/-- The existing finite well's scalar reduced Planck constant under its declared SI action convention.

Project Koios declaration ID: `FM-ISW-UNITS-DEF-003`.

This explicit specialization is not a new coherent constant definition or a runtime refinement. -/
noncomputable def actionSI : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ := ⟨(Constants.ℏ : ℝ)⟩

namespace DirichletGrid
variable {Q : _root_.QuantumMechanics.InfiniteSquareWell 1} (G : DirichletGrid Q)

/-- The dimension-tagged factory specializes to the existing constructed Hamiltonian itself.

Project Koios declaration ID: `FM-ISW-UNITS-LEM-001`.

Width, adopted mass and the existing scalar action all match. The adopted endpoint/mass hypotheses
supply the exact physical spacing and kinetic sign; no continuum compression identity is claimed. -/
lemma typedHamiltonian_eq_hamiltonianMatrix :
    ((dirichletHamiltonianWithUnits G.interiorCount (sideLengthSI Q 0) (massSI Q) actionSI).val.map
      Complex.ofReal) = G.hamiltonianMatrix := by
  rw [G.hamiltonianMatrix_eq_kineticMatrix,
    dirichletHamiltonianWithUnits_val G.interiorCount (sideLengthSI Q 0) (massSI Q) actionSI
      (sub_pos.mpr (Q.h_bounds 0)) Q.hm]
  rfl

/-- The existing physical node equals the tagged relative width coordinate plus its left wall.

Project Koios declaration ID: `FM-ISW-UNITS-LEM-002`.

Translation affects positions but not the interior sine-column labels. This finite coordinate
identity is not sampling or Hilbert-space/state transport from the continuum. -/
lemma interiorPoint_eq_sideLengthSI (i : Fin G.interiorCount) :
    G.interiorPoint i = Q.lower 0 +
      (sideLengthSI Q 0).val * (((i : ℝ) + 1) / ((G.interiorCount : ℝ) + 1)) := by
  simp only [interiorPoint, spacing, sideLengthSI]
  ring

end DirichletGrid
end ProjectKoios.QuantumMechanics.InfiniteSquareWell
