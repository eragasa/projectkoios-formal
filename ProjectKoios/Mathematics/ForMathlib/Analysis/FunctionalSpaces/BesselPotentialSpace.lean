/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.FunctionalSpaces.BesselPotentialSpace
public import Mathlib.Analysis.Distribution.SchwartzSpace.CompactSupport
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.SobolevFirstOrder
import Mathlib.Analysis.Normed.Operator.Banach
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Actual first- and second-order Sobolev approximation

Compactly supported smooth approximants control actual function, first-derivative and H² Laplacian norms.

## i. Overview

The carriers are the adopted Mathlib Schwartz space, BesselPotentialSpace and L² classes over a
finite-dimensional real inner-product space with Lebesgue volume. The codomain is complete and
complex; the first-derivative realization additionally uses its complex inner product. No new
wavefunction, Sobolev quotient, weak gradient or physical operator carrier is defined.

The Schwartz-to-Bessel map applies J^s, embeds into L² and applies the native inverse Bessel
isometry. Thus toLp stores J^s u, not u. Surjectivity of the Schwartz Bessel multiplier, ordinary
Schwartz L² density and native compact-support Schwartz density prove density in the actual
Bessel norm, for every real s. This is not an inference from L² density of the original function.

For H¹, order monotonicity and derivative loss supply unique L² representatives of the function
and first derivatives. Their graphs are closed because all maps into tempered distributions are
continuous and the L² embedding is injective. The Banach closed-graph theorem supplies actual
continuous linear maps. Applying these to a Bessel-convergent sequence proves simultaneous L²
convergence. H¹ Schwartz multiplication is likewise continuous by its closed graph, using the
first-order weak characterization. Multiplying approximants by a fixed cutoff confines every
topological support to that cutoff, while retaining H¹ and first-derivative convergence.

Promotion target: Mathlib `Analysis/FunctionalSpaces/BesselPotentialSpace.lean`, namespaces
`BesselPotentialSpace` and `SchwartzMap`. All local imports stay in Mathlib-only staging. The
actual outside consumer is the adopted SpaceD Sobolev binding. Source/proof record: `AUD-SRC-041`;
complete proof companion `ANALYSIS-DENSITY-LEM-009-first-order-sobolev-approximation.tex` in the
matching proof folder. No port, submission or acceptance is asserted.

This is global H¹ approximation and localization, not yet an admissible-test theorem for a rough
Schrödinger potential. `SobolevForm.lean` separately supplies nonnegative form closure and weighted
squared-difference convergence. `LocalSobolev.lean` now supplies the needed direction from actual
local L² first weak derivatives to cutoff global Bessel H¹. `SobolevForm.lean` now proves
complex weak-form continuity and fixed-cutoff H¹ test extension; Garrigue assembles the local
cutoff test in the explicit first-order weak formulation. The actual a.e. function and derivative
product identities below identify those tests without asserting pointwise derivatives of rough
inputs. No full local characterization, H² input, physical-domain realization, Caccioppoli,
gradient flatness, Carleman or UCP is inferred by those first-order constructions. Full supporting
proofs: the admissible-cutoff-testing companion under `GARRIGUE2018-UCP-LEM-011`; `AUD-SRC-045`.

Section H now constructs actual continuous order inclusion, nonnegative-order original L² and
ordinary H² Laplacian realizations on the same native carrier. One genuine compact-smooth H²
sequence controls both actual norms. Native first-order Green applied to the actual H¹ states
of first derivatives proves exact H² Green and kinetic Cauchy–Schwarz interpolation. This does
not establish an unbounded square-root/form-order bridge or a physical-domain/UCP result.
Complete eight-proof companion: `ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex`;
`AUD-SRC-054`. These maps and identities have complete complex Hilbert codomains, including
spin Hilbert spaces; the source scalar PDE assembly remains separately qualified.

## ii. Key results

- `SchwartzMap.toBesselPotentialSpaceCLM`: the actual smooth-to-Bessel continuous linear map.
- `SchwartzMap.denseRange_compactlySupported_toBesselPotentialSpaceCLM`: Bessel-norm density.
- `BesselPotentialSpace.toL2CLM` and `lineDerivToL2CLM`: continuous actual L² realizations on H¹.
- `BesselPotentialSpace.exists_compactlySupported_tendsto`: H¹, function and derivative convergence.
- `BesselPotentialSpace.schwartzMulCLM`: continuous nonsmooth H¹ localization.
- `BesselPotentialSpace.exists_localized_compactlySupported_tendsto`: fixed-support approximation.
- `BesselPotentialSpace.toL2CLM_schwartzMul_ae`: actual a.e. function product.
- `BesselPotentialSpace.lineDerivToL2CLM_schwartzMul_ae`: actual a.e. weak Leibniz identity.
- `BesselPotentialSpace.re_inner_lineDerivToL2CLM_add_eq_zero`: first-order Green identity on H¹,
  obtained from native Schwartz integration by parts and actual derivative-norm convergence.
- `orderInclusionCLM`, `toL2OfNonnegCLM`, `laplacianToL2CLM`: actual continuous same-distribution
  higher-order realizations, not native J^s-valued `toLp` fields.
- `exists_compactlySupported_tendsto_two`: one H² sequence controls actual function/Laplacian norms.
- `sum_sq_lineDeriv_eq_neg_re_inner_laplacian`, `sum_sq_lineDeriv_le_norm_mul_norm_laplacian`:
  exact H² Green and kinetic interpolation, including empty bases and complex spin Hilbert spaces.

## iii. Table of contents

- A. Bessel-to-distribution continuity
- B. Smooth Bessel embedding and compact-support density
- C. H¹ function and derivative realizations
- D. Fixed-cutoff support control
- E. Actual a.e. product realizations
- F. Weak first-order Green identity
- G. First-order proof schematic
- H. Actual higher-order realizations and H² approximation
- I. Second-order proof schematic

## iv. References

- Pinned Mathlib `Analysis/FunctionalSpaces/BesselPotentialSpace.lean`, the J^s/L² isometry;
  `Analysis/Distribution/Sobolev.lean`, order monotonicity, derivative loss and Schwartz membership.
- Pinned Mathlib `Analysis/Distribution/SchwartzSpace/CompactSupport.lean`, compact-support density
  in the Schwartz topology; `SchwartzSpace/Basic.lean`, Schwartz L² density and continuous embedding.
- Pinned Mathlib `Analysis/Normed/Operator/Banach.lean`, sequential closed-graph theorem.
- `ANALYSIS-SOBOLEV-LEM-007/008`, first-order weak characterization and nonsmooth localization.
- Pinned Mathlib `MeasureTheory/Function/Holder.lean`, actual Lp products and a.e. multiplication;
  `Analysis/Distribution/TemperedDistribution.lean`, Lp product-to-distribution compatibility.
  `AUD-SRC-045` records the actual weak product realizations and admissible-test consumer.
- Garrigue, corrected arXiv:1804.07564v7, §2 Step 2, Lemma 2.2(i), pp. 5–6: motivation for the
  approximation prerequisites, not an attribution of this source-neutral Bessel construction.

## A. Bessel-to-distribution continuity
-/

@[expose] public section
noncomputable section
open MeasureTheory TemperedDistribution LineDeriv ENNReal
open scoped SchwartzMap BesselPotentialSpace LineDeriv Topology

namespace ProjectKoios.BesselPotentialSpace
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [NormedSpace ℂ F] [CompleteSpace F]

/--
The adopted Bessel distribution embedding is continuous for its actual Sobolev norm.

Project Koios declaration ID: `ANALYSIS-DENSITY-DEF-001`.

