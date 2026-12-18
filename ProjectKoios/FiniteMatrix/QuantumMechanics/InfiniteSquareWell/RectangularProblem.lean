/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.WellParameters

/-!
# Construction of the finite rectangular Dirichlet problem

The adopted well and interior grid determine the finite parent before spectral analysis.

## i. Overview

This construction layer owns the existing parameterized Cartesian grid and actual coordinate-update
Dirichlet axis maps. Their declaration names, propositions and proofs are preserved from the v2
finite product development. `RectangularDirichletGrid` adds representation data to the adopted
Physlib `InfiniteSquareWell d`, not another physical well. Its parent specializes the same actual
stencil construction to the adopted widths, mass and explicitly declared SI scalar action.

Each adopted axis is an existing one-dimensional `DirichletGrid`. The parent action is proved equal
to the sum of those already constructed finite Hamiltonians. Actual positions include the adopted
lower-wall offsets. No eigenbasis is assumed or used in defining the parent. Spectral coefficients,
full span and reconstruction belong separately to `RectangularSpectrum`.

Prospective reusable placement is PhyslibAlpha,
`QuantumMechanics/InfiniteSquareWell/FiniteDifference/RectangularProblem.lean`, namespace
`QuantumMechanics.InfiniteSquareWell`; the explicit local SI adapter is not an upstream units
implementation. This records semantic intent, not contribution readiness or transfer permission.

## ii. Key results

- `rectangularGridPosition_pos`, `rectangularGridPosition_lt_length`: relative interior coordinates.
- `rectangularHamiltonian_apply`: actual independent-axis Dirichlet stencil sum.
- `RectangularDirichletGrid.interiorPositionSI_between`: adopted lower/upper bounds.
- `RectangularDirichletGrid.hamiltonian_apply`: actual existing axis Hamiltonian correspondence.

## iii. Table of contents

- A. Proof schematic
- B. Preserved parameterized Cartesian construction
- C. Interior grids of the adopted physical well

## iv. References

- Existing `DirichletProblem`, `WellParameters`, and original `AUD-SRC-070` finite-model extension.
- Consolidation and preserved-source identities: `AUD-SRC-071`.

## A. Proof schematic

```mermaid
flowchart TD
    well["Single adopted Physlib infinite well<br/>mass and lower/upper walls"]
    counts["Positive interior counts<br/>representation data, not another physical model"]
    axes["Existing one-dimensional DirichletGrid for each axis"]
    params["Explicit SI width/mass/action correspondence"]
    parent["Actual coordinate-update stencil sum<br/>no spectral endpoint in its definition"]
    same["Adopted parent action = sum of existing axis Hamiltonian actions"]
    well --> axes
    counts --> axes
    well --> params
    params --> parent
    counts --> parent
    parent --> same
    axes --> same
```

The parameterized core permits algebraic empty/zero cases; adopted grids have positive interior
counts and use the well's positive mass/widths. The SI tag is the existing construction convention,
not authenticated runtime units or a new coherent constant. Coordinates are Cartesian/nonperiodic;
there is no modulo wrap, oblique mixed derivative, continuum state/domain transport or numerical
refinement. The same constructed parent is consumed by the separate spectral layer.

## B. Preserved parameterized Cartesian construction
-/

@[expose] public section
open scoped BigOperators
open Dimension UnitDependent
open ProjectKoios.QuantumMechanics.Piab1d

namespace ProjectKoios.QuantumMechanics.PiabNd

variable {A : Type}
/--
Name the native dependent-product inventory of interior grid labels.

Project Koios declaration ID: `PIABND-RECT-DEF-001`.

The same type labels product modes, with source integers one greater than each finite value. This
is a finite nonperiodic grid, not a quotient lattice or runtime flattening convention.
-/
abbrev RectangularGrid (N : A → ℕ) := ∀ a, Fin (N a)
/--
Embed interior labels into unit-tagged Cartesian rectangular coordinates.

Project Koios declaration ID: `PIABND-RECT-DEF-002`.

