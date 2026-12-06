/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Physlib.QuantumMechanics.Operators.Multiplication
import Mathlib.Tactic.Abel

/-!
# Potential differences determined by a shared eigenstate

Shared eigenstates of two partial operator sums constrain their scalar multiplication potentials.

## i. Overview

The carrier is Physlib's `SpaceDHilbertSpace d μ`; potentials use its maximal `mulOperator`.
For the same partial linear map `T`, consider `T + M(V₁)` and `T + M(V₂)`. The supplied vector
lies in `T.domain` and in both maximal multiplication domains. Its two eigenvalue equations then
imply `(V₁ - V₂) ψ = (E₁ - E₂) ψ` almost everywhere.

Only the final cancellation step assumes that the representative of `ψ` is nonzero almost
everywhere. Normalization is not used and would not imply that assumption. `d` is a supplied
configuration dimension, not a particle count. Eigenvalues are supplied real numbers.

This is algebra on actual domain-valued operator sums. It supplies neither a differential action
for `T`, a selected self-adjoint realization, nor a transfer to closures or quadratic-form sums.
No symmetry, ground-state, existence, or unique-continuation conclusion is asserted.

## ii. Key results

- `sharedEigenstate_mulOperator_sub_eq_smul`: exact difference identity in the Hilbert space.
- `sharedEigenstate_residual_ae`: representative-safe multiplication identity before cancellation.
- `sharedEigenstate_potential_sub_eq_ae`: potential difference equals the energy difference a.e.

## iii. Table of contents

- A. Common-domain operator cancellation
- B. Almost-everywhere action and nonvanishing
- C. Proof schematic

## iv. References

- Physlib `QuantumMechanics.Operators.Multiplication`: maximal domains and `mulOperator_apply_ae`.
- Mathlib `LinearAlgebra.LinearPMap`: domain intersections for partial-map addition.
- Mathlib `MeasureTheory.Function.LpSpace.Basic`: a.e. representative identities for linear operations.

## A. Common-domain operator cancellation
-/

@[expose] public section

open MeasureTheory Filter
open scoped LinearPMap

namespace ProjectKoios.QuantumMechanics.SpaceDHilbertSpace

variable {d : ℕ} {μ : Measure (Space d)} {V₁ V₂ : Space d → ℝ}

local notation "H" => _root_.QuantumMechanics.SpaceDHilbertSpace d μ
local notation "M₁" =>
  _root_.QuantumMechanics.SpaceDHilbertSpace.mulOperator μ (fun x => (V₁ x : ℂ))
local notation "M₂" =>
  _root_.QuantumMechanics.SpaceDHilbertSpace.mulOperator μ (fun x => (V₂ x : ℂ))

/--
The common partial operator cancels between two eigenvalue equations on the same vector.

Project Koios declaration ID: `QM-SHARED-EIGENSTATE-LEM-001`.

## Assumptions

`hT`, `hV₁`, and `hV₂` are actual domain memberships. Their conjunctions put `ψ` in the domains
of the two partial-map sums. The two eigenvalue equations are supplied, not inferred from
symmetry, normalization, or a formal differential expression. The vector may vanish.
-/
lemma sharedEigenstate_mulOperator_sub_eq_smul (T : H →ₗ.[ℂ] H) (ψ : H) {E₁ E₂ : ℝ}
    (hT : ψ ∈ T.domain) (hV₁ : ψ ∈ (M₁).domain) (hV₂ : ψ ∈ (M₂).domain)
    (heig₁ : (T + M₁) ⟨ψ, ⟨hT, hV₁⟩⟩ = (E₁ : ℂ) • ψ)
    (heig₂ : (T + M₂) ⟨ψ, ⟨hT, hV₂⟩⟩ = (E₂ : ℂ) • ψ) :
    M₁ ⟨ψ, hV₁⟩ - M₂ ⟨ψ, hV₂⟩ = ((E₁ - E₂ : ℝ) : ℂ) • ψ := by
  have h₁ : T ⟨ψ, hT⟩ + M₁ ⟨ψ, hV₁⟩ = (E₁ : ℂ) • ψ := heig₁
  have h₂ : T ⟨ψ, hT⟩ + M₂ ⟨ψ, hV₂⟩ = (E₂ : ℂ) • ψ := heig₂
  calc
    _ = (T ⟨ψ, hT⟩ + M₁ ⟨ψ, hV₁⟩) -
        (T ⟨ψ, hT⟩ + M₂ ⟨ψ, hV₂⟩) := by abel
    _ = (E₁ : ℂ) • ψ - (E₂ : ℂ) • ψ := by rw [h₁, h₂]
    _ = ((E₁ - E₂ : ℝ) : ℂ) • ψ := by rw [Complex.ofReal_sub, sub_smul]

