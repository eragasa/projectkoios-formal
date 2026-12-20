/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.CondensedMatter.QuasiLocal.ChemicalPotential
public import ProjectKoios.Mathematics.Analysis.Matrix.HermitianFunctionalCalculus

/-!
# Gauge invariance of finite-mesh thermal density

Exact joint coordinate changes preserve finite occupation/observable trace pairings.

## i. Overview

A Hermitian retained Hamiltonian gives a one-particle occupation matrix by applying the
Fermi--Dirac function. Its trace pairing with a supplied observable gives a finite-mesh
expectation. The same right-unitary change of coordinates must act on both the Hamiltonian
and the observable. At the identity observable, the trace gives the weighted particle count.

Intended semantic target: PhyslibAlpha, proposed finite-model file
`PhyslibAlpha/CondensedMatter/Bloch/ThermalDensity.lean`,
namespace `CondensedMatter.Bloch`. This local module composes the independent-mode thermal
weight with the native Hermitian matrix calculus. It does not construct the real-space
embedding or a density observable from a calculator's Bloch states. Prospective placement
is not an existing upstream API, contribution or accepted port.

The occupation matrix is one-particle spectral occupation, not a trace-one density matrix
or the normalized Gibbs state on all binary configurations. The definitions accept arbitrary
matrices, but the stated spectral/covariance claims require Hermitian Hamiltonians. No
physical interpretation of generic functional calculus outside that premise is asserted.
The complex trace identity permits an arbitrary complex observable; the mesh definition
explicitly takes its real part rather than proving a supplied observable is Hermitian.

Covariance and count identities allow arbitrary real inverse temperature, chemical potential
and mesh weights. Only the common-root result needs positive absolute temperature,
nonnegative mesh weights and an interior target. Its capacity sums over `K × n`: each fiber
weight repeats once for every spectral mode, with multiplicity, without spin or mesh
normalization. Empty algebraic carriers do not meet a positive interior-capacity premise.
The fixed finite sample inventory carries no topology or smoothness assumption. Both
factors use the same exact right conjugation on the same retained fiber; no projector,
real-space embedding, interpolant, truncation, material binding or runtime data is selected.

## ii. Key results

- `fermiOccupationMatrix_rightConjugation`: occupation matrix covariance.
- `finiteMeshThermalExpectation_rightConjugation`: invariance of weighted trace expectations.
- `existsUnique_common_chemicalPotential_atTemperature`: both gauges have the same unique
  chemical potential for a prescribed interior mean count.

## iii. Table of contents

- A. Proof schematic

## iv. References

Mathlib `Matrix.IsHermitian.cfc_eq` and `Matrix.trace_mul_cycle`, the local rectangular
intertwining lemma, and `ChemicalPotential.lean` for the scalar count theorem. The full
local derivation is
`proofs/CondensedMatter/CM-THERMAL-DENSITY-THM-003-common-chemical-potential.tex`.

## A. Proof schematic

```mermaid
flowchart TD
    U[Unitary change of retained coordinates] --> C[Occupation matrix covariance]
    F[Finite spectral functional calculus] --> C
    C --> D[Jointly conjugate the observable and occupation]
    D --> X[Cyclic trace cancels the gauge]
    X --> M[Finite weighted density invariance]
    X --> N[Identity observable gives gauge independent count]
    E[Weighted count over eigenenergies] --> N
    N --> K[Same unique chemical potential]
    V[Nonnegative weights, interior target and positive temperature] --> K
```
-/

@[expose] public section

open scoped BigOperators Matrix

namespace ProjectKoios.CondensedMatter.Bloch

open ProjectKoios.CondensedMatter.QuasiLocal

variable {K n : Type*} [Fintype n] [DecidableEq n]

/--
one-particle occupation on a represented finite fiber,
using the real Fermi--Dirac spectral function on its Hermitian Hamiltonian.

It is not the
normalized Gibbs state on binary many-body configurations.

Project Koios declaration ID: `CM-THERMAL-DENSITY-DEF-001`.
-/
noncomputable def fermiOccupationMatrix (β μ : ℝ) (H : Matrix n n ℂ) : Matrix n n ℂ :=
  cfc (fermiOccupation β μ) H

/--
changing retained coordinates by a right unitary
conjugates the occupation matrix in the same direction.

This concerns exact same-space
representations, not a change of the retained projector.