The component is the corresponding side length times the fractional interior coordinate. All
lengths are numerical quantities in one fixed unit context; oblique edge vectors and continuum
measure transport are not introduced.
-/
noncomputable def rectangularGridPosition (N : A → ℕ) (L : A → WithDim L𝓭 ℝ) (j : RectangularGrid N) :
    WithDim L𝓭 (EuclideanSpace ℝ A) :=
  ⟨WithLp.toLp 2 fun a => (L a).val * ((j a).val + 1) / ((N a : ℝ) + 1)⟩
/--
Expose the actual Cartesian component of the interior grid embedding.

Project Koios declaration ID: `PIABND-RECT-LEM-001`.

This is fixed-unit numerical extraction, not a unit-conversion or interpolation theorem.
-/
lemma rectangularGridPosition_apply (N : A → ℕ) (L : A → WithDim L𝓭 ℝ) (j : RectangularGrid N) (a : A) :
    (rectangularGridPosition N L j).val a = (L a).val * ((j a).val + 1) / ((N a : ℝ) + 1) := rfl
/--
Positive side lengths place each available grid coordinate strictly above zero.

Project Koios declaration ID: `PIABND-RECT-LEM-002`.

The finite label is an interior coordinate, not an independently stored endpoint.
-/
lemma rectangularGridPosition_pos (N : A → ℕ) (L : A → WithDim L𝓭 ℝ) (hL : ∀ a, 0 < (L a).val)
    (j : RectangularGrid N) (a : A) : 0 < (rectangularGridPosition N L j).val a := by
  rw [rectangularGridPosition_apply]
  exact div_pos (mul_pos (hL a) (by positivity)) (by positivity)
/--
Positive side lengths keep every available grid coordinate strictly below its side length.

Project Koios declaration ID: `PIABND-RECT-LEM-003`.

Together with positivity this proves actual interior placement; it does not define a continuum
boundary trace.
-/
lemma rectangularGridPosition_lt_length (N : A → ℕ) (L : A → WithDim L𝓭 ℝ) (hL : ∀ a, 0 < (L a).val)
    (j : RectangularGrid N) (a : A) : (rectangularGridPosition N L j).val a < (L a).val := by
  rw [rectangularGridPosition_apply, div_lt_iff₀ (show 0 < (N a : ℝ) + 1 by positivity)]
  have hj : ((j a).val : ℝ) + 1 < (N a : ℝ) + 1 := by exact_mod_cast Nat.succ_lt_succ (j a).isLt
  exact mul_lt_mul_of_pos_left hj (hL a)
variable [Fintype A] [DecidableEq A]

/--
Lift the actual unit-aware one-dimensional Dirichlet stencil along one grid axis.

Project Koios declaration ID: `PIABND-RECT-DEF-005`.

