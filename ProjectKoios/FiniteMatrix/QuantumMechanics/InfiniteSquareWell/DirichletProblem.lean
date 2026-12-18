/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Physlib.QuantumMechanics.InfiniteSquareWell.Basic
public import Physlib.QuantumMechanics.PlanckConstant
public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.FiniteDifference

/-!
# The finite Dirichlet problem for Physlib's infinite square well

The adopted well determines actual interior grids, hard-wall admissibility and the finite parent.

## i. Overview

Take the mass and endpoints from a Physlib `InfiniteSquareWell 1`. Choose a positive count of
interior points and derive their spacing from the well width. The hard-wall potential is extended nonnegative real-valued. On the full grid, a state is
admitted only if its amplitude vanishes wherever the potential is infinite. We identify this
condition with the two zero endpoint values in the stencil. Only the interior potential samples
enter the finite matrix. Coordinates
and mass are interpreted in metres and kilograms when using Physlib's SI `Constants.ℏ`; Lean's
real type does not enforce units. The finite Hamiltonian is a discretization, not a Galerkin
matrix of an already formalized continuum Dirichlet Hamiltonian. This construction module imports
only the local stencil layer, not the local spectral/normalized-mode layers. Canonical modes,
energies and eigen-equations retain their existing names and IDs in `SpectralDecomposition`.

The finite-matrix owner is local; prospective reusable placement is PhyslibAlpha,
`QuantumMechanics/InfiniteSquareWell/FiniteDifference/DirichletProblem.lean`, namespace
`QuantumMechanics.InfiniteSquareWell`. No upstream transfer or continuum adoption is performed.

## ii. Key results

- `DirichletGrid`: the declared count of interior coordinates of an adopted well.
- `spacing` and `interiorPoint`: positive spacing and nodes strictly between the endpoints.
- `wallPotential` and `wallAdmissible_iff_dirichlet`: the hard wall imposes zero endpoint amplitudes.
- `kineticMatrix`, `potentialMatrix`, and `hamiltonianMatrix`: the finite energy operators.
- `hamiltonianMatrix_isHermitian`: real stencil symmetry gives the constructed parent's Hermiticity.

## iii. Table of contents

- A. Grid of the adopted well
- B. Wall potential and grid admissibility
- C. Exact finite energy matrices
- D. Proof schematic

## iv. References

- Pinned Physlib `QuantumMechanics/InfiniteSquareWell/Basic.lean` for the physical well data
  and `QuantumMechanics/PlanckConstant.lean` for the reduced Planck constant.
- Griffiths and Schroeter, *Introduction to Quantum Mechanics*, 3rd ed., §2.2, pp. 31–38:
  inherited physical-context citation, not newly verified reading or a source claim for this
  finite stencil; no publication bytes or continuum realization are adopted here.
- `PIAB1D-FD-DEF-001` for the independently defined signed finite stencil. Spectral analysis is a
  downstream consumer, not an input to this construction.
-/

@[expose] public section

namespace ProjectKoios.QuantumMechanics.InfiniteSquareWell

open ProjectKoios.QuantumMechanics.Piab1d
open ProjectKoios.QuantumMechanics.FiniteDifference

/-! ## A. Grid of the adopted well -/

/-- A nonempty interior grid for a one-dimensional Physlib infinite square well.

Project Koios declaration ID: `FM-ISW-DEF-001`. -/
structure DirichletGrid (Q : _root_.QuantumMechanics.InfiniteSquareWell 1) where
  /-- Number of ordered nodes strictly between the adopted walls. -/
  interiorCount : ℕ
  /-- At least one interior node is represented. -/
  interiorCount_pos : 0 < interiorCount

/-- Zero in the open well, infinite at and outside the walls.

Project Koios declaration ID: `FM-ISW-DEF-009`.

The extended value gives a nodal admissibility condition; it does not define a real-valued
multiplication operator on the continuum Hilbert space. -/
noncomputable def wallPotential (Q : _root_.QuantumMechanics.InfiniteSquareWell 1) (x : ℝ) : ENNReal :=
  if Q.lower 0 < x ∧ x < Q.upper 0 then 0 else ⊤

namespace DirichletGrid

variable {Q : _root_.QuantumMechanics.InfiniteSquareWell 1} (G : DirichletGrid Q)

/-- Spacing between the two walls and the ordered interior nodes, in metres in SI.

Project Koios declaration ID: `FM-ISW-DEF-002`. -/
noncomputable def spacing : ℝ :=
  (Q.upper 0 - Q.lower 0) / ((G.interiorCount : ℝ) + 1)

