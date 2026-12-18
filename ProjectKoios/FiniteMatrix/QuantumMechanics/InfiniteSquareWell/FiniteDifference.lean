/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.FiniteMatrix.FiniteDifference.CenteredDirichlet1D
public import Mathlib.Data.Matrix.Basis

/-!
# Spectrum-independent PIAB1D stencil and boundary construction

Actual signed finite matrices and explicit corner perturbations precede every mode analysis.

## i. Overview

This construction owner defines the scaled real Dirichlet stencil and a separately declared cyclic
corner closure. It imports only the source-neutral centered stencil and native matrix foundations,
not the legacy exponential, Dirichlet-mode or twisted-cycle analysis chain. The three unchanged
complexification/periodic comparison results now belong to `Spectrum`, keeping their established
names, IDs, propositions and proofs. The closure difference is not a continuum potential.

Prospective physical placement is PhyslibAlpha `QuantumMechanics/InfiniteSquareWell/FiniteDifference`,
namespace `QuantumMechanics.InfiniteSquareWell`; metadata and source bindings remain local. The
actual adopted construction and unit-aware factory consume this layer without spectral imports.

## ii. Key results

- `dirichletHamiltonian`: actual signed real centered Dirichlet matrix.
- `dirichletHamiltonian_isSymm`: symmetry inherited from the independently constructed stencil.
- `dirichlet_sub_cyclicClosure`: the exact declared corner perturbation, not boundary equivalence.
- `cyclicCornerCoupling_apply_eq_zero`: its exact off-corner support.

## iii. Table of contents

- A. Proof schematic

## iv. References

- Existing source-neutral `FiniteMatrix/FiniteDifference/CenteredDirichlet1D.lean`,
  `QM-FD-DEF-002` and `QM-FD-THM-001`: actual centered stencil and symmetry.
- Pinned Mathlib `Data/Matrix/Basis.lean`: native single-entry matrices and transpose identities.
- The preserved spectral/periodic comparison statements are downstream in `Spectrum.lean`;
  no source proposition or boundary convention is strengthened by this import separation.

## A. Proof schematic

```mermaid
flowchart TD
    stencil["Independently defined centered Dirichlet matrix"]
    parent["Signed scaled finite Hamiltonian"]
    symmetry["Real matrix symmetry"]
    corners["Explicit distinct first/last corner entries"]
    closure["Declared cyclic closure of a supplied matrix"]
    difference["Exact negative corner difference and off-corner zero support"]
    stencil --> parent
    parent --> symmetry
    corners --> closure
    corners --> difference
    closure --> difference
```

The Hamiltonian uses no desired eigenvalues or eigenvectors. Algebraic parameters are unrestricted
here; the adopted physical consumer separately proves positive spacing/mass. Corner coordinates use
size N + 2 so endpoints are distinct. No periodic condition is inferred from geometry, and no
continuum realization, sampling, solver identity or floating-point execution is supplied.
-/

@[expose] public section

namespace ProjectKoios.QuantumMechanics.Piab1d

open ProjectKoios.QuantumMechanics.FiniteDifference

/-- Scale the actual centered real Dirichlet stencil by the supplied kinetic coefficient.

Project Koios declaration ID: `PIAB1D-FD-DEF-001`.

The spacing and coefficient are unrestricted real parameters here, with Lean's totalized division;
the adopted physical model separately supplies positive spacing and its signed kinetic scale. -/
noncomputable def dirichletHamiltonian (N : ℕ) (h kineticScale : ℝ) :
    Matrix (Fin N) (Fin N) ℝ :=
  kineticScale • centeredDirichletLaplacian1D N h

/-- The signed finite Hamiltonian is symmetric because its actual centered stencil is symmetric.

Project Koios declaration ID: `PIAB1D-FD-THM-001`.

No positivity or nonzero scale/spacing hypothesis is needed for this real matrix identity. -/
theorem dirichletHamiltonian_isSymm (N : ℕ) (h kineticScale : ℝ) :
    (dirichletHamiltonian N h kineticScale).IsSymm := by
  exact (centeredDirichletLaplacian1D_isSymm N h).smul kineticScale