Project Koios declaration ID: `CM-THERMAL-DENSITY-THM-001`.
-/
theorem fermiOccupationMatrix_rightConjugation
    (β μ : ℝ) (U : Matrix.unitaryGroup n ℂ) (H : Matrix n n ℂ) (hH : H.IsHermitian) :
    fermiOccupationMatrix β μ ((U : Matrix n n ℂ)ᴴ * H * (U : Matrix n n ℂ)) =
      (U : Matrix n n ℂ)ᴴ * fermiOccupationMatrix β μ H * (U : Matrix n n ℂ) := by
  let V : Matrix n n ℂ := U
  have hL : Vᴴ * V = 1 := Matrix.mem_unitaryGroup_iff'.mp U.property
  have hR : V * Vᴴ = 1 := Matrix.mem_unitaryGroup_iff.mp U.property
  have hA := Matrix.isHermitian_conjTranspose_mul_mul V hH
  have hI : H * V = V * (Vᴴ * H * V) := by
    simp only [Matrix.mul_assoc, ← Matrix.mul_assoc V Vᴴ, hR, Matrix.one_mul]
  have hc := ProjectKoios.Matrix.IsHermitian.cfc_mul_eq_mul_cfc_of_intertwine
    hH hA V hI (fermiOccupation β μ)
  change cfc _ (Vᴴ * H * V) = Vᴴ * cfc _ H * V
  calc
    _ = (Vᴴ * V) * cfc (fermiOccupation β μ) (Vᴴ * H * V) := by rw [hL, Matrix.one_mul]
    _ = Vᴴ * (cfc (fermiOccupation β μ) H * V) := by rw [Matrix.mul_assoc, ← hc]
    _ = _ := (Matrix.mul_assoc _ _ _).symm

/--
a simultaneous right conjugation of the Hamiltonian
and a supplied observable leaves their thermal trace pairing unchanged.

The pairing
is written as a complex trace; an actual Hermitian density observable is supplied externally.

Project Koios declaration ID: `CM-THERMAL-DENSITY-LEM-001`.
-/
lemma trace_fermiOccupationMatrix_mul_rightConjugation
    (β μ : ℝ) (U : Matrix.unitaryGroup n ℂ) (H D : Matrix n n ℂ) (hH : H.IsHermitian) :
    Matrix.trace (fermiOccupationMatrix β μ ((U : Matrix n n ℂ)ᴴ * H * (U : Matrix n n ℂ)) *
      ((U : Matrix n n ℂ)ᴴ * D * (U : Matrix n n ℂ))) =
      Matrix.trace (fermiOccupationMatrix β μ H * D) := by
  let V : Matrix n n ℂ := U
  have hR : V * Vᴴ = 1 := Matrix.mem_unitaryGroup_iff.mp U.property
  rw [fermiOccupationMatrix_rightConjugation β μ U H hH]
  let R := fermiOccupationMatrix β μ H
  change Matrix.trace ((Vᴴ * R * V) * (Vᴴ * D * V)) = Matrix.trace (R * D)
  have hprod : (Vᴴ * R * V) * (Vᴴ * D * V) = Vᴴ * (R * D) * V := by
    simp only [Matrix.mul_assoc, ← Matrix.mul_assoc V Vᴴ, hR, Matrix.one_mul]
  rw [hprod, Matrix.trace_mul_cycle, hR, Matrix.one_mul]

variable [Fintype K]

/--
weighted real trace pairing of a fiber occupation
and observable on a finite mesh.

A density at a point or integrated in a region requires
the corresponding supplied observable. The definition chooses no momentum or spin weights.

Project Koios declaration ID: `CM-THERMAL-DENSITY-DEF-002`.
-/
noncomputable def finiteMeshThermalExpectation (β μ : ℝ) (w : K → ℝ)
    (H D : K → Matrix n n ℂ) : ℝ :=
  ∑ k, w k * (Matrix.trace (fermiOccupationMatrix β μ (H k) * D k)).re

/--
a pointwise unitary gauge leaves the finite-mesh
thermal expectation unchanged when the observable is transformed with the Hamiltonian.

The identity holds at fixed inverse temperature, chemical potential, and mesh weights.

