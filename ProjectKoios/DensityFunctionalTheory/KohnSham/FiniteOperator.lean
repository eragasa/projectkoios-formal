/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.DensityFunctionalTheory.KohnSham.AtomicOperator

/-!
# Finite weak equations for the local Kohn--Sham operator

The actual fixed-density operator is compressed using supplied domain-admissible trial functions.

## i. Overview

For a finite family `bᵢ` in the domain of the atomic-unit operator from `AtomicOperator.lean`, define
`Sᵢⱼ = ⟪bᵢ,bⱼ⟫` and `Aᵢⱼ = ⟪bᵢ,H[n]bⱼ⟫`. No complete basis, invariant span, orthogonality,
independence, invertible overlap, or self-consistent solution is inferred. Complex inner products
are conjugate-linear in the first argument. Coefficients use `EuclideanSpace`, not the sup norm.

The generalized equation `Ac = εSc` is exactly equivalent to testing the residual against the
supplied trial functions. A true reconstructed eigenvector satisfies it; the converse is only
weak residual orthogonality, not a continuum eigen-equation or an omitted-space error bound.
This finite reduction is a local mathematical consequence of the operator, not an equation or
basis-discretization claim attributed to the 1965 paper.

## ii. Key results

- `finiteKohnShamOverlap_inner`, `finiteKohnShamHamiltonian_inner`: exact reconstruction entries.
- `finiteKohnShamOverlap_isHermitian`, `finiteKohnShamHamiltonian_isHermitian`: the latter uses
  the measurable-real-potential symmetry theorem.
- `finiteKohnSham_weakEigenproblem_iff`: the precise generalized matrix/weak equation bridge.
- `finiteKohnSham_matrixEquation_of_eigenpair`: the safe strong-to-weak direction.

## iii. Table of contents

- A. Domain-aware reconstruction and matrices
- B. Matrix identities and Hermiticity
- C. Weak eigen-equations
- D. Proof schematic

## iv. References

- Kohn--Sham (1965), DOI `10.1103/PhysRev.140.A1133`, Section II.A (2.6)--(2.9): the continuum
  operator being reduced, not an asserted finite-basis prescription.
- Mathlib at the pinned revision: finite sums, Hilbert inner products, matrices, and `LinearPMap`.

## D. Proof schematic

```mermaid
flowchart TD
    basis["Finite family in actual H[n] core domain<br/>Euclidean coefficients; no orthogonality assumed"]
    construction["DFT-KS-MATRIX-DEF-001/002/003<br/>Domain-safe Jc; actual overlap S and Hamiltonian A<br/>No invertible overlap or invariant span inferred"]
    action["DFT-KS-MATRIX-LEM-001/002<br/>Matrix action equals tested reconstruction<br/>and actual core operator action"]
    hermitian["DFT-KS-MATRIX-LEM-003/004<br/>S Hermitian; A Hermitian if<br/>the real effective potential is a.e. measurable"]
    weak["DFT-KS-MATRIX-LEM-005/006<br/>Ac = εSc iff tested residual vanishes<br/>Strong operator equation implies this condition<br/>No strong converse or nonzero state inferred"]
    basis --> construction
    construction --> action
    construction --> hermitian
    action --> weak
```
-/

@[expose] public section

namespace ProjectKoios.DensityFunctionalTheory.KohnSham

open _root_.QuantumMechanics MeasureTheory
open scoped InnerProductSpace

noncomputable section

variable {ι : Type*} [Fintype ι]
variable (external : Space 3 → ℝ) (εxc : ℝ → ℝ) (density : ContinuumDensity 3)

/-! ## A. Domain-aware reconstruction and matrices -/

/-- Domain-aware reconstruction in the chosen fixed-density KS operator.
Project Koios ID: `DFT-KS-MATRIX-DEF-001`. -/
def finiteKohnShamReconstruct
    (basis : ι → (ldaKohnShamOperator external εxc density).domain)
    (c : EuclideanSpace ℂ ι) : (ldaKohnShamOperator external εxc density).domain :=
  ∑ j, c j • basis j

/-- Overlap matrix; no invertibility or orthogonality is presumed.
Project Koios ID: `DFT-KS-MATRIX-DEF-002`. -/
def finiteKohnShamOverlap
    (basis : ι → (ldaKohnShamOperator external εxc density).domain) : Matrix ι ι ℂ :=
  fun i j => ⟪(basis i : SpaceDHilbertSpace 3), (basis j : SpaceDHilbertSpace 3)⟫_ℂ

/-- Finite Hamiltonian matrix of the actual local KS operator, not a supplied unrelated matrix.
Project Koios ID: `DFT-KS-MATRIX-DEF-003`. -/
def finiteKohnShamHamiltonian
    (basis : ι → (ldaKohnShamOperator external εxc density).domain) : Matrix ι ι ℂ :=
  fun i j => ⟪(basis i : SpaceDHilbertSpace 3),
    ldaKohnShamOperator external εxc density (basis j)⟫_ℂ

/-! ## B. Matrix identities and Hermiticity -/

/-- The overlap action is the inner product with the reconstructed state.
Project Koios ID: `DFT-KS-MATRIX-LEM-001`. -/
lemma finiteKohnShamOverlap_inner
    (basis : ι → (ldaKohnShamOperator external εxc density).domain)
    (c : EuclideanSpace ℂ ι) (i : ι) :
    (finiteKohnShamOverlap external εxc density basis).mulVec (fun j => c j) i =
      ⟪(basis i : SpaceDHilbertSpace 3),
        (finiteKohnShamReconstruct external εxc density basis c : SpaceDHilbertSpace 3)⟫_ℂ := by
  simp [finiteKohnShamOverlap, finiteKohnShamReconstruct, Matrix.mulVec, dotProduct,
    inner_sum, inner_smul_right, mul_comm]