/-- Couple the first and last finite coordinates by the same real corner coefficient.

Project Koios declaration ID: `PIAB1D-BOUNDARY-DEF-001`.

Size N + 2 makes the two endpoints distinct, including N = 0. This constructs a corner matrix;
it does not impose periodic semantics on any independently supplied Hamiltonian. -/
def cyclicCornerCoupling (N : ℕ) (coupling : ℝ) :
    Matrix (Fin (N + 2)) (Fin (N + 2)) ℝ :=
  Matrix.single 0 (Fin.last (N + 1)) coupling +
    Matrix.single (Fin.last (N + 1)) 0 coupling

/-- Equal real coefficients at the two oriented corners make the corner matrix symmetric.

Project Koios declaration ID: `PIAB1D-BOUNDARY-LEM-001`.

The coefficient may vanish; only transpose symmetry of this explicit matrix is asserted. -/
lemma cyclicCornerCoupling_isSymm (N : ℕ) (coupling : ℝ) :
    (cyclicCornerCoupling N coupling).IsSymm := by
  rw [Matrix.IsSymm]
  simp [cyclicCornerCoupling, Matrix.transpose_add, Matrix.transpose_single, add_comm]

/-- Add the declared first/last corner perturbation to a supplied finite matrix.

Project Koios declaration ID: `PIAB1D-BOUNDARY-DEF-002`.

This is an algebraic closure construction. A comparison with a particular periodic operator is
proved separately downstream, not assumed of the supplied matrix. -/
def cyclicClosure (N : ℕ) (H : Matrix (Fin (N + 2)) (Fin (N + 2)) ℝ)
    (coupling : ℝ) : Matrix (Fin (N + 2)) (Fin (N + 2)) ℝ :=
  H + cyclicCornerCoupling N coupling

/-- Subtracting the declared closure leaves exactly the negative corner perturbation.

Project Koios declaration ID: `PIAB1D-BOUNDARY-THM-001`.

The supplied matrix need not be symmetric. The identity describes this explicit boundary change,
not a representation-independent continuum potential. -/
theorem dirichlet_sub_cyclicClosure
    (N : ℕ) (H : Matrix (Fin (N + 2)) (Fin (N + 2)) ℝ) (coupling : ℝ) :
    H - cyclicClosure N H coupling = -cyclicCornerCoupling N coupling := by
  simp [cyclicClosure]

/-- The explicit corner matrix vanishes at every pair outside its two oriented corner positions.

Project Koios declaration ID: `PIAB1D-BOUNDARY-THM-002`.

Each exclusion hypothesis removes one corner. This is exact matrix support, including zero
coupling, rather than an asymptotic boundary-error estimate. -/
theorem cyclicCornerCoupling_apply_eq_zero
    (N : ℕ) (coupling : ℝ) (i j : Fin (N + 2))
    (h₁ : ¬(i = 0 ∧ j = Fin.last (N + 1)))
    (h₂ : ¬(i = Fin.last (N + 1) ∧ j = 0)) :
    cyclicCornerCoupling N coupling i j = 0 := by
  have hlast0 : Fin.last (N + 1) ≠ (0 : Fin (N + 2)) := by
    intro h
    have hval := congrArg Fin.val h
    simp at hval
  simp only [cyclicCornerCoupling, Matrix.add_apply, Matrix.single_apply]
  by_cases hi0 : i = 0
  · subst i
    have hjlast : j ≠ Fin.last (N + 1) := by
      intro h
      exact h₁ ⟨rfl, h⟩
    simp [Ne.symm hjlast, hlast0]
  · by_cases hilast : i = Fin.last (N + 1)
    · subst i
      have hj0 : j ≠ 0 := by
        intro h
        exact h₂ ⟨rfl, h⟩
      simp [Ne.symm hj0, Ne.symm hlast0]
    · simp [Ne.symm hi0, Ne.symm hilast]


end ProjectKoios.QuantumMechanics.Piab1d
