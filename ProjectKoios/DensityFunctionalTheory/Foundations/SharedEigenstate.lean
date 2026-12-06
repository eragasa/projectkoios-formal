/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Constructions.Pi
public import ProjectKoios.QuantumMechanics.Operator.SharedEigenstate

/-!
# Almost-everywhere potential shifts from a shared eigenstate

An explicit separated-potential binding turns shared-eigenstate cancellation into a one-body
potential shift and its particle-count energy shift.

## i. Overview

The shared-state step immediately before the variational inequalities in Hohenberg and Kohn's
first argument is reduced here to checked operator algebra and finite-product measure theory.
For a positive coordinate count `n`, the conclusion is `v₁ = v₂ + c` almost everywhere with
`E₁ - E₂ = n * c`.

The operator carrier and maximal multiplication potentials are the adopted Physlib APIs.
A supplied coordinate map from `Fin n → Position` into `Space d` must be quasi-measure-preserving,
and the difference of the two configuration potentials must equal the separated sum of one-body
potential differences a.e. These are explicit geometric and potential-action bindings, not an
implicit identification of `Space d` with a many-electron configuration space.

The common eigenstate is assumed nonzero a.e. This assumption is not derived from normalization
or from unique continuation. The lemmas construct no Coulomb Hamiltonian, antisymmetric/spin
sector, physical ray quotient, density pairing, ground state, or admissible-potential class.
They do not discharge the pointwise, model-wide shared-ground-state hypothesis of the established
`HohenbergKohn.lean` theorem. A concrete realization still needs those missing bindings and an
appropriate a.e.-to-pointwise bridge if a pointwise conclusion is desired.

Maintain this a.e. output as the continuum recovery interface, rather than cloning the pointwise
variational theorem into a parallel analytic track. A future concrete electronic application may
import both this generic mechanism and a proved UCP/nonvanishing realization; this module must
not depend on that application or a particular continuation proof. Pointwise recovery remains an
optional, separately justified regularity/representative bridge, not an inferred UCP consequence.

## ii. Key results

- `exists_ae_potentialShift_of_ae_separated_sum`: extract the one-body shift and its sum.
- `exists_ae_potentialShift_of_sharedEigenstate`: derive that sum identity from actual domain-valued
  eigenvalue equations and explicit a.e. nonvanishing.

## iii. Table of contents

- A. One-body potential shift from a separated sum
- B. Shared-eigenstate operator bridge
- C. Proof schematic

## iv. References

- [HohenbergKohn1964] P. Hohenberg and W. Kohn, “Inhomogeneous Electron Gas,” *Physical Review*
  136, B864–B871 (1964), DOI `10.1103/PhysRev.136.B864`, Part I, §1, B865/PDF2, the
  shared-Schrödinger-state step immediately before the two strict variational inequalities.
  This is a conditional operator/measure-theoretic reduction of that step, not a full source-model
  formalization. It uses no partial-summation or response-kernel approximation.
- `ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Constructions.Pi`: source-neutral
  finite-product rigidity, mirroring Mathlib's indexed-product-measure subject. Declaration
  namespaces and the proved a.e. recovery propositions are unchanged by the path alignment.
- `ProjectKoios.QuantumMechanics.Operator.SharedEigenstate`: domain-aware potential cancellation.

## A. One-body potential shift from a separated sum
-/

@[expose] public section

open MeasureTheory Filter
open scoped BigOperators LinearPMap

namespace ProjectKoios.DensityFunctionalTheory.Foundations

variable {Position : Type*} [MeasurableSpace Position]
variable {μ : Measure Position} [SigmaFinite μ] [NeZero μ]

/--
An a.e. constant separated difference of one-body potentials gives their a.e. additive shift.

Project Koios declaration ID: `DFT-HK-SHARED-LEM-001`.

## Mathematical statement

If `0 < n` and `∑ i, (v₁ (x i) - v₂ (x i)) = C` a.e. for the full product measure, then some
`c` satisfies `v₁ = v₂ + c` a.e. and `C = n * c`.

The positive count and nonzero sigma-finite common measure are explicit. No spatial regularity
is assumed that could upgrade a.e. equality to pointwise equality.
-/
lemma exists_ae_potentialShift_of_ae_separated_sum {n : ℕ} (hn : 0 < n)
    {v₁ v₂ : Position → ℝ} {C : ℝ}
    (hsum : ∀ᵐ x ∂Measure.pi (fun _ : Fin n => μ), ∑ i, (v₁ (x i) - v₂ (x i)) = C) :
    ∃ c : ℝ, (∀ᵐ x ∂μ, v₁ x = v₂ x + c) ∧ C = (n : ℝ) * c := by
  obtain ⟨c, hc, hC⟩ :=
    ProjectKoios.MeasureTheory.exists_ae_eq_const_of_ae_fin_sum_eq_const
      (μ := μ) (w := fun x => v₁ x - v₂ x) (C := C) hn hsum
  refine ⟨c, ?_, hC⟩
  filter_upwards [hc] with x hx
  calc
    v₁ x = c + v₂ x := sub_eq_iff_eq_add.mp hx
    _ = v₂ x + c := add_comm _ _