This factors J^(-s) through the native Lp isometry; no Lp representative is mistaken for the original distribution.
-/
def toTemperedDistributionCLM (s : ℝ) (p : ℝ≥0∞) [Fact (1 ≤ p)] :
    H^{s,p}(E,F) →L[ℂ] 𝓢'(E,F) :=
  (besselPotential E F (-s)).comp
    ((Lp.toTemperedDistributionCLM F volume p).comp
      (_root_.BesselPotentialSpace.toLpₗᵢ E F s p).toContinuousLinearEquiv.toContinuousLinearMap)

/--
The continuous Bessel embedding agrees with the adopted distribution coercion.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-001`.

All real orders and all p ≥ 1 in the native Bessel carrier are included.
-/
@[simp] lemma toTemperedDistributionCLM_apply (s : ℝ) (p : ℝ≥0∞) [Fact (1 ≤ p)]
    (u : H^{s,p}(E,F)) : toTemperedDistributionCLM s p u = u := by
  simp [toTemperedDistributionCLM]
end ProjectKoios.BesselPotentialSpace

/-!
## B. Smooth Bessel embedding and compact-support density
-/

namespace ProjectKoios.SchwartzMap
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [NormedSpace ℂ F] [CompleteSpace F]

/--
A Schwartz function defines a Bessel Sobolev element continuously at any real order.

Project Koios declaration ID: `ANALYSIS-DENSITY-DEF-002`.

Its stored L² value is J^s f; the underlying distribution is proved separately to be f.
-/
def toBesselPotentialSpaceCLM (s : ℝ) : 𝓢(E,F) →L[ℂ] H^{s}(E,F) :=
  ((_root_.BesselPotentialSpace.toLpₗᵢ E F s 2).symm.toContinuousLinearEquiv.toContinuousLinearMap).comp
    ((_root_.SchwartzMap.toLpCLM ℂ F 2 volume).comp
      (_root_.SchwartzMap.fourierMultiplierCLM F
        (fun x : E => (((1 + ‖x‖ ^ 2) ^ (s / 2) : ℝ) : ℂ))))

/--
The smooth-to-Bessel map represents the original Schwartz function as a distribution.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-002`.

