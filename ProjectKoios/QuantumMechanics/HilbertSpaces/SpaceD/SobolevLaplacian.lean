/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.SobolevLaplacian
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.LocalSobolev
public import ProjectKoios.Mathematics.ForMathlib.Analysis.FunctionalSpaces.BesselPotentialSpace
public import Physlib.QuantumMechanics.HilbertSpaces.SpaceD.SobolevSubmodule

/-!
# Sobolev–Laplacian compatibility on the adopted continuum carrier

The adopted Physlib L² carrier gains H² compatibility and actual H¹ function/derivative approximation.

## i. Overview

The adopted `SpaceDHilbertSpace d` and `SobolevSubmodule d 2` are reused unchanged. Their
underlying Mathlib distributions and Lebesgue L² classes are exactly those in the source-neutral
Sobolev–Laplacian lemmas. No state quotient, Sobolev carrier or operator is defined here.

The first binding characterizes submodule membership by an actual L² representative of the weak
Laplacian. The second binds localization to the existing L∞-by-L² product; its distribution image
is genuine multiplication by the Schwartz function, rather than a chosen pointwise derivative.
All dimensions, including zero, are allowed. The local bindings additionally interpret an actual
global H² state through ordinary compact-test weak derivatives on any open set and prove local
integrability of a locally L² real potential multiplying an actual L² state.

An actual global H¹ submodule element now admits a single compactly supported smooth sequence
converging in the original-function L² norm and in every first weak directional derivative's L²
norm. The proof uses actual Bessel-norm density and continuous derivative realizations, not the
ambient L² density of the upstream Sobolev submodule. It does not infer H¹ regularity from a
physical domain or supply local weak equation testing. Full proof and the first-order generic
construction are in `ANALYSIS-DENSITY-LEM-009-first-order-sobolev-approximation.tex`; `AUD-SRC-041`.

Promotion target: Physlib `QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean`, in
namespace `QuantumMechanics.SpaceDHilbertSpace`, once the generic mathematics is available.
This local subject path intentionally mirrors Physlib's semantic layout. Prefer extending the
existing upstream file rather than exporting a duplicate thin module; exact upstream scope and
nonredundancy still require review. No PhyslibAlpha placement or acceptance is implied.

This is not a domain characterization of Physlib's Schwartz-core momentum square, nor a claim of
self-adjointness, local PDE regularity from a physical domain or unique continuation. The global
to weak-local implication is proved, but the converse compact-cutoff Bessel-H² characterization
remains separate. The source-neutral characterization and localization proofs are explained under
`proofs/Mathematics/ForMathlib/Analysis/Distribution/`.

## ii. Key results

- `mem_sobolevSubmodule_two_iff_exists_laplacian`: H² membership on the adopted state carrier.
- `schwartz_smul_mem_sobolevSubmodule_two`: localization of nonsmooth H² state classes.
- `memLocalSobolevTwo_of_mem_sobolevSubmodule`: ordinary weak-local interpretation of H² states.
- `locallyIntegrableOn_potential_smul`: guarded rough potential products on the adopted L² carrier.
- `exists_compactlySupported_first_derivative_approximation`: simultaneous L² function/derivative approximation of actual H¹ states.

## iii. Table of contents

- A. Carrier bindings
- B. Proof schematic

## iv. References

- Pinned Physlib `QuantumMechanics/HilbertSpaces/SpaceD/SobolevSubmodule.lean`,
  `mem_sobolevSubmodule_iff`; the Sobolev submodule is defined using Mathlib `MemSobolev`.
- Pinned Mathlib `MeasureTheory.Lp.toTemperedDistribution_smul_eq`: compatibility of the actual
  L∞-by-L² product with multiplication of distributions.
- `ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.SobolevLaplacian`: source-neutral
  proofs; `AUD-SRC-037`.
- `ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.LocalSobolev`: ordinary compact-test
  derivative transport and local L² product guards; `AUD-SRC-038`.

## A. Carrier bindings
-/

@[expose] public section

open MeasureTheory TemperedDistribution
open scoped SchwartzMap Laplacian Topology LineDeriv

namespace ProjectKoios.QuantumMechanics.SpaceDHilbertSpace

variable {d : ℕ}

/--
The adopted global H² submodule consists precisely of L² states with L² weak Laplacian.