/-- Linearity on the real domain gives the Hamiltonian's tested action.
Project Koios ID: `DFT-KS-MATRIX-LEM-002`. -/
lemma finiteKohnShamHamiltonian_inner
    (basis : ι → (ldaKohnShamOperator external εxc density).domain)
    (c : EuclideanSpace ℂ ι) (i : ι) :
    (finiteKohnShamHamiltonian external εxc density basis).mulVec (fun j => c j) i =
      ⟪(basis i : SpaceDHilbertSpace 3), ldaKohnShamOperator external εxc density
        (finiteKohnShamReconstruct external εxc density basis c)⟫_ℂ := by
  change _ = ⟪(basis i : SpaceDHilbertSpace 3),
    (ldaKohnShamOperator external εxc density).toFun (∑ j, c j • basis j)⟫_ℂ
  simp [finiteKohnShamHamiltonian, Matrix.mulVec, dotProduct, map_sum,
    inner_sum, inner_smul_right, mul_comm]

omit [Fintype ι] in
/-- Hermiticity of the overlap does not imply strict positivity or independence.
Project Koios ID: `DFT-KS-MATRIX-LEM-003`. -/
lemma finiteKohnShamOverlap_isHermitian
    (basis : ι → (ldaKohnShamOperator external εxc density).domain) :
    (finiteKohnShamOverlap external εxc density basis).IsHermitian := by
  apply Matrix.IsHermitian.ext
  intro i j
  change star ⟪(basis j : SpaceDHilbertSpace 3), (basis i : SpaceDHilbertSpace 3)⟫_ℂ =
    ⟪(basis i : SpaceDHilbertSpace 3), (basis j : SpaceDHilbertSpace 3)⟫_ℂ
  exact inner_conj_symm (basis i : SpaceDHilbertSpace 3) (basis j : SpaceDHilbertSpace 3)

omit [Fintype ι] in
/-- Symmetry of the actual operator yields a Hermitian finite Hamiltonian.
Project Koios ID: `DFT-KS-MATRIX-LEM-004`. -/
lemma finiteKohnShamHamiltonian_isHermitian
    (basis : ι → (ldaKohnShamOperator external εxc density).domain)
    (hV : AEStronglyMeasurable (ldaEffectivePotential external εxc density) volume) :
    (finiteKohnShamHamiltonian external εxc density basis).IsHermitian := by
  have hH := ldaKohnShamOperator_isSymmetric external εxc density hV
  apply Matrix.IsHermitian.ext
  intro i j
  change star ⟪(basis j : SpaceDHilbertSpace 3),
    ldaKohnShamOperator external εxc density (basis i)⟫_ℂ =
      ⟪(basis i : SpaceDHilbertSpace 3), ldaKohnShamOperator external εxc density (basis j)⟫_ℂ
  exact (inner_conj_symm (ldaKohnShamOperator external εxc density (basis i))
    (basis j : SpaceDHilbertSpace 3)).trans (hH (basis i) (basis j))

/-! ## C. Weak eigen-equations -/

/-- The generalized matrix equation is equivalent only to residual orthogonality against the
retained trial functions. Project Koios ID: `DFT-KS-MATRIX-LEM-005`. -/
lemma finiteKohnSham_weakEigenproblem_iff
    (basis : ι → (ldaKohnShamOperator external εxc density).domain)
    (c : EuclideanSpace ℂ ι) (energy : ℝ) :
    (finiteKohnShamHamiltonian external εxc density basis).mulVec (fun j => c j) =
        (energy : ℂ) • (finiteKohnShamOverlap external εxc density basis).mulVec (fun j => c j) ↔
      ∀ i, ⟪(basis i : SpaceDHilbertSpace 3), ldaKohnShamOperator external εxc density
          (finiteKohnShamReconstruct external εxc density basis c)⟫_ℂ =
        (energy : ℂ) * ⟪(basis i : SpaceDHilbertSpace 3),
          (finiteKohnShamReconstruct external εxc density basis c : SpaceDHilbertSpace 3)⟫_ℂ := by
  rw [funext_iff]
  simp only [Pi.smul_apply, smul_eq_mul, finiteKohnShamHamiltonian_inner,
    finiteKohnShamOverlap_inner]

/-- A supplied true reconstructed eigenpair gives the generalized matrix equation, not conversely.
Project Koios ID: `DFT-KS-MATRIX-LEM-006`. -/
lemma finiteKohnSham_matrixEquation_of_eigenpair
    (basis : ι → (ldaKohnShamOperator external εxc density).domain)
    (c : EuclideanSpace ℂ ι) (energy : ℝ)
    (heigen : ldaKohnShamOperator external εxc density
        (finiteKohnShamReconstruct external εxc density basis c) =
      (energy : ℂ) •
        (finiteKohnShamReconstruct external εxc density basis c : SpaceDHilbertSpace 3)) :
    (finiteKohnShamHamiltonian external εxc density basis).mulVec (fun j => c j) =
      (energy : ℂ) • (finiteKohnShamOverlap external εxc density basis).mulVec (fun j => c j) := by
  apply (finiteKohnSham_weakEigenproblem_iff external εxc density basis c energy).2
  intro i
  rw [heigen, inner_smul_right]

end
end ProjectKoios.DensityFunctionalTheory.KohnSham