/-- The spacing is positive because the adopted well has strictly ordered endpoints.

Project Koios declaration ID: `FM-ISW-LEM-001`. -/
lemma spacing_pos : 0 < G.spacing :=
  div_pos (sub_pos.mpr (Q.h_bounds 0)) (by positivity)

/-- Position of the interior node indexed from zero, in the same units as the endpoints.

Project Koios declaration ID: `FM-ISW-DEF-003`. -/
noncomputable def interiorPoint (i : Fin G.interiorCount) : ℝ :=
  Q.lower 0 + ((i.val : ℝ) + 1) * G.spacing

/-- Every retained grid point lies strictly inside the physical well.

Project Koios declaration ID: `FM-ISW-LEM-002`. -/
lemma interiorPoint_between (i : Fin G.interiorCount) :
    Q.lower 0 < G.interiorPoint i ∧ G.interiorPoint i < Q.upper 0 := by
  have hindex : (i.val : ℝ) + 1 < (G.interiorCount : ℝ) + 1 := by
    exact_mod_cast Nat.succ_lt_succ i.isLt
  have hden : 0 < (G.interiorCount : ℝ) + 1 := by positivity
  have hwidth : 0 < Q.upper 0 - Q.lower 0 := sub_pos.mpr (Q.h_bounds 0)
  constructor
  · exact lt_add_of_pos_right _ (mul_pos (by positivity) G.spacing_pos)
  · unfold interiorPoint spacing
    rw [← mul_div_assoc]
    have hlt : ((i.val : ℝ) + 1) * (Q.upper 0 - Q.lower 0) /
        ((G.interiorCount : ℝ) + 1) < Q.upper 0 - Q.lower 0 := by
      apply (div_lt_iff₀ hden).2
      simpa only [mul_comm] using mul_lt_mul_of_pos_right hindex hwidth
    linarith

/-! ## B. Wall potential and grid admissibility -/

/-- Node on the full grid, including both walls. Units are the same as for `interiorPoint`.

Project Koios declaration ID: `FM-ISW-DEF-010`. -/
noncomputable def fullPoint (j : Fin (G.interiorCount + 2)) : ℝ :=
  Q.lower 0 + (j.val : ℝ) * G.spacing

/-- A full-grid vector obeys the wall constraint if it has no amplitude at infinite-potential nodes.

Project Koios declaration ID: `FM-ISW-DEF-011`. -/
def wallAdmissible (u : Fin (G.interiorCount + 2) → ℂ) : Prop :=
  ∀ j, wallPotential Q (G.fullPoint j) = ⊤ → u j = 0

/-- The full grid starts at the adopted lower wall. -/
private lemma fullPoint_zero : G.fullPoint 0 = Q.lower 0 := by simp [fullPoint]

/-- The full grid ends at the adopted upper wall. -/
private lemma fullPoint_last : G.fullPoint (Fin.last (G.interiorCount + 1)) = Q.upper 0 := by
  simp only [fullPoint, Fin.val_last, Nat.cast_add, Nat.cast_one, spacing]
  have hden : (G.interiorCount : ℝ) + 1 ≠ 0 := by positivity
  field_simp; ring

/-- The hard wall on the full grid imposes exactly the two homogeneous Dirichlet conditions.

Project Koios declaration ID: `FM-ISW-THM-002`.

The theorem concerns nodal amplitudes, not boundary traces of continuum Hilbert-space states. -/
theorem wallAdmissible_iff_dirichlet (u : Fin (G.interiorCount + 2) → ℂ) :
    G.wallAdmissible u ↔ u 0 = 0 ∧ u (Fin.last (G.interiorCount + 1)) = 0 := by
  constructor
  · intro h
    exact ⟨h 0 (by simp [wallPotential, G.fullPoint_zero]),
      h (Fin.last (G.interiorCount + 1)) (by simp [wallPotential, G.fullPoint_last])⟩
  · rintro ⟨hleft, hright⟩ j hwall
    by_cases h0 : j.val = 0
    · have hj : j = 0 := Fin.ext h0
      rwa [hj]
    by_cases hlast : j.val = G.interiorCount + 1
    · have hj : j = Fin.last (G.interiorCount + 1) := Fin.ext hlast
      rwa [hj]
    have hjlt := j.isLt
    let i : Fin G.interiorCount := ⟨j.val - 1, by omega⟩
    have hi : (i.val : ℝ) + 1 = (j.val : ℝ) := by
      exact_mod_cast (show i.val + 1 = j.val by dsimp [i]; omega)
    have heq : G.interiorPoint i = G.fullPoint j := by simp [interiorPoint, fullPoint, hi]
    have hbetween : Q.lower 0 < G.fullPoint j ∧ G.fullPoint j < Q.upper 0 :=
      heq ▸ G.interiorPoint_between i
    simp [wallPotential, hbetween] at hwall