Project Koios declaration ID: `CM-THERMAL-DENSITY-THM-002`.
-/
theorem finiteMeshThermalExpectation_rightConjugation
    (β μ : ℝ) (w : K → ℝ) (H D : K → Matrix n n ℂ) (hH : ∀ k, (H k).IsHermitian)
    (U : K → Matrix.unitaryGroup n ℂ) :
    finiteMeshThermalExpectation β μ w
      (fun k => (U k : Matrix n n ℂ)ᴴ * H k * (U k : Matrix n n ℂ))
      (fun k => (U k : Matrix n n ℂ)ᴴ * D k * (U k : Matrix n n ℂ)) =
      finiteMeshThermalExpectation β μ w H D := by
  unfold finiteMeshThermalExpectation
  apply Finset.sum_congr rfl
  intro k _
  rw [trace_fermiOccupationMatrix_mul_rightConjugation β μ (U k) (H k) (D k) (hH k)]

/--
identity-observable trace counts the weighted spectral
occupations with multiplicity, assigning the fiber's weight to each eigenvalue at that fiber.

This is the exact bridge to the scalar chemical-potential equation.

Project Koios declaration ID: `CM-THERMAL-DENSITY-LEM-002`.
-/
lemma finiteMeshThermalExpectation_one_eq_meanOccupationCount
    (β μ : ℝ) (w : K → ℝ) (H : K → Matrix n n ℂ) (hH : ∀ k, (H k).IsHermitian) :
    finiteMeshThermalExpectation β μ w H (fun _ => 1) =
      meanOccupationCount β (fun p : K × n => (hH p.1).eigenvalues p.2) (fun p => w p.1) μ := by
  unfold finiteMeshThermalExpectation meanOccupationCount
  rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro k _
  rw [Matrix.mul_one, fermiOccupationMatrix, (hH k).cfc_eq, Matrix.IsHermitian.cfc,
    Unitary.conjStarAlgAut_apply, Matrix.trace_mul_cycle, Unitary.coe_star_mul_self,
    Matrix.one_mul, Matrix.trace_diagonal, Complex.re_sum, Finset.mul_sum]
  simp [Function.comp_def]

/--
two exact gauges of the same finite Hermitian mesh
share a unique chemical potential for the same interior mean particle count at positive
physical temperature.

All eigenmodes at one momentum carry the same given mesh weight.

Project Koios declaration ID: `CM-THERMAL-DENSITY-THM-003`.
-/
theorem existsUnique_common_chemicalPotential_atTemperature
    (kB : BoltzmannConstant) (T : Temperature) (hT : 0 < T.val)
    (w : K → ℝ) (hw : ∀ k, 0 ≤ w k) (H : K → Matrix n n ℂ) (hH : ∀ k, (H k).IsHermitian)
    (U : K → Matrix.unitaryGroup n ℂ) (N : ℝ) (hN : N ∈ Set.Ioo 0 (∑ p : K × n, w p.1)) :
    ∃! μ, finiteMeshThermalExpectation (T.β kB : ℝ) μ w H (fun _ => 1) = N ∧
      finiteMeshThermalExpectation (T.β kB : ℝ) μ w
        (fun k => (U k : Matrix n n ℂ)ᴴ * H k * (U k : Matrix n n ℂ)) (fun _ => 1) = N := by
  obtain ⟨μ, hμ, hunique⟩ := existsUnique_chemicalPotential_atTemperature kB T hT
    (fun p : K × n => (hH p.1).eigenvalues p.2) (fun p => w p.1) (fun p => hw p.1) N hN
  have hg (ν : ℝ) : finiteMeshThermalExpectation (T.β kB : ℝ) ν w
        (fun k => (U k : Matrix n n ℂ)ᴴ * H k * (U k : Matrix n n ℂ)) (fun _ => 1) =
      finiteMeshThermalExpectation (T.β kB : ℝ) ν w H (fun _ => 1) := by
    have hU (k : K) : (U k : Matrix n n ℂ)ᴴ * (U k : Matrix n n ℂ) = 1 :=
      Matrix.mem_unitaryGroup_iff'.mp (U k).property
    simpa only [Matrix.mul_one, hU] using
      finiteMeshThermalExpectation_rightConjugation (T.β kB : ℝ) ν w H (fun _ => 1) hH U
  have hc (ν : ℝ) := finiteMeshThermalExpectation_one_eq_meanOccupationCount
    (T.β kB : ℝ) ν w H hH
  exact ⟨μ, ⟨(hc μ).trans hμ, (hg μ).trans ((hc μ).trans hμ)⟩,
    fun ν hν => hunique ν ((hc ν).symm.trans hν.1)⟩

end ProjectKoios.CondensedMatter.Bloch