/-!
## B. Almost-everywhere action and nonvanishing
-/

/--
A shared eigenstate satisfies the potential-difference multiplication equation almost everywhere.

Project Koios declaration ID: `QM-SHARED-EIGENSTATE-LEM-002`.

The conclusion is valid before any nonvanishing assumption. It uses the maximal multiplication
operator's actual a.e. action and Mathlib's `Lp` subtraction representative identity.
-/
lemma sharedEigenstate_residual_ae (T : H →ₗ.[ℂ] H) (ψ : H) {E₁ E₂ : ℝ}
    (hT : ψ ∈ T.domain) (hV₁ : ψ ∈ (M₁).domain) (hV₂ : ψ ∈ (M₂).domain)
    (heig₁ : (T + M₁) ⟨ψ, ⟨hT, hV₁⟩⟩ = (E₁ : ℂ) • ψ)
    (heig₂ : (T + M₂) ⟨ψ, ⟨hT, hV₂⟩⟩ = (E₂ : ℂ) • ψ) :
    ∀ᵐ x ∂μ, ((V₁ x - V₂ x : ℝ) : ℂ) * ψ x = ((E₁ - E₂ : ℝ) : ℂ) * ψ x := by
  have hvec := sharedEigenstate_mulOperator_sub_eq_smul T ψ hT hV₁ hV₂ heig₁ heig₂
  filter_upwards [_root_.QuantumMechanics.SpaceDHilbertSpace.mulOperator_apply_ae ⟨ψ, hV₁⟩,
    _root_.QuantumMechanics.SpaceDHilbertSpace.mulOperator_apply_ae ⟨ψ, hV₂⟩,
    Lp.coeFn_sub (M₁ ⟨ψ, hV₁⟩) (M₂ ⟨ψ, hV₂⟩),
    _root_.QuantumMechanics.SpaceDHilbertSpace.coeFn_smul ((E₁ - E₂ : ℝ) : ℂ) ψ]
      with x h₁ h₂ hsub hsmul
  have hx := congrArg (fun f : H => f x) hvec
  rw [hsub, hsmul] at hx
  simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul] at hx h₁ h₂
  rw [h₁, h₂] at hx
  simpa only [Complex.ofReal_sub, sub_mul, Pi.mul_apply] using hx

/--
An a.e. nonvanishing shared eigenstate fixes the potential difference to the energy difference a.e.

Project Koios declaration ID: `QM-SHARED-EIGENSTATE-LEM-003`.

## Mathematical statement

For the actual partial sums `T + M(V₁)` and `T + M(V₂)`, the shared eigenvector and the supplied
nonvanishing assumption imply `V₁ - V₂ = E₁ - E₂` almost everywhere.

## Scope

`hnonzero` is an ordinary explicit hypothesis. A concrete unique-continuation or other
nonvanishing argument must establish it before this lemma can supply physical potential
uniqueness. The conclusion is a.e.; no pointwise equality or regular representative is inferred.
-/
lemma sharedEigenstate_potential_sub_eq_ae (T : H →ₗ.[ℂ] H) (ψ : H) {E₁ E₂ : ℝ}
    (hT : ψ ∈ T.domain) (hV₁ : ψ ∈ (M₁).domain) (hV₂ : ψ ∈ (M₂).domain)
    (heig₁ : (T + M₁) ⟨ψ, ⟨hT, hV₁⟩⟩ = (E₁ : ℂ) • ψ)
    (heig₂ : (T + M₂) ⟨ψ, ⟨hT, hV₂⟩⟩ = (E₂ : ℂ) • ψ)
    (hnonzero : ∀ᵐ x ∂μ, ψ x ≠ 0) :
    ∀ᵐ x ∂μ, V₁ x - V₂ x = E₁ - E₂ := by
  filter_upwards [sharedEigenstate_residual_ae T ψ hT hV₁ hV₂ heig₁ heig₂, hnonzero]
    with x hx hn
  exact Complex.ofReal_injective (mul_right_cancel₀ hn hx)

/-!
## C. Proof schematic

```mermaid
flowchart TD
    domain["Common-domain eigenvalue equations"]
    vector["QM-SHARED-EIGENSTATE-LEM-001<br/>common operator cancels in L2"]
    residual["QM-SHARED-EIGENSTATE-LEM-002<br/>multiplication residual a.e."]
    nonzero["Supplied<br/>a.e. nonvanishing"]
    result["QM-SHARED-EIGENSTATE-LEM-003<br/>potential difference a.e."]
    domain --> vector
    vector --> residual
    residual --> result
    nonzero --> result
```
-/

end ProjectKoios.QuantumMechanics.SpaceDHilbertSpace