Project Koios declaration ID: `QM-SOBOLEV-LEM-001`.

The existential witness belongs to the same Physlib L² carrier with Lebesgue volume. Equality is
in the adopted tempered-distribution space; no pointwise representative or physical operator
realization is selected.
-/
lemma mem_sobolevSubmodule_two_iff_exists_laplacian
    (ψ : _root_.QuantumMechanics.SpaceDHilbertSpace d) :
    ψ ∈ _root_.QuantumMechanics.SpaceDHilbertSpace.SobolevSubmodule d 2 ↔
      ∃ φ : _root_.QuantumMechanics.SpaceDHilbertSpace d,
        Δ (ψ : 𝓢'(Space d, ℂ)) = φ := by
  rw [_root_.QuantumMechanics.SpaceDHilbertSpace.mem_sobolevSubmodule_iff]
  exact ProjectKoios.TemperedDistribution.memSobolev_two_iff_exists_laplacian ψ

/--
Multiplying an adopted H² state by a Schwartz cutoff preserves its global H² submodule membership.

Project Koios declaration ID: `QM-SOBOLEV-LEM-002`.

The product is the existing L∞-by-L² operation on a.e. classes. No arbitrary product of two L²
functions is asserted square-integrable, and no local-energy estimate is inferred.
-/
lemma schwartz_smul_mem_sobolevSubmodule_two (g : 𝓢(Space d, ℂ))
    {ψ : _root_.QuantumMechanics.SpaceDHilbertSpace d}
    (hψ : ψ ∈ _root_.QuantumMechanics.SpaceDHilbertSpace.SobolevSubmodule d 2) :
    ((g.memLp_top volume).toLp g • ψ : _root_.QuantumMechanics.SpaceDHilbertSpace d) ∈
      _root_.QuantumMechanics.SpaceDHilbertSpace.SobolevSubmodule d 2 := by
  rw [_root_.QuantumMechanics.SpaceDHilbertSpace.mem_sobolevSubmodule_iff] at hψ ⊢
  change MemSobolev 2 2
    (((g.memLp_top volume).toLp g • ψ : Lp ℂ 2 volume) : 𝓢'(Space d, ℂ))
  rw [Lp.toTemperedDistribution_smul_eq g.hasTemperateGrowth (g.memLp_top volume) ψ]
  exact ProjectKoios.TemperedDistribution.memSobolev_two_smulLeftCLM_schwartz g hψ

/--
An adopted global H² state has the ordinary weak H²-local interpretation on any open set.

Project Koios declaration ID: `QM-SOBOLEV-LEM-003`.

The source-neutral proof transports actual first and mixed second L² derivative witnesses from
tempered distributions to ordinary compact tests. This is not local regularity from a physical
Hamiltonian domain, nor the converse compact-localization characterization.
-/
lemma memLocalSobolevTwo_of_mem_sobolevSubmodule
    (Ω : TopologicalSpace.Opens (Space d))
    {ψ : _root_.QuantumMechanics.SpaceDHilbertSpace d}
    (hψ : ψ ∈ _root_.QuantumMechanics.SpaceDHilbertSpace.SobolevSubmodule d 2) :
    ProjectKoios.Distribution.MemLocalSobolevTwo
      (_root_.Distribution.ofFun Ω ψ volume ⊤) := by
  apply ProjectKoios.Distribution.memLocalSobolevTwo_of_memSobolev ψ
  exact (_root_.QuantumMechanics.SpaceDHilbertSpace.mem_sobolevSubmodule_iff).mp hψ

/--
A locally L² real potential times an adopted L² state is actually locally integrable.

Project Koios declaration ID: `QM-SOBOLEV-LEM-004`.

Local Hölder uses the supplied potential hypothesis and the state's existing L² membership.
Normalization, H² regularity, a multiplication-operator domain and an eigenvalue equation are
not needed. The product is not inferred to lie in L² without an additional proved hypothesis.
-/
lemma locallyIntegrableOn_potential_smul
    (Ω : TopologicalSpace.Opens (Space d)) (W : Space d → ℝ)
    (hW : ProjectKoios.MeasureTheory.LocallyMemL2On W Ω volume)
    (ψ : _root_.QuantumMechanics.SpaceDHilbertSpace d) :
    LocallyIntegrableOn (fun x => W x • ψ x) Ω volume := by
  exact hW.locallyIntegrableOn_smul
    (ProjectKoios.MeasureTheory.LocallyMemL2On.of_memLp (Lp.memLp ψ))

/--
An adopted global H¹ state has compactly supported smooth approximants controlling the function and every first weak derivative.

Project Koios declaration ID: `QM-SOBOLEV-LEM-005`.

The same sequence works for every fixed direction. Each derivative has an actual L² witness in
the existing SpaceD state carrier, identified by distribution equality; convergence is in L²,
not pointwise. The global H¹ premise is explicit. This is not ambient L² density masquerading as
H¹ approximation, nor local regularity from a Hamiltonian or a rough-potential testing theorem.
-/
lemma exists_compactlySupported_first_derivative_approximation
    (ψ : _root_.QuantumMechanics.SpaceDHilbertSpace d)
    (hψ : ψ ∈ _root_.QuantumMechanics.SpaceDHilbertSpace.SobolevSubmodule d 1) :
    ∃ f : ℕ → 𝓢(Space d,ℂ), (∀ n, HasCompactSupport (f n : Space d → ℂ)) ∧
      Filter.Tendsto (fun n => (f n).toLp 2) Filter.atTop (𝓝 ψ) ∧
      ∀ m : Space d, ∃ v : _root_.QuantumMechanics.SpaceDHilbertSpace d,
        ∂_{m} (ψ : 𝓢'(Space d,ℂ)) = v ∧
        Filter.Tendsto (fun n => (∂_{m} (f n) : 𝓢(Space d,ℂ)).toLp 2) Filter.atTop (𝓝 v) := by
  have hψ' := (_root_.QuantumMechanics.SpaceDHilbertSpace.mem_sobolevSubmodule_iff).mp hψ
  let u := hψ'.toBesselPotentialSpace
  have hu : ProjectKoios.BesselPotentialSpace.toL2CLM u = ψ := by
    apply LinearMap.ker_eq_bot.mp Lp.ker_toTemperedDistributionCLM_eq_bot
    change (ProjectKoios.BesselPotentialSpace.toL2CLM u : 𝓢'(Space d,ℂ)) =
      (ψ : 𝓢'(Space d,ℂ))
    simpa only [u, MemSobolev.toBesselPotentialSpace_toDistr, Lp.toTemperedDistributionCLM_apply,
      _root_.QuantumMechanics.SpaceDHilbertSpace.toTemperedDistribution] using
      ProjectKoios.BesselPotentialSpace.toL2CLM_toDistr u
  obtain ⟨f, hf, _, hlim, hdlim⟩ := ProjectKoios.BesselPotentialSpace.exists_compactlySupported_tendsto u
  refine ⟨f, hf, hu ▸ hlim, ?_⟩
  intro m
  exact ⟨ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM m u,
    by simpa only [u, MemSobolev.toBesselPotentialSpace_toDistr] using
      (ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM_toDistr m u).symm, hdlim m⟩

/-!
## B. Proof schematic

```mermaid
flowchart TD
    adopted["Adopted Physlib L2 and H2 submodule<br/>same distribution image"]
    analytic["ANALYSIS-SOBOLEV-LEM-004/006<br/>characterization and localization"]
    product["Existing L-infinity by L2 product<br/>distribution embedding identity"]
    char["QM-SOBOLEV-LEM-001<br/>weak Laplacian characterization"]
    local["QM-SOBOLEV-LEM-002<br/>H2 cutoff compatibility"]
    adopted --> char
    analytic --> char
    adopted --> local
    analytic --> local
    product --> local
    localAnalysis["ANALYSIS-LOCAL-LEM-003/019<br/>ordinary weak derivative transport<br/>and local potential-product guard"]
    weakLocal["QM-SOBOLEV-LEM-003/004<br/>actual H2-to-local binding<br/>and genuine locally integrable product"]
    adopted --> weakLocal
    localAnalysis --> weakLocal
    h1["Supplied adopted H1-submodule membership"]
    density["ANALYSIS-DENSITY-LEM-009<br/>Bessel-norm smooth approximation<br/>continuous original-function and derivative maps"]
    approximate["QM-SOBOLEV-LEM-005<br/>one compact smooth sequence<br/>actual L2 function and derivative limits"]
    h1 --> approximate
    density --> approximate
```
-/

end ProjectKoios.QuantumMechanics.SpaceDHilbertSpace