The linear map sums that axis's finite matrix row against coordinate updates, leaving every other
index fixed. It is defined from the stencil, not from the desired eigenbasis; there is no boundary
wrap or mixed derivative.
-/
noncomputable def rectangularAxisHamiltonian (N : A → ℕ) (L : A → WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (act : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) (a : A) :
    EuclideanSpace ℂ (RectangularGrid N) →ₗ[ℂ] EuclideanSpace ℂ (RectangularGrid N) where
  toFun v := WithLp.toLp 2 fun j => ∑ r : Fin (N a),
    ((dirichletHamiltonianWithUnits (N a) (L a) m act).val.map Complex.ofReal) (j a) r *
      v (Function.update j a r)
  map_add' v w := by ext j; simp [mul_add, Finset.sum_add_distrib]
  map_smul' z v := by ext j; simp [Finset.mul_sum, mul_left_comm]
omit [Fintype A] in
/--
Expose the actual one-axis stencil action at a product-grid coordinate.

Project Koios declaration ID: `PIABND-RECT-LEM-008`.

The updated coordinate remains an interior Fin label; Dirichlet boundary behavior comes from the
previously bound one-dimensional matrix.
-/
lemma rectangularAxisHamiltonian_apply (N : A → ℕ) (L : A → WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (act : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) (a : A)
    (v : EuclideanSpace ℂ (RectangularGrid N)) (j : RectangularGrid N) :
    rectangularAxisHamiltonian N L m act a v j = ∑ r : Fin (N a),
      ((dirichletHamiltonianWithUnits (N a) (L a) m act).val.map Complex.ofReal) (j a) r *
        v (Function.update j a r) := rfl
/--
Construct the rectangular finite Hamiltonian as the sum of the actual axis lifts.

Project Koios declaration ID: `PIABND-RECT-DEF-006`.

This is the coordinate-update form of a Kronecker sum with no flattening choice. All side lengths,
the common mass and action are read in one common context.
-/
noncomputable def rectangularHamiltonian (N : A → ℕ) (L : A → WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (act : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) :
    EuclideanSpace ℂ (RectangularGrid N) →ₗ[ℂ] EuclideanSpace ℂ (RectangularGrid N) := ∑ a, rectangularAxisHamiltonian N L m act a
/--
The finite parent acts by summing only the independent axis stencil actions.

Project Koios declaration ID: `PIABND-RECT-LEM-009`.

This formula is specific to the Cartesian rectangular model; an oblique inverse metric would
require additional mixed terms.
-/
lemma rectangularHamiltonian_apply (N : A → ℕ) (L : A → WithDim L𝓭 ℝ) (m : WithDim M𝓭 ℝ)
    (act : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ)
    (v : EuclideanSpace ℂ (RectangularGrid N)) (j : RectangularGrid N) :
    rectangularHamiltonian N L m act v j = ∑ a, ∑ r : Fin (N a),
      ((dirichletHamiltonianWithUnits (N a) (L a) m act).val.map Complex.ofReal) (j a) r *
        v (Function.update j a r) := by
  simp [rectangularHamiltonian, LinearMap.sum_apply, WithLp.ofLp_sum, Finset.sum_apply, rectangularAxisHamiltonian]

end ProjectKoios.QuantumMechanics.PiabNd

/-! ## C. Interior grids of the adopted physical well -/
namespace ProjectKoios.QuantumMechanics.InfiniteSquareWell

/-- Per-axis interior counts for one adopted physical well, not a second mass/bounds model.

Project Koios declaration ID: `FM-ISW-RECT-DEF-001`.

Positive counts are representation choices; all physical parameters remain in the adopted well. -/
structure RectangularDirichletGrid {d : ℕ} (Q : _root_.QuantumMechanics.InfiniteSquareWell d) where
  /-- Number of ordered interior coordinates on each adopted axis. -/
  interiorCount : Fin d → ℕ
  /-- Every represented axis has at least one interior coordinate. -/
  interiorCount_pos : ∀ a, 0 < interiorCount a

namespace RectangularDirichletGrid
variable {d : ℕ} {Q : _root_.QuantumMechanics.InfiniteSquareWell d}
    (G : RectangularDirichletGrid Q)
open ProjectKoios.QuantumMechanics.PiabNd

/-- The existing one-dimensional well data along a single Cartesian axis of the adopted cuboid.

Project Koios declaration ID: `FM-ISW-RECT-DEF-002`.

Mass and both walls are inherited exactly; this does not choose independent axis physics. -/
noncomputable def axisWell (Q : _root_.QuantumMechanics.InfiniteSquareWell d) (a : Fin d) :
    _root_.QuantumMechanics.InfiniteSquareWell 1 where
  m := Q.m
  hm := Q.hm
  lower := fun _ => Q.lower a
  upper := fun _ => Q.upper a
  h_bounds := fun _ => Q.h_bounds a

/-- The already defined one-dimensional DirichletGrid for each adopted axis.

Project Koios declaration ID: `FM-ISW-RECT-DEF-003`.

This reuses the established finite-well construction instead of another axis Hamiltonian model. -/
def axisGrid (a : Fin d) : DirichletGrid (axisWell Q a) where
  interiorCount := G.interiorCount a
  interiorCount_pos := G.interiorCount_pos a

/-- Interior position with the adopted lower-wall offset and explicit SI length interpretation.

Project Koios declaration ID: `FM-ISW-RECT-DEF-004`.

The parameterized Cartesian grid was relative to zero; this is its actual translated position in
this same physical well. No continuum state transport follows from nodal position data. -/
noncomputable def interiorPositionSI (j : RectangularGrid G.interiorCount) :
    WithDim L𝓭 (EuclideanSpace ℝ (Fin d)) :=
  ⟨WithLp.toLp 2 fun a => Q.lower a +
    (rectangularGridPosition G.interiorCount (sideLengthSI Q) j).val a⟩

/-- Every actual interior position lies strictly between the adopted walls on every axis.

Project Koios declaration ID: `FM-ISW-RECT-LEM-001`.

The width's positivity comes from that well's own bounds, rather than a supplied unrelated box. -/
lemma interiorPositionSI_between (j : RectangularGrid G.interiorCount) (a : Fin d) :
    Q.lower a < (G.interiorPositionSI j).val a ∧
      (G.interiorPositionSI j).val a < Q.upper a := by
  have hp := rectangularGridPosition_pos G.interiorCount (sideLengthSI Q)
    (fun a => sub_pos.mpr (Q.h_bounds a)) j a
  have hl := rectangularGridPosition_lt_length G.interiorCount (sideLengthSI Q)
    (fun a => sub_pos.mpr (Q.h_bounds a)) j a
  change Q.lower a < Q.lower a + _ ∧ Q.lower a + _ < Q.upper a
  change _ < Q.upper a - Q.lower a at hl
  constructor <;> linarith

/-- The finite parent constructed from the adopted widths, mass and existing scalar action.

Project Koios declaration ID: `FM-ISW-RECT-DEF-005`.

Its actual coordinate action is proved equal to the sum of the existing one-dimensional adopted
axis Hamiltonians. There is no eigenbasis in this definition. -/
noncomputable def hamiltonian :
    EuclideanSpace ℂ (RectangularGrid G.interiorCount) →ₗ[ℂ]
      EuclideanSpace ℂ (RectangularGrid G.interiorCount) :=
  rectangularHamiltonian G.interiorCount (sideLengthSI Q) (massSI Q) actionSI

/-- The adopted parent acts by the already constructed finite axis Hamiltonians themselves.

Project Koios declaration ID: `FM-ISW-RECT-LEM-002`.

This proves the actual operator correspondence, with the same mass, walls, scalar action and
coordinate slots; it is not a diagram or equality of desired eigenvalue labels. -/
lemma hamiltonian_apply (v : EuclideanSpace ℂ (RectangularGrid G.interiorCount))
    (j : RectangularGrid G.interiorCount) :
    G.hamiltonian v j = ∑ a, ∑ r : Fin (G.interiorCount a),
      (G.axisGrid a).hamiltonianMatrix (j a) r * v (Function.update j a r) := by
  rw [hamiltonian, rectangularHamiltonian_apply]
  apply Finset.sum_congr rfl
  intro a _
  have h : ((dirichletHamiltonianWithUnits (G.interiorCount a) (sideLengthSI Q a)
      (massSI Q) actionSI).val.map Complex.ofReal) = (G.axisGrid a).hamiltonianMatrix :=
    (G.axisGrid a).typedHamiltonian_eq_hamiltonianMatrix
  rw [h]

/-- Each actual translated product-grid coordinate is the existing adopted axis-grid point.

Project Koios declaration ID: `FM-ISW-RECT-LEM-007`.

This pins both coordinate offsets and spacing to the same one-dimensional construction, without
identifying continuum states, measures or sample normalizations. -/
lemma interiorPositionSI_eq_axisPoint (j : RectangularGrid G.interiorCount) (a : Fin d) :
    (G.interiorPositionSI j).val a = (G.axisGrid a).interiorPoint (j a) := by
  simp only [interiorPositionSI, rectangularGridPosition_apply, axisGrid, axisWell, sideLengthSI,
    DirichletGrid.interiorPoint, DirichletGrid.spacing, WithLp.ofLp_toLp]
  ring

end RectangularDirichletGrid
end ProjectKoios.QuantumMechanics.InfiniteSquareWell