/-!
## B. Shared-eigenstate operator bridge
-/

variable {d n : ℕ} {ν : Measure (Space d)} {W₁ W₂ : Space d → ℝ}

local notation "H" => _root_.QuantumMechanics.SpaceDHilbertSpace d ν
local notation "M₁" =>
  _root_.QuantumMechanics.SpaceDHilbertSpace.mulOperator ν (fun x => (W₁ x : ℂ))
local notation "M₂" =>
  _root_.QuantumMechanics.SpaceDHilbertSpace.mulOperator ν (fun x => (W₂ x : ℂ))

/--
A nonvanishing shared eigenstate determines one-body potentials up to an a.e. constant shift.

Project Koios declaration ID: `DFT-HK-SHARED-LEM-002`.

## Assumptions

* `hcoordinates` transports a.e. operator conclusions to the supplied product configurations.
* `hseparated` identifies the configuration-potential difference with the sum of the one-body
  differences. It does not assume potential uniqueness.
* `hT`, `hW₁`, `hW₂` and the eigenvalue equations concern the actual partial-map sums.
* `hnonzero` supplies a.e. nonvanishing; proving it from a concrete Hamiltonian remains external.

## Conclusion

There is one real shift `c` with `v₁ = v₂ + c` a.e. and `E₁ - E₂ = n * c`. The output is an
explicit witness with its energy-shift identity, rather than the existing pointwise potential
setoid. Ground-state or density equality is not inferred from an eigenvalue equation.
-/
lemma exists_ae_potentialShift_of_sharedEigenstate (hn : 0 < n)
    (coordinates : (Fin n → Position) → Space d)
    (hcoordinates : QuasiMeasurePreserving coordinates (Measure.pi (fun _ : Fin n => μ)) ν)
    {v₁ v₂ : Position → ℝ}
    (hseparated : ∀ᵐ x ∂Measure.pi (fun _ : Fin n => μ),
      W₁ (coordinates x) - W₂ (coordinates x) = ∑ i, (v₁ (x i) - v₂ (x i)))
    (T : H →ₗ.[ℂ] H) (ψ : H) {E₁ E₂ : ℝ}
    (hT : ψ ∈ T.domain) (hW₁ : ψ ∈ (M₁).domain) (hW₂ : ψ ∈ (M₂).domain)
    (heig₁ : (T + M₁) ⟨ψ, ⟨hT, hW₁⟩⟩ = (E₁ : ℂ) • ψ)
    (heig₂ : (T + M₂) ⟨ψ, ⟨hT, hW₂⟩⟩ = (E₂ : ℂ) • ψ)
    (hnonzero : ∀ᵐ x ∂ν, ψ x ≠ 0) :
    ∃ c : ℝ, (∀ᵐ x ∂μ, v₁ x = v₂ x + c) ∧ E₁ - E₂ = (n : ℝ) * c := by
  have hconfiguration := hcoordinates.ae
    (ProjectKoios.QuantumMechanics.SpaceDHilbertSpace.sharedEigenstate_potential_sub_eq_ae
      T ψ hT hW₁ hW₂ heig₁ heig₂ hnonzero)
  apply exists_ae_potentialShift_of_ae_separated_sum hn
  filter_upwards [hconfiguration, hseparated] with x hx hsep
  exact hsep.symm.trans hx

/-!
## C. Proof schematic

```mermaid
flowchart TD
    operator["Common-domain partial sums<br/>shared eigenstate and a.e. nonvanishing"]
    cancellation["QM-SHARED-EIGENSTATE-LEM-003<br/>configuration potential difference<br/>equals the energy shift a.e."]
    binding["Use supplied coordinate map<br/>quasi-measure preservation<br/>separated potential action"]
    separated["DFT-HK-SHARED-LEM-001<br/>use supplied positive count<br/>and product-measure rigidity"]
    result["DFT-HK-SHARED-LEM-002<br/>v1 = v2 + c a.e.; E1 - E2 = n c"]
    operator --> cancellation
    cancellation --> binding
    binding --> separated
    separated --> result
```
-/

end ProjectKoios.DensityFunctionalTheory.Foundations