/-- At a retained interior node, the hard-wall potential is finite and zero.

Project Koios declaration ID: `FM-ISW-LEM-005`. -/
lemma interiorWallPotential_eq_zero (i : Fin G.interiorCount) :
    wallPotential Q (G.interiorPoint i) = 0 := by
  simp [wallPotential, G.interiorPoint_between i]

/-! ## C. Exact finite energy matrices -/

/-- Centered Dirichlet kinetic matrix with the physical factor `-ℏ²/(2m)`.

Project Koios declaration ID: `FM-ISW-DEF-004`. Matrix entries have energy units (joules in SI). -/
noncomputable def kineticMatrix : Matrix (Fin G.interiorCount) (Fin G.interiorCount) ℂ :=
  (dirichletHamiltonian G.interiorCount G.spacing (-((Constants.ℏ : ℝ) ^ 2 / (2 * Q.m)))).map
    Complex.ofReal

/-- Diagonal multiplication by the finite samples of the hard-wall potential at interior nodes.

Project Koios declaration ID: `FM-ISW-DEF-005`. Conversion to real is used only at the interior nodes,
where `interiorWallPotential_eq_zero` establishes finiteness. The wall values are not entries. -/
noncomputable def potentialMatrix : Matrix (Fin G.interiorCount) (Fin G.interiorCount) ℂ :=
  Matrix.diagonal fun i => (wallPotential Q (G.interiorPoint i)).toReal

/-- The potential representation on the admissible interior grid vanishes.

Project Koios declaration ID: `FM-ISW-LEM-006`. -/
lemma potentialMatrix_eq_zero : G.potentialMatrix = 0 := by
  have hdiag : (fun i : Fin G.interiorCount =>
      ((wallPotential Q (G.interiorPoint i)).toReal : ℂ)) = 0 := by
    funext i
    simp [G.interiorWallPotential_eq_zero]
  rw [potentialMatrix, hdiag]
  exact Matrix.diagonal_zero

/-- The exact finite-difference Hamiltonian is the sum of the two discrete energy terms.

Project Koios declaration ID: `FM-ISW-DEF-006`. This is not a continuum compression identity. -/
noncomputable def hamiltonianMatrix : Matrix (Fin G.interiorCount) (Fin G.interiorCount) ℂ :=
  G.kineticMatrix + G.potentialMatrix

/-- On the infinite well's interior grid the finite Hamiltonian is the kinetic matrix.

Project Koios declaration ID: `FM-ISW-LEM-003`. -/
lemma hamiltonianMatrix_eq_kineticMatrix : G.hamiltonianMatrix = G.kineticMatrix := by
  simp [hamiltonianMatrix, G.potentialMatrix_eq_zero]

variable {well : _root_.QuantumMechanics.InfiniteSquareWell 1} (grid : DirichletGrid well) in
/-- The physically scaled Dirichlet Hamiltonian matrix is Hermitian.

Project Koios declaration ID: `FM-ISW-EVOLUTION-LEM-001`. The stencil has real symmetric entries and the
interior potential is zero. This is not a continuum self-adjointness claim. -/
lemma hamiltonianMatrix_isHermitian : grid.hamiltonianMatrix.IsHermitian := by
  rw [grid.hamiltonianMatrix_eq_kineticMatrix, kineticMatrix]
  apply Matrix.IsHermitian.map _ _ (fun r => by simp)
  exact Matrix.isHermitian_iff_isSymm.2 (dirichletHamiltonian_isSymm _ _ _)

/-!
## D. Proof schematic

```mermaid
flowchart TD
    well["Adopted Physlib mass and ordered walls"]
    grid["Actual interior/full nodes and positive spacing"]
    walls["Hard-wall admissibility equals zero endpoints"]
    stencil["Actual signed finite kinetic matrix and zero interior potential"]
    parent["Constructed Hamiltonian equals that kinetic matrix"]
    hermitian["Real stencil symmetry gives Hermiticity"]
    well --> grid
    grid --> walls
    grid --> stencil
    stencil --> parent
    parent --> hermitian
```
-/

end DirichletGrid
end ProjectKoios.QuantumMechanics.InfiniteSquareWell