The J^s and J^(-s) multipliers cancel with the adopted Fourier normalization.
-/
lemma toBesselPotentialSpaceCLM_toDistr (s : ℝ) (f : 𝓢(E,F)) :
    (toBesselPotentialSpaceCLM s f).toDistr = (f : 𝓢'(E,F)) := by
  change ((_root_.BesselPotentialSpace.toLpₗᵢ E F s 2).symm
    ((_root_.SchwartzMap.fourierMultiplierCLM F
      (fun x : E => (((1 + ‖x‖ ^ 2) ^ (s / 2) : ℝ) : ℂ)) f).toLp 2) : 𝓢'(E,F)) = _
  rw [_root_.BesselPotentialSpace.toLpₗᵢ_symm_apply,
    Lp.toTemperedDistribution_toLp_eq,
    ← fourierMultiplierCLM_toTemperedDistributionCLM_eq (by fun_prop)]
  change besselPotential E F (-s) (besselPotential E F s (f : 𝓢'(E,F))) = _
  simp

-- The Bessel multiplier on Schwartz space has its negative-order multiplier as inverse.
private lemma fourierMultiplier_surjective (s : ℝ) :
    Function.Surjective (_root_.SchwartzMap.fourierMultiplierCLM F
      (fun x : E => (((1 + ‖x‖ ^ 2) ^ (s / 2) : ℝ) : ℂ))) := by
  intro f
  refine ⟨_root_.SchwartzMap.fourierMultiplierCLM F
    (fun x : E => (((1 + ‖x‖ ^ 2) ^ (-s / 2) : ℝ) : ℂ)) f, ?_⟩
  rw [_root_.SchwartzMap.fourierMultiplierCLM_fourierMultiplierCLM_apply
    (by fun_prop) (by fun_prop)]
  have h : (fun x : E => (((1 + ‖x‖ ^ 2) ^ (s / 2) : ℝ) : ℂ)) *
      (fun x : E => (((1 + ‖x‖ ^ 2) ^ (-s / 2) : ℝ) : ℂ)) = fun _ => (1 : ℂ) := by
    ext x
    simp only [Pi.mul_apply, ← Complex.ofReal_mul]
    rw [← Real.rpow_add (by positivity)]
    have hs : s / 2 + -s / 2 = 0 := by ring
    simp [hs]
  simp [h]

/--
Schwartz functions are dense in the actual Bessel Sobolev norm at every real order.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-003`.

L² density is transported through the surjective Schwartz Bessel multiplier and the native isometry.
-/
lemma denseRange_toBesselPotentialSpaceCLM (s : ℝ) :
    DenseRange (toBesselPotentialSpaceCLM (E := E) (F := F) s) := by
  have hLp : DenseRange (_root_.SchwartzMap.toLpCLM ℂ F 2 (volume : Measure E)) := by
    change DenseRange (fun f : 𝓢(E,F) => f.toLp 2 volume)
    exact _root_.SchwartzMap.denseRange_toLpCLM (F := F) (μ := (volume : Measure E))
      (by norm_num : (2 : ℝ≥0∞) ≠ ⊤)
  exact ((_root_.BesselPotentialSpace.toLpₗᵢ E F s 2).symm.surjective.denseRange).comp
    (hLp.comp (fourierMultiplier_surjective s).denseRange
      (_root_.SchwartzMap.toLpCLM ℂ F 2 volume).continuous)
    (_root_.BesselPotentialSpace.toLpₗᵢ E F s 2).symm.continuous

/--
Compactly supported Schwartz functions are dense in the actual Bessel Sobolev norm.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-004`.

This composes native Schwartz-topology compact-support density with the proved continuous dense Bessel map.
-/
lemma denseRange_compactlySupported_toBesselPotentialSpaceCLM (s : ℝ) :
    DenseRange (fun f : {f : 𝓢(E,F) // HasCompactSupport (f : E → F)} =>
      toBesselPotentialSpaceCLM s f.1) := by
  have h : DenseRange (Subtype.val : {f : 𝓢(E,F) // HasCompactSupport (f : E → F)} → 𝓢(E,F)) :=
    _root_.SchwartzMap.dense_hasCompactSupport.denseRange_val
  exact (denseRange_toBesselPotentialSpaceCLM s).comp h (toBesselPotentialSpaceCLM s).continuous
end ProjectKoios.SchwartzMap

/-!
## C. H¹ function and derivative realizations
-/

namespace ProjectKoios.BesselPotentialSpace
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [CompleteSpace F]

-- The native L² embedding is injective; this fixes every representative below uniquely.
private lemma injective_L2 : Function.Injective (Lp.toTemperedDistributionCLM F (volume : Measure E) 2) :=
  LinearMap.ker_eq_bot.mp Lp.ker_toTemperedDistributionCLM_eq_bot

-- Order monotonicity gives the original-function L² witness.
private lemma exists_order_zero_L2 (u : H^{1}(E,F)) :
    ∃ v : Lp F 2 (volume : Measure E), (u : 𝓢'(E,F)) = v :=
  memSobolev_zero_iff.mp (u.memSobolev_toDistr.mono (by norm_num))

/--
The original-function L² realization on H¹ is complex-linear before continuity is established.

Project Koios declaration ID: `ANALYSIS-DENSITY-DEF-006`.

The witness is unique through the native injective distribution embedding; continuity is supplied
by `toL2CLM`, not assumed in this construction.
-/
def toL2LM : H^{1}(E,F) →ₗ[ℂ] Lp F 2 (volume : Measure E) where
  toFun u := (memSobolev_zero_iff.mp (u.memSobolev_toDistr.mono (by norm_num : (0 : ℝ) ≤ 1))).choose
  map_add' u v := by
    apply injective_L2
    simpa only [← Lp.toTemperedDistributionCLM_apply, map_add] using
      (exists_order_zero_L2 (u + v)).choose_spec.symm.trans
        (congrArg₂ (· + ·) (exists_order_zero_L2 u).choose_spec
          (exists_order_zero_L2 v).choose_spec)
  map_smul' c u := by
    apply injective_L2
    simpa only [← Lp.toTemperedDistributionCLM_apply, map_smul, RingHom.id_apply] using
      (exists_order_zero_L2 (c • u)).choose_spec.symm.trans
        (congrArg (c • ·) (exists_order_zero_L2 u).choose_spec)

private lemma toL2LM_spec (u : H^{1}(E,F)) :
    (toL2LM u : 𝓢'(E,F)) = (u : 𝓢'(E,F)) :=
  (exists_order_zero_L2 u).choose_spec.symm

/--
An H¹ element has a continuous actual L² realization of the original function.

Project Koios declaration ID: `ANALYSIS-DENSITY-DEF-003`.

The closed-graph proof uses order-zero representability and injectivity into tempered distributions; this is not the native J¹-valued toLp.
-/
def toL2CLM : H^{1}(E,F) →L[ℂ] Lp F 2 (volume : Measure E) :=
  ContinuousLinearMap.ofSeqClosedGraph (g := toL2LM) (by
    intro u x y hu hy
    apply injective_L2
    have h₁ := ((Lp.toTemperedDistributionCLM F (volume : Measure E) 2).continuous.tendsto y).comp hy
    have h₂ := ((toTemperedDistributionCLM 1 2).continuous.tendsto x).comp hu
    exact tendsto_nhds_unique h₁ (by simpa only [Function.comp_def,
      Lp.toTemperedDistributionCLM_apply, toL2LM_spec, toTemperedDistributionCLM_apply] using h₂))

/--
The H¹-to-L² realization represents the original distribution.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-005`.

Equality is of existing tempered distributions; no pointwise representative equality is asserted.
-/
lemma toL2CLM_toDistr (u : H^{1}(E,F)) :
    (toL2CLM u : 𝓢'(E,F)) = (u : 𝓢'(E,F)) := by
  simpa only [toL2CLM, ContinuousLinearMap.coeFn_ofSeqClosedGraph] using toL2LM_spec u

-- Native derivative loss gives the L² witness of each first weak derivative.
private lemma exists_lineDeriv_L2 (m : E) (u : H^{1}(E,F)) :
    ∃ v : Lp F 2 (volume : Measure E), (∂_{m} (u : 𝓢'(E,F))) = v := by
  apply memSobolev_zero_iff.mp
  simpa using (u.memSobolev_toDistr.lineDerivOp (m := m))

/--
The L² realization of a first weak derivative is complex-linear on H¹ before continuity is established.

Project Koios declaration ID: `ANALYSIS-DENSITY-DEF-007`.

Order-one derivative loss supplies the witness. `lineDerivToL2CLM` proves its continuity using
closed graphs, without assuming classical differentiability.
-/
def lineDerivToL2LM (m : E) : H^{1}(E,F) →ₗ[ℂ] Lp F 2 (volume : Measure E) where
  toFun u := (memSobolev_zero_iff.mp
    (show MemSobolev 0 2 (∂_{m} (u : 𝓢'(E,F))) from
      by simpa using u.memSobolev_toDistr.lineDerivOp (m := m))).choose
  map_add' u v := by
    apply injective_L2
    change ((exists_lineDeriv_L2 m (u + v)).choose : 𝓢'(E,F)) = _
    rw [← (exists_lineDeriv_L2 m (u + v)).choose_spec]
    change ∂_{m} ((u : 𝓢'(E,F)) + (v : 𝓢'(E,F))) = _
    rw [lineDerivOp_add, map_add, Lp.toTemperedDistributionCLM_apply,
      Lp.toTemperedDistributionCLM_apply]
    rw [← (exists_lineDeriv_L2 m u).choose_spec, ← (exists_lineDeriv_L2 m v).choose_spec]
  map_smul' c u := by
    apply injective_L2
    change ((exists_lineDeriv_L2 m (c • u)).choose : 𝓢'(E,F)) = _
    rw [← (exists_lineDeriv_L2 m (c • u)).choose_spec]
    change ∂_{m} (c • (u : 𝓢'(E,F))) = _
    rw [lineDerivOp_smul, map_smul, Lp.toTemperedDistributionCLM_apply]
    simp only [RingHom.id_apply]
    rw [← (exists_lineDeriv_L2 m u).choose_spec]

private lemma lineDerivToL2LM_spec (m : E) (u : H^{1}(E,F)) :
    (lineDerivToL2LM m u : 𝓢'(E,F)) = ∂_{m} (u : 𝓢'(E,F)) :=
  (exists_lineDeriv_L2 m u).choose_spec.symm

/--
The first weak directional derivative is a continuous map from H¹ to actual L².

Project Koios declaration ID: `ANALYSIS-DENSITY-DEF-004`.

The direction is fixed, derivative loss gives the representative, and the Banach closed-graph theorem gives continuity. No classical derivative of the input is used.
-/
def lineDerivToL2CLM (m : E) : H^{1}(E,F) →L[ℂ] Lp F 2 (volume : Measure E) :=
  ContinuousLinearMap.ofSeqClosedGraph (g := lineDerivToL2LM m) (by
    intro u x y hu hy
    apply injective_L2
    have h₁ := ((Lp.toTemperedDistributionCLM F (volume : Measure E) 2).continuous.tendsto y).comp hy
    have h₂ := (((lineDerivOpCLM ℂ 𝓢'(E,F) m).comp
      (toTemperedDistributionCLM 1 2)).continuous.tendsto x).comp hu
    exact tendsto_nhds_unique h₁ (by simpa only [Function.comp_def,
      Lp.toTemperedDistributionCLM_apply, lineDerivToL2LM_spec,
      ContinuousLinearMap.comp_apply, toTemperedDistributionCLM_apply,
      lineDerivOpCLM_apply] using h₂))

/--
The continuous L² derivative realizes the native weak directional derivative.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-006`.

This identifies its distributional meaning without choosing pointwise derivative values.
-/
lemma lineDerivToL2CLM_toDistr (m : E) (u : H^{1}(E,F)) :
    (lineDerivToL2CLM m u : 𝓢'(E,F)) = ∂_{m} (u : 𝓢'(E,F)) := by
  simpa only [lineDerivToL2CLM, ContinuousLinearMap.coeFn_ofSeqClosedGraph] using
    lineDerivToL2LM_spec m u

/--
The H¹ function realization agrees with the usual Schwartz L² class on smooth inputs.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-007`.

Equality is in the adopted L² quotient, proved through its injective distribution embedding.
-/
lemma toL2CLM_schwartz (f : 𝓢(E,F)) :
    toL2CLM (ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM 1 f) = f.toLp 2 := by
  apply injective_L2
  rw [Lp.toTemperedDistributionCLM_apply, toL2CLM_toDistr,
    ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM_toDistr,
    Lp.toTemperedDistributionCLM_apply, Lp.toTemperedDistribution_toLp_eq]

/--
The H¹ weak-derivative realization agrees with the Schwartz directional derivative in L².

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-008`.

The native Schwartz-to-distribution derivative transport fixes the derivative sign.
-/
lemma lineDerivToL2CLM_schwartz (m : E) (f : 𝓢(E,F)) :
    lineDerivToL2CLM m (ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM 1 f) =
      (∂_{m} f : 𝓢(E,F)).toLp 2 := by
  apply injective_L2
  rw [Lp.toTemperedDistributionCLM_apply, lineDerivToL2CLM_toDistr,
    ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM_toDistr,
    Lp.toTemperedDistributionCLM_apply, Lp.toTemperedDistribution_toLp_eq]
  exact _root_.TemperedDistribution.lineDerivOp_toTemperedDistributionCLM_eq f m

/--
Every H¹ element admits compactly supported smooth approximants controlling the function and every first derivative.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-009`.

One sequence converges in the actual H¹ norm, in the original-function L² norm and in L² for every fixed direction. Supports need not share a bound; no potential pairing or local weak testing follows from this alone.
-/
lemma exists_compactlySupported_tendsto (u : H^{1}(E,F)) :
    ∃ f : ℕ → 𝓢(E,F), (∀ n, HasCompactSupport (f n : E → F)) ∧
      Filter.Tendsto (fun n => ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM 1 (f n))
        Filter.atTop (𝓝 u) ∧
      Filter.Tendsto (fun n => (f n).toLp 2) Filter.atTop (𝓝 (toL2CLM u)) ∧
      ∀ m : E, Filter.Tendsto (fun n => (∂_{m} (f n) : 𝓢(E,F)).toLp 2)
        Filter.atTop (𝓝 (lineDerivToL2CLM m u)) := by
  have hu := (ProjectKoios.SchwartzMap.denseRange_compactlySupported_toBesselPotentialSpaceCLM
    (E := E) (F := F) 1) u
  obtain ⟨v, hv, hlim⟩ := mem_closure_iff_seq_limit.mp hu
  choose f hf using hv
  have hlim' : Filter.Tendsto
      (fun n => ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM 1 (f n).val)
      Filter.atTop (𝓝 u) := by simpa only [hf] using hlim
  refine ⟨fun n => (f n).val, fun n => (f n).property, hlim', ?_, ?_⟩
  · simpa only [Function.comp_def, toL2CLM_schwartz] using
      (toL2CLM.continuous.tendsto u).comp hlim'
  · intro m
    simpa only [Function.comp_def, lineDerivToL2CLM_schwartz] using
      ((lineDerivToL2CLM m).continuous.tendsto u).comp hlim'

/-!
## D. Fixed-cutoff support control
-/

/--
A Schwartz multiplier acts complex-linearly on the adopted H¹ carrier before continuity is established.

Project Koios declaration ID: `ANALYSIS-DENSITY-DEF-008`.

The weak product rule proves membership; `schwartzMulCLM` separately establishes continuity.
-/
def schwartzMulLM (g : 𝓢(E,ℂ)) : H^{1}(E,F) →ₗ[ℂ] H^{1}(E,F) where
  toFun u := (ProjectKoios.TemperedDistribution.memSobolev_one_smulLeftCLM_schwartz g
    u.memSobolev_toDistr).toBesselPotentialSpace
  map_add' u v := by
    apply _root_.BesselPotentialSpace.ext
    simp only [MemSobolev.toBesselPotentialSpace_toDistr, _root_.BesselPotentialSpace.toDistr_add]
    exact (_root_.TemperedDistribution.smulLeftCLM F g).map_add _ _
  map_smul' c u := by
    apply _root_.BesselPotentialSpace.ext
    simp only [MemSobolev.toBesselPotentialSpace_toDistr, _root_.BesselPotentialSpace.toDistr_smul,
      RingHom.id_apply]
    exact (_root_.TemperedDistribution.smulLeftCLM F g).map_smul c _

private lemma schwartzMulLM_spec (g : 𝓢(E,ℂ)) (u : H^{1}(E,F)) :
    (schwartzMulLM g u).toDistr = _root_.TemperedDistribution.smulLeftCLM F g u := by
  simp only [schwartzMulLM, LinearMap.coe_mk, AddHom.coe_mk,
    MemSobolev.toBesselPotentialSpace_toDistr]

/--
A fixed Schwartz multiplier acts continuously on nonsmooth H¹ elements.

Project Koios declaration ID: `ANALYSIS-DENSITY-DEF-005`.

Membership follows from the weak product rule; continuity follows from the closed graph in the adopted complete Bessel space.
-/
def schwartzMulCLM (g : 𝓢(E,ℂ)) : H^{1}(E,F) →L[ℂ] H^{1}(E,F) :=
  ContinuousLinearMap.ofSeqClosedGraph (g := schwartzMulLM g) (by
    intro u x y hu hy
    apply _root_.BesselPotentialSpace.ext
    have h₁ := ((toTemperedDistributionCLM 1 2).continuous.tendsto y).comp hy
    have h₂ := (((_root_.TemperedDistribution.smulLeftCLM F g).comp
      (toTemperedDistributionCLM 1 2)).continuous.tendsto x).comp hu
    rw [schwartzMulLM_spec]
    exact tendsto_nhds_unique
      (by simpa only [Function.comp_def, toTemperedDistributionCLM_apply,
        schwartzMulLM_spec] using h₁)
      (by simpa only [Function.comp_def, toTemperedDistributionCLM_apply,
        ContinuousLinearMap.comp_apply] using h₂))

/--
Continuous H¹ multiplication agrees with the native transposed Schwartz multiplier.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-010`.

The multiplier is complex-valued; the distributional product is bilinear, without inserting a conjugate.
-/
lemma schwartzMulCLM_toDistr (g : 𝓢(E,ℂ)) (u : H^{1}(E,F)) :
    (schwartzMulCLM g u).toDistr = _root_.TemperedDistribution.smulLeftCLM F g u := by
  simp only [schwartzMulCLM, ContinuousLinearMap.coeFn_ofSeqClosedGraph, schwartzMulLM_spec]

/--
H¹ multiplication agrees with ordinary Schwartz multiplication on smooth inputs.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-011`.

The identification is in the adopted Bessel carrier, established by equality of underlying distributions.
-/
lemma schwartzMulCLM_schwartz (g : 𝓢(E,ℂ)) (f : 𝓢(E,F)) :
    schwartzMulCLM g (ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM 1 f) =
      ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM 1
        (_root_.SchwartzMap.smulLeftCLM F g f) := by
  apply _root_.BesselPotentialSpace.ext
  rw [schwartzMulCLM_toDistr, ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM_toDistr,
    ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM_toDistr]
  ext φ
  simp only [_root_.TemperedDistribution.smulLeftCLM_apply_apply,
    _root_.SchwartzMap.toTemperedDistributionCLM_apply_apply,
    _root_.SchwartzMap.smulLeftCLM_apply_apply g.hasTemperateGrowth]
  congr 1
  ext x
  simp [smul_smul, mul_comm]

/--
Localized H¹ elements have smooth approximants with all topological supports confined to a fixed cutoff.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-012`.

The same sequence converges in H¹, original-function L² and every first-derivative L². A compact cutoff supported in an open region therefore gives admissible smooth support there; continuity of a potential pairing is still a separate obligation.
-/
lemma exists_localized_compactlySupported_tendsto (g : 𝓢(E,ℂ)) (u : H^{1}(E,F)) :
    ∃ f : ℕ → 𝓢(E,F),
      (∀ n, HasCompactSupport (f n : E → F) ∧ tsupport (f n : E → F) ⊆ tsupport (g : E → ℂ)) ∧
      Filter.Tendsto (fun n => ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM 1 (f n))
        Filter.atTop (𝓝 (schwartzMulCLM g u)) ∧
      Filter.Tendsto (fun n => (f n).toLp 2) Filter.atTop (𝓝 (toL2CLM (schwartzMulCLM g u))) ∧
      ∀ m : E, Filter.Tendsto (fun n => (∂_{m} (f n) : 𝓢(E,F)).toLp 2)
        Filter.atTop (𝓝 (lineDerivToL2CLM m (schwartzMulCLM g u))) := by
  obtain ⟨v, hv, hlim, _, _⟩ := exists_compactlySupported_tendsto u
  let f : ℕ → 𝓢(E,F) := fun n => _root_.SchwartzMap.smulLeftCLM F g (v n)
  have heq n : (f n : E → F) = fun x => g x • v n x :=
    _root_.SchwartzMap.smulLeftCLM_apply g.hasTemperateGrowth (v n)
  have hlim' : Filter.Tendsto
      (fun n => ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM 1 (f n))
      Filter.atTop (𝓝 (schwartzMulCLM g u)) := by
    simpa only [Function.comp_def, schwartzMulCLM_schwartz] using
      ((schwartzMulCLM g).continuous.tendsto u).comp hlim
  refine ⟨f, ?_, hlim', ?_, ?_⟩
  · intro n
    rw [heq]
    exact ⟨(hv n).smul_left, tsupport_smul_subset_left g (v n)⟩
  · simpa only [Function.comp_def, toL2CLM_schwartz] using
      (toL2CLM.continuous.tendsto (schwartzMulCLM g u)).comp hlim'
  · intro m
    simpa only [Function.comp_def, lineDerivToL2CLM_schwartz] using
      ((lineDerivToL2CLM m).continuous.tendsto (schwartzMulCLM g u)).comp hlim'
end ProjectKoios.BesselPotentialSpace

/-!
## E. Actual a.e. product realizations
-/

open scoped ENNReal
namespace ProjectKoios.BesselPotentialSpace
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [CompleteSpace F]

/--
The original-function realization of a Schwartz-localized H¹ element is the pointwise product a.e.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-013`.

Native L∞×L² multiplication supplies an actual L² class. Its distribution image is the native
transposed product, so injectivity identifies it with the existing original-function realization.
No Bessel J¹ representative is mistaken for the original function, and equality is only a.e.
The complex multiplier need not be compactly supported. This supports weak testing on existing
carriers, not a new Sobolev space or a classical regularity claim.
-/
lemma toL2CLM_schwartzMul_ae (g : 𝓢(E,ℂ)) (u : H^{1}(E,F)) :
    toL2CLM (schwartzMulCLM g u) =ᵐ[volume] (fun x => g x • toL2CLM u x) := by
  let v : Lp F 2 (volume : Measure E) := (g.memLp_top volume).toLp g • toL2CLM u
  have heq : toL2CLM (schwartzMulCLM g u) = v := by
    apply (LinearMap.ker_eq_bot.mp Lp.ker_toTemperedDistributionCLM_eq_bot :
      Function.Injective (Lp.toTemperedDistributionCLM F (volume : Measure E) 2))
    change (toL2CLM (schwartzMulCLM g u) : 𝓢'(E,F)) = (v : 𝓢'(E,F))
    rw [toL2CLM_toDistr, schwartzMulCLM_toDistr]
    simpa only [v, toL2CLM_toDistr] using
      (Lp.toTemperedDistribution_smul_eq g.hasTemperateGrowth (g.memLp_top volume) (toL2CLM u)).symm
  rw [heq]
  filter_upwards [Lp.coeFn_lpSMul (r := (2 : ℝ≥0∞)) ((g.memLp_top volume).toLp g) (toL2CLM u),
    (g.memLp_top volume).coeFn_toLp] with x hx hg
  simpa only [v, Pi.smul_apply', hg] using hx

/--
The first weak L² derivative of a Schwartz-localized H¹ element satisfies the exact a.e. Leibniz rule.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-014`.

Both product terms are genuine L² functions by bounded Schwartz multiplication. The arbitrary-
tempered-input product rule and injectivity of the L² distribution embedding identify their sum
with the existing weak derivative realization. The multiplier derivative is classical and smooth;
the H¹ input is not assumed differentiable pointwise or H². Compact support is not required, and
no conjugation is inserted in this bilinear product rule.
-/
lemma lineDerivToL2CLM_schwartzMul_ae (g : 𝓢(E,ℂ)) (u : H^{1}(E,F)) (m : E) :
    lineDerivToL2CLM m (schwartzMulCLM g u) =ᵐ[volume]
      (fun x => g x • lineDerivToL2CLM m u x + (∂_{m} g : 𝓢(E,ℂ)) x • toL2CLM u x) := by
  let v : Lp F 2 (volume : Measure E) :=
    (g.memLp_top volume).toLp g • lineDerivToL2CLM m u +
    ((∂_{m} g : 𝓢(E,ℂ)).memLp_top volume).toLp (∂_{m} g : 𝓢(E,ℂ)) • toL2CLM u
  have heq : lineDerivToL2CLM m (schwartzMulCLM g u) = v := by
    apply (LinearMap.ker_eq_bot.mp Lp.ker_toTemperedDistributionCLM_eq_bot :
      Function.Injective (Lp.toTemperedDistributionCLM F (volume : Measure E) 2))
    change (lineDerivToL2CLM m (schwartzMulCLM g u) : 𝓢'(E,F)) = (v : 𝓢'(E,F))
    rw [lineDerivToL2CLM_toDistr, schwartzMulCLM_toDistr,
      ProjectKoios.TemperedDistribution.lineDerivOp_smulLeftCLM_schwartz]
    change _ = (Lp.toTemperedDistributionCLM F volume 2) (_ + _)
    rw [map_add]
    simp only [Lp.toTemperedDistributionCLM_apply,
      Lp.toTemperedDistribution_smul_eq g.hasTemperateGrowth (g.memLp_top volume),
      Lp.toTemperedDistribution_smul_eq (∂_{m} g : 𝓢(E,ℂ)).hasTemperateGrowth
        ((∂_{m} g : 𝓢(E,ℂ)).memLp_top volume), lineDerivToL2CLM_toDistr, toL2CLM_toDistr]
  rw [heq]
  filter_upwards [Lp.coeFn_add
      ((g.memLp_top volume).toLp g • lineDerivToL2CLM m u : Lp F 2 volume)
      (((∂_{m} g : 𝓢(E,ℂ)).memLp_top volume).toLp (∂_{m} g : 𝓢(E,ℂ)) • toL2CLM u : Lp F 2 volume),
    Lp.coeFn_lpSMul (r := (2 : ℝ≥0∞)) ((g.memLp_top volume).toLp g) (lineDerivToL2CLM m u),
    Lp.coeFn_lpSMul (r := (2 : ℝ≥0∞)) (((∂_{m} g : 𝓢(E,ℂ)).memLp_top volume).toLp (∂_{m} g : 𝓢(E,ℂ))) (toL2CLM u),
    (g.memLp_top volume).coeFn_toLp,
    ((∂_{m} g : 𝓢(E,ℂ)).memLp_top volume).coeFn_toLp] with x hadd hmul hdmul hg hdg
  simp only [v, hadd, hmul, hdmul, Pi.add_apply, Pi.smul_apply', hg, hdg]
end ProjectKoios.BesselPotentialSpace

/-!
## F. Weak first-order Green identity

Native Schwartz integration by parts passes to two actual H¹ inputs through the previously proved
function/derivative L² approximation. This is a real-part identity for the complex L² inner product,
not a claim of classical differentiability. Its outside consumer is the weak-local cutoff energy
calculation in `Distribution/LocalSobolev.lean`. Full proof: the local-energy companion under
`GARRIGUE2018-UCP-LEM-012`; source/API inspection `AUD-SRC-048` covers Mathlib, Physlib and Alpha.
-/

namespace ProjectKoios.BesselPotentialSpace
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [CompleteSpace F]

/--
Actual H¹ function and first weak derivative realizations satisfy the real first-order Green identity.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-015`.

The source-neutral identity is Re⟪Pu,Dv⟫ + Re⟪Du,Pv⟫ = 0 in the native L² carrier. Native
real-bilinear Schwartz integration by parts is extended using simultaneous function/derivative
L² convergence for both inputs. No H² regularity, classical derivative, compact support or
potential is assumed on the H¹ inputs. There is no Fourier rescaling of the directional derivative.
-/
lemma re_inner_lineDerivToL2CLM_add_eq_zero (m : E) (u v : H^{1}(E,F)) :
    (inner ℂ (toL2CLM u) (lineDerivToL2CLM m v)).re +
      (inner ℂ (lineDerivToL2CLM m u) (toL2CLM v)).re = 0 := by
  let : InnerProductSpace ℝ F := InnerProductSpace.rclikeToReal ℂ F
  have hinner (f g : 𝓢(E,F)) : (inner ℂ (f.toLp 2) (g.toLp 2)).re =
      ∫ x, inner ℝ (f x) (g x) := by
    rw [L2.inner_def]
    change RCLike.re (∫ x, inner ℂ (f.toLp 2 volume x) (g.toLp 2 volume x)) = _
    rw [← integral_re (L2.integrable_inner (𝕜 := ℂ) (f.toLp 2 volume) (g.toLp 2 volume))]
    apply integral_congr_ae
    filter_upwards [f.coeFn_toLp 2 volume,g.coeFn_toLp 2 volume] with x hx hy
    rw [hx,hy]
    rfl
  obtain ⟨f,_,_,hfu,hfdu⟩ := exists_compactlySupported_tendsto u
  obtain ⟨g,_,_,hgv,hgdv⟩ := exists_compactlySupported_tendsto v
  have hs n : (inner ℂ ((f n).toLp 2) ((∂_{m} (g n) : 𝓢(E,F)).toLp 2)).re +
      (inner ℂ ((∂_{m} (f n) : 𝓢(E,F)).toLp 2) ((g n).toLp 2)).re = 0 := by
    rw [hinner,hinner]
    have h := _root_.SchwartzMap.integral_bilinear_lineDerivOp_right_eq_neg_left
      (f n) (g n) (innerSL ℝ) m (μ := volume)
    change (∫ x, inner ℝ (f n x) ((∂_{m} (g n) : 𝓢(E,F)) x)) =
      -(∫ x, inner ℝ ((∂_{m} (f n) : 𝓢(E,F)) x) (g n x)) at h
    exact add_eq_zero_iff_eq_neg.mpr h
  have hlim := ((Complex.continuous_re.tendsto _).comp (hfu.inner (hgdv m))).add
    ((Complex.continuous_re.tendsto _).comp ((hfdu m).inner hgv))
  exact tendsto_nhds_unique hlim (tendsto_const_nhds.congr fun n => (hs n).symm)
end ProjectKoios.BesselPotentialSpace

/-!
## G. Proof schematic

```mermaid
flowchart TD
    iso["Native J s and J minus s isometry<br/>Schwartz multiplier is surjective"]
    dense["Native Schwartz L2 density<br/>and compact-support Schwartz density"]
    hnorm["ANALYSIS-DENSITY-LEM-003/004<br/>actual Bessel-norm smooth density"]
    weak["H1 input and first weak derivatives<br/>have unique L2 representatives"]
    closedGraph["Closed graph via continuous distributions<br/>actual continuous L2 realization maps"]
    sequence["ANALYSIS-DENSITY-LEM-009<br/>one sequence controls function and derivatives"]
    cutoff["H1 cutoff membership<br/>closed graph gives continuous multiplication"]
    fixed["ANALYSIS-DENSITY-LEM-012<br/>all supports inside a fixed cutoff"]
    iso --> hnorm
    dense --> hnorm
    weak --> closedGraph
    hnorm --> sequence
    closedGraph --> sequence
    sequence --> fixed
    cutoff --> fixed
    products["Native actual L infinity by L2 products<br/>arbitrary-distribution weak Leibniz rule"]
    representatives["ANALYSIS-DENSITY-LEM-013/014<br/>actual a.e. function and weak derivative products"]
    products --> representatives
    closedGraph --> representatives
    green["ANALYSIS-DENSITY-LEM-015<br/>native Schwartz real-bilinear IBP<br/>passes to actual H1 derivative realizations"]
    sequence --> green
```
-/

/-!
## H. Actual higher-order realizations and H² approximation

Order monotonicity and continuous native distribution embeddings give a continuous order
inclusion without changing the represented distribution. At nonnegative order, inclusion in
H⁰ followed by its native L² isometry realizes the original function, not J^s u. Native
second-order derivative loss similarly gives the actual Laplacian L² realization on H².
Closed-graph continuity proves that one compact-smooth H² approximation controls both norms.
The same actual H¹ inclusion and its first weak derivative states give exact H² Green and
Cauchy–Schwarz interpolation, with no Fourier rescaling. The complex Hilbert codomain may be
norm-valued, including spin Hilbert spaces. No coupled-system equation is proved here.

Complete construction and eight proofs:
`ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex`; `AUD-SRC-054`.
-/

namespace ProjectKoios.BesselPotentialSpace
open Filter
open scoped Laplacian
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [CompleteSpace F]

-- Private implementation witness; actual public Laplacian consumers audit its dependencies.
private lemma exists_laplacian_L2 (u : H^{2}(E,F)) :
    ∃ v : Lp F 2 (volume : Measure E), (v : 𝓢'(E,F)) = Δ (u : 𝓢'(E,F)) := by
  have h : TemperedDistribution.MemSobolev 0 2 (Δ (u : 𝓢'(E,F))) := by
    simpa using u.memSobolev_toDistr.laplacian
  obtain ⟨v,hv⟩ := TemperedDistribution.memSobolev_zero_iff.mp h
  exact ⟨v,hv.symm⟩

/--
Continuous complex-linear order inclusion preserves the identical native Bessel distribution.

Project Koios declaration ID: `ANALYSIS-DENSITY-DEF-009`.

Both real orders are arbitrary subject to `t ≤ s`. Native order monotonicity gives the linear
map; closed graph supplies continuity, not a claimed quantitative operator norm.
Complete construction: `ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex`;
`AUD-SRC-054`.
-/
def orderInclusionCLM (s t : ℝ) (hst : t ≤ s) : H^{s}(E,F) →L[ℂ] H^{t}(E,F) :=
  let L : H^{s}(E,F) →ₗ[ℂ] H^{t}(E,F) := {
    toFun u := (u.memSobolev_toDistr.mono hst).toBesselPotentialSpace
    map_add' u v := by
      apply _root_.BesselPotentialSpace.ext
      simp only [_root_.BesselPotentialSpace.toDistr_add,
        TemperedDistribution.MemSobolev.toBesselPotentialSpace_toDistr]
    map_smul' c u := by
      apply _root_.BesselPotentialSpace.ext
      simp only [_root_.BesselPotentialSpace.toDistr_smul,RingHom.id_apply,
        TemperedDistribution.MemSobolev.toBesselPotentialSpace_toDistr] }
  have hL (u : H^{s}(E,F)) : (L u : 𝓢'(E,F)) = (u : 𝓢'(E,F)) :=
    TemperedDistribution.MemSobolev.toBesselPotentialSpace_toDistr _
  ContinuousLinearMap.ofSeqClosedGraph (g := L) (by
    intro seq x y hx hy
    apply _root_.BesselPotentialSpace.ext
    rw [hL]
    have h₁ := ((toTemperedDistributionCLM t 2).continuous.tendsto y).comp hy
    have h₂ := ((toTemperedDistributionCLM s 2).continuous.tendsto x).comp hx
    have hy' : Tendsto (fun n => (seq n : 𝓢'(E,F))) atTop (𝓝 (y : 𝓢'(E,F))) := by
      simpa only [Function.comp_def,toTemperedDistributionCLM_apply,hL] using h₁
    have hx' : Tendsto (fun n => (seq n : 𝓢'(E,F))) atTop (𝓝 (x : 𝓢'(E,F))) := by
      simpa only [Function.comp_def,toTemperedDistributionCLM_apply] using h₂
    exact tendsto_nhds_unique hy' hx')

/--
The actual original-function L² realization at nonnegative order is continuous and complex-linear.

Project Koios declaration ID: `ANALYSIS-DENSITY-DEF-010`.

This factors through H⁰ and is not the native J^s-valued `toLp`. The input is an actual global
Bessel class; a separate weak-local cutoff construction supplies such classes when required.
Complete construction: `ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex`;
`AUD-SRC-054`.
-/
def toL2OfNonnegCLM (s : ℝ) (hs : 0 ≤ s) : H^{s}(E,F) →L[ℂ] Lp F 2 (volume : Measure E) :=
  ((_root_.BesselPotentialSpace.toLpₗᵢ E F 0 2).toContinuousLinearEquiv.toContinuousLinearMap).comp
    (orderInclusionCLM s 0 hs)

/--
The ordinary Laplacian has a continuous actual L² realization on native H².

Project Koios declaration ID: `ANALYSIS-DENSITY-DEF-011`.

Native derivative loss supplies the unique L² representative and closed graph gives its
continuity. The operator is the actual Laplacian, without inserting a Fourier normalization.
Complete construction: `ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex`;
`AUD-SRC-054`.
-/
def laplacianToL2CLM : H^{2}(E,F) →L[ℂ] Lp F 2 (volume : Measure E) :=
  let L : H^{2}(E,F) →ₗ[ℂ] Lp F 2 (volume : Measure E) := {
    toFun u := (show ∃ v : Lp F 2 (volume : Measure E),
      (v : 𝓢'(E,F)) = Δ (u : 𝓢'(E,F)) from by exact exists_laplacian_L2 u).choose
    map_add' u v := by
      apply injective_L2
      simp only [Lp.toTemperedDistributionCLM_apply,map_add]
      rw [(exists_laplacian_L2 (u+v)).choose_spec,
        (exists_laplacian_L2 u).choose_spec,(exists_laplacian_L2 v).choose_spec]
      change Δ ((u : 𝓢'(E,F)) + (v : 𝓢'(E,F))) = _
      simpa only [TemperedDistribution.laplacianCLM_apply] using
        (LineDeriv.laplacianCLM ℂ E 𝓢'(E,F)).map_add u v
    map_smul' c u := by
      apply injective_L2
      simp only [Lp.toTemperedDistributionCLM_apply,map_smul,RingHom.id_apply]
      rw [(exists_laplacian_L2 (c • u)).choose_spec,(exists_laplacian_L2 u).choose_spec]
      change Δ (c • (u : 𝓢'(E,F))) = _
      simpa only [TemperedDistribution.laplacianCLM_apply] using
        (LineDeriv.laplacianCLM ℂ E 𝓢'(E,F)).map_smul c u }
  have hL (u : H^{2}(E,F)) : (L u : 𝓢'(E,F)) = Δ (u : 𝓢'(E,F)) := by
    exact (exists_laplacian_L2 u).choose_spec
  ContinuousLinearMap.ofSeqClosedGraph (g := L) (by
    intro seq x y hx hy
    apply injective_L2
    have h₁ := ((Lp.toTemperedDistributionCLM F (volume : Measure E) 2).continuous.tendsto y).comp hy
    have h₂ := (((LineDeriv.laplacianCLM ℂ E 𝓢'(E,F)).continuous.tendsto _).comp
      (((toTemperedDistributionCLM 2 2).continuous.tendsto x).comp hx))
    exact tendsto_nhds_unique h₁ (by simpa only [Function.comp_def,
      Lp.toTemperedDistributionCLM_apply,hL,TemperedDistribution.laplacianCLM_apply,
      toTemperedDistributionCLM_apply] using h₂))

/--
Order inclusion preserves the identical tempered distribution.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-016`.

Complete proof: `ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex`;
`AUD-SRC-054`.
-/
lemma orderInclusionCLM_toDistr (s t : ℝ) (hst : t ≤ s) (u : H^{s}(E,F)) :
    (orderInclusionCLM s t hst u : 𝓢'(E,F)) = (u : 𝓢'(E,F)) := by
  change ((u.memSobolev_toDistr.mono hst).toBesselPotentialSpace).toDistr = u.toDistr
  exact TemperedDistribution.MemSobolev.toBesselPotentialSpace_toDistr _

/--
The nonnegative-order L² realization represents the original distribution, not its Bessel transform.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-017`.

Complete proof: `ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex`;
`AUD-SRC-054`.
-/
lemma toL2OfNonnegCLM_toDistr (s : ℝ) (hs : 0 ≤ s) (u : H^{s}(E,F)) :
    (toL2OfNonnegCLM s hs u : 𝓢'(E,F)) = (u : 𝓢'(E,F)) := by
  have h := (orderInclusionCLM s 0 hs u).bessel_toDistr_eq_toLp
  simp only [TemperedDistribution.besselPotential_zero] at h
  change ((_root_.BesselPotentialSpace.toLpₗᵢ E F 0 2) (orderInclusionCLM s 0 hs u) :
    𝓢'(E,F)) = (u : 𝓢'(E,F))
  rw [_root_.BesselPotentialSpace.toLpₗᵢ_apply]
  exact h.symm.trans (orderInclusionCLM_toDistr s 0 hs u)

/--
The realized L² class represents the actual native Laplacian, without a Fourier rescaling.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-018`.

Complete proof: `ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex`;
`AUD-SRC-054`.
-/
lemma laplacianToL2CLM_toDistr (u : H^{2}(E,F)) :
    (laplacianToL2CLM u : 𝓢'(E,F)) = Δ (u : 𝓢'(E,F)) := by
  change ((exists_laplacian_L2 u).choose : 𝓢'(E,F)) = Δ (u : 𝓢'(E,F))
  exact (exists_laplacian_L2 u).choose_spec

/--
The original-function realization agrees with the actual L² class of a Schwartz function.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-019`.

Complete proof: `ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex`;
`AUD-SRC-054`.
-/
lemma toL2OfNonnegCLM_schwartz (s : ℝ) (hs : 0 ≤ s) (f : 𝓢(E,F)) :
    toL2OfNonnegCLM s hs (ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM s f) =
      f.toLp 2 := by
  apply injective_L2
  simp only [Lp.toTemperedDistributionCLM_apply,toL2OfNonnegCLM_toDistr,
    ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM_toDistr,Lp.toTemperedDistribution_toLp_eq]

/--
The Laplacian realization agrees with the actual L² class of the Schwartz Laplacian.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-020`.

Complete proof: `ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex`;
`AUD-SRC-054`.
-/
lemma laplacianToL2CLM_schwartz (f : 𝓢(E,F)) :
    laplacianToL2CLM (ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM 2 f) =
      (Δ f : 𝓢(E,F)).toLp 2 := by
  apply injective_L2
  simp only [Lp.toTemperedDistributionCLM_apply,laplacianToL2CLM_toDistr,
    ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM_toDistr,Lp.toTemperedDistribution_toLp_eq]
  exact TemperedDistribution.laplacian_toTemperedDistributionCLM_eq f

/--
One compact-smooth H² sequence controls both the original-function and Laplacian L² norms.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-021`.

Native H² density, not merely original-function L² density, supplies the sequence. Continuity
of the two actual realization maps gives simultaneous convergence. No a.e. convergence of the
entire sequence is asserted. Complete proof:
`ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex`; `AUD-SRC-054`.
-/
lemma exists_compactlySupported_tendsto_two (u : H^{2}(E,F)) :
    ∃ f : ℕ → 𝓢(E,F), (∀ n, HasCompactSupport (f n : E → F)) ∧
      Tendsto (fun n => ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM 2 (f n)) atTop (𝓝 u) ∧
      Tendsto (fun n => (f n).toLp 2) atTop (𝓝 (toL2OfNonnegCLM 2 (by norm_num) u)) ∧
      Tendsto (fun n => (Δ (f n) : 𝓢(E,F)).toLp 2) atTop (𝓝 (laplacianToL2CLM u)) := by
  have hu := (ProjectKoios.SchwartzMap.denseRange_compactlySupported_toBesselPotentialSpaceCLM
    (E := E) (F := F) 2) u
  obtain ⟨v,hv,hlim⟩ := mem_closure_iff_seq_limit.mp hu
  choose f hf using hv
  have hl : Tendsto (fun n => ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM 2 (f n).val)
      atTop (𝓝 u) := by simpa only [hf] using hlim
  refine ⟨fun n => (f n).val,fun n => (f n).property,hl,?_,?_⟩
  · have hh := ((toL2OfNonnegCLM 2 (by norm_num)).continuous.tendsto u).comp hl
    exact hh.congr (fun n => toL2OfNonnegCLM_schwartz 2 (by norm_num) ((f n).val))
  · simpa only [Function.comp_def,laplacianToL2CLM_schwartz] using
      (laplacianToL2CLM.continuous.tendsto u).comp hl

/--
Actual native H² realizations satisfy the exact Green identity.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-022`.

The H¹ inclusion and native H¹ states for each first weak derivative give ordinary
first-order Green. Summing over the finite orthonormal basis identifies the Laplacian.
Zero-dimensional bases are included. No original classical derivative is introduced.
Complete proof: `ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex`;
`AUD-SRC-054`.
-/
lemma sum_sq_lineDeriv_eq_neg_re_inner_laplacian {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) (u : H^{2}(E,F)) :
    (∑ i, ‖lineDerivToL2CLM (b i) (orderInclusionCLM 2 1 (by norm_num) u)‖^2) =
      -(inner ℂ (toL2OfNonnegCLM 2 (by norm_num) u) (laplacianToL2CLM u)).re := by
  let v : H^{1}(E,F) := orderInclusionCLM 2 1 (by norm_num) u
  have hv : (v : 𝓢'(E,F)) = (u : 𝓢'(E,F)) := orderInclusionCLM_toDistr 2 1 (by norm_num) u
  have hW (i : ι) : TemperedDistribution.MemSobolev 1 2 (∂_{b i} (u : 𝓢'(E,F))) := by
    have hh := TemperedDistribution.MemSobolev.lineDerivOp (s := 2) (f := u.toDistr)
      (m := b i) u.memSobolev_toDistr
    simpa only [show (2:ℝ)-1=1 by norm_num] using hh
  let w (i : ι) : H^{1}(E,F) := (hW i).toBesselPotentialSpace
  have hw i : (w i : 𝓢'(E,F)) = ∂_{b i} (u : 𝓢'(E,F)) :=
    TemperedDistribution.MemSobolev.toBesselPotentialSpace_toDistr _
  have hP : toL2CLM v = toL2OfNonnegCLM 2 (by norm_num) u := by
    apply injective_L2
    simp only [Lp.toTemperedDistributionCLM_apply,toL2CLM_toDistr,toL2OfNonnegCLM_toDistr,hv]
  have hD i : toL2CLM (w i) = lineDerivToL2CLM (b i) v := by
    apply injective_L2
    simp only [Lp.toTemperedDistributionCLM_apply,toL2CLM_toDistr,lineDerivToL2CLM_toDistr,hw,hv]
  have hsum : (∑ i, lineDerivToL2CLM (b i) (w i)) = laplacianToL2CLM u := by
    apply injective_L2
    simp only [map_sum,Lp.toTemperedDistributionCLM_apply,lineDerivToL2CLM_toDistr,hw,
      laplacianToL2CLM_toDistr]
    exact (TemperedDistribution.laplacian_eq_sum b (u : 𝓢'(E,F))).symm
  have hgreen i := re_inner_lineDerivToL2CLM_add_eq_zero (b i) v (w i)
  simp only [hD,hP] at hgreen
  have hi i : ‖lineDerivToL2CLM (b i) v‖^2 =
      -(inner ℂ (toL2OfNonnegCLM 2 (by norm_num) u) (lineDerivToL2CLM (b i) (w i))).re := by
    have hn := norm_sq_eq_re_inner (𝕜 := ℂ) (lineDerivToL2CLM (b i) v)
    change ‖lineDerivToL2CLM (b i) v‖^2 =
      (inner ℂ (lineDerivToL2CLM (b i) v) (lineDerivToL2CLM (b i) v)).re at hn
    linarith [hgreen i]
  change (∑ i, ‖lineDerivToL2CLM (b i) v‖^2) = _
  simp_rw [hi]
  rw [Finset.sum_neg_distrib,← hsum,inner_sum]
  simp only [← RCLike.re_eq_complex_re,map_sum]

/--
H² kinetic interpolation follows from the proved exact Green identity and native Cauchy–Schwarz.

Project Koios declaration ID: `ANALYSIS-DENSITY-LEM-023`.

The basis derivative sum and both actual L² norms use native ordinary derivatives without a
Fourier rescaling. Complete proof:
`ANALYSIS-DENSITY-LEM-021-second-order-sobolev-approximation.tex`; `AUD-SRC-054`.
-/
lemma sum_sq_lineDeriv_le_norm_mul_norm_laplacian {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) (u : H^{2}(E,F)) :
    (∑ i, ‖lineDerivToL2CLM (b i) (orderInclusionCLM 2 1 (by norm_num) u)‖^2) ≤
      ‖toL2OfNonnegCLM 2 (by norm_num) u‖*‖laplacianToL2CLM u‖ := by
  rw [sum_sq_lineDeriv_eq_neg_re_inner_laplacian b]
  exact (neg_le_abs _).trans ((Complex.abs_re_le_norm _).trans (norm_inner_le_norm _ _))

end ProjectKoios.BesselPotentialSpace

/-!
## I. Second-order proof schematic

```mermaid
flowchart TD
    native["Native order monotonicity and derivative loss"]
    actual["DENSITY-DEF-009..011: unchanged distribution, actual original/Laplacian L2"]
    closedGraph["Banach closed graph gives genuine continuity"]
    approx["DENSITY-LEM-021: one compact-smooth H2 approximation controls both norms"]
    green["DENSITY-LEM-022/023: actual weak H2 Green and kinetic interpolation"]
    native --> actual --> closedGraph --> approx
    actual --> green
```
-/
