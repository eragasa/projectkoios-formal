/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.Distribution.Distribution
public import Mathlib.Analysis.Distribution.Sobolev
public import Mathlib.Analysis.Distribution.SchwartzSpace.Deriv
public import Mathlib.Analysis.Distribution.SchwartzSpace.CompactSupport
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.SobolevFirstOrder
public import ProjectKoios.Mathematics.ForMathlib.Analysis.FunctionalSpaces.BesselPotentialSpace
import Mathlib.MeasureTheory.Function.LpSeminorm.Indicator
import Mathlib.Tactic.LinearCombination
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NormNum

/-!
# Local weak Sobolev regularity and Schrödinger localization

Ordinary distributions gain guarded local L²/H² predicates and exact real-cutoff product rules.

## i. Overview

The domain is a finite-dimensional real inner-product space with its Borel structure and Lebesgue
volume. Function-level local L² also admits an explicit measure. The ordinary distribution carrier
and real compact test functions are Mathlib's existing ones; complex wavefunctions are vector-valued
outputs over the real scalar field. No competing distribution, Sobolev or physical-state quotient
is introduced. Local H² is expressed by actual local L² representatives of the distribution and
all first/mixed second weak directional derivatives, not by totalized classical derivatives.

Multiplication is the adopted test-multiplication CLM followed by its compact-convergence transpose.
The local notation `M[g]` abbreviates that expression only: it is not a new public multiplication
operator. A real Schwartz multiplier is smooth and bounded with bounded derivatives; real smooth
compact cutoffs use the existing compact-support-to-Schwartz construction. The formulas also hold
for nonsmooth inputs that need not be tempered. The ordinary weak Laplacian is displayed as the
finite trace in a supplied orthonormal basis. Its cross term is bilinear, not sesquilinear.

The potential-product guard is proved by local L² × L² → L¹ Hölder. Given a weak H²-local solution
of −Δf + vf = 0, guarded injectivity then proves vf is locally L². The localization identity alone
does not need that H² hypothesis; it is valid as a distribution identity with rough derivative terms.
An actual global complex L²/H² class has this local interpretation by transport through compact
tests. The converse local weak-H² / compact-cutoff Bessel-H² equivalence remains unproved, as do
local regularity from a physical operator/form domain, fractional/Carleman estimates,
continuation and nonvanishing. Source-neutral approximation and form closure (`AUD-SRC-041`)
feed Sections F–H: actual local first weak derivatives yield cutoff global Bessel-H¹ and its
Green correction without original global L²/H². Complex weak testing and exact scalar energy
are assembled in the Garrigue leaf, not asserted by these local carrier lemmas alone. Section I
now proves restriction of guarded ordinary first weak derivatives from the whole domain to an
arbitrary open set. It uses native compact-test inclusion, not PDE/wavefunction translation.
The selected scalar n > 2 positive-measure mass implication is in the source leaf (`AUD-SRC-053`);
no UCP, spin/SOC operator or HK conclusion is supplied here.
Section K now upgrades the same actual H¹ cutoff to H² from actual first/mixed second weak
representatives, with its genuine a.e. Laplacian product and exact factor two. It also proves
real-Banach basis extraction/trace and the compact closed-ball terminal-mass guard. This is a
proved needed direction, not a full local-H²/Bessel-cutoff equivalence or a pointwise rough
Hessian. Source/proof record: `AUD-SRC-054`; complete four-proof companion
`ANALYSIS-LOCAL-LEM-027-weak-local-h2-cutoff.tex`.

Promotion target: Mathlib `Analysis/Distribution/LocalSobolev.lean` (a proposed new file), namespaces
`MeasureTheory` for function-local L² and `Distribution` for weak regularity and calculus. The
local staging module imports only Mathlib and the same generic staging tree. Its genuine outside consumer is the adopted-carrier
`QuantumMechanics/HilbertSpaces/SpaceD/SobolevLaplacian.lean` binding. Promotion intent is not a
submission, port or acceptance claim. Scope/provenance: `AUD-SRC-038`.

## ii. Key results

- `LocallyMemL2On.locallyIntegrableOn_smul`: the rough potential-product integrability guard.
- `MemLocalSobolevTwo`: local L² weak derivatives through order two, including mixed directions.
- `MemLocalSobolevTwo.schwartz_mul`: cutoff stability on ordinary distributions.
- `potential_smul_locallyMemL2_of_weak_eq`: the weak equation improves the product to local L².
- `localized_weak_eq`: exact guarded distributional cutoff identity.
- `memLocalSobolevTwo_of_memSobolev`: adopted global H² has the local weak interpretation.
- `lineDerivOp_tempered_eq_of_ofFun_eq`: ordinary global L² weak derivative equality reflects to tempered equality.
- `exists_memSobolev_one_cutoff_of_locallyL2_weak_derivatives`: compact-local first weak derivatives yield an actual cutoff Bessel-H¹ class.
- `exists_bessel_one_cutoff_of_locallyL2_basis_weak_derivatives`: actual H¹ cutoff carrier and a.e. function/derivative identities from basis witnesses.
- `exists_bessel_one_cutoff_with_green_identity`: actual integrable cutoff-energy terms and the
  weak first-order Green correction, with no global regularity premise on the original function.

## iii. Table of contents

- A. Compact-subset local L² and integrability guards
- B. Ordinary-distribution cutoff calculus
- C. Weak local Sobolev predicates
- D. Guarded weak Schrödinger localization
- E. Compatibility with the adopted global Sobolev API
- F. Compact-local first-derivative cutoff bridge
- G. Actual cutoff H¹ function and derivative realizations
- H. Weak-local cutoff Green identities
- I. Guarded first weak derivative restriction
- J. First-order proof schematic
- K. Actual weak-local H² cutoff and trace prerequisites
- L. Second-order local proof schematic

## iv. References

- Pinned Mathlib `Analysis/Distribution/{Distribution,TestFunction,Sobolev}.lean`, guarded
  `ofFun`, injectivity, native test multiplication, weak derivatives and global Sobolev regularity;
  `MeasureTheory/Function/{LocallyIntegrable,L2Space}.lean`, compact-subset local integrability
  and Hölder. Exact revisions and overlap inspection are recorded in `AUD-SRC-038`.
- [Garrigue2018] L. Garrigue, DOI `10.1007/s11040-018-9287-z`, corrected arXiv:1804.07564v7,
  Theorem 1.1, pp. 2–3 (H²-local distributional solution); Proposition 2.1 and §2 Steps 1–2,
  pp. 5–6 (localization context). These supporting lemmas are not the paper's UCP theorem.
  The compact-local weak-derivative predicate is explicit; equivalence to the source's other
  possible H²-local realizations is not inferred by notation.
- Pinned PhyslibAlpha `Distribution.multiplyDistribution`, `lineDerivCLM_ofFun` and
  `SchwartzMap.ofTestFunction` were checked for overlap. The adopted native test-transpose
  primitive is used directly; no Alpha proof is copied or physics dependency added to staging.
- Complete proofs: `ANALYSIS-LOCAL-LEM-017-local-weak-localization.tex` in the matching
  `proofs/Mathematics/ForMathlib/Analysis/Distribution/` folder.
-/

@[expose] public section

open MeasureTheory TopologicalSpace Set
open scoped Distributions SchwartzMap LineDeriv ContDiff Laplacian

/-!
## A. Compact-subset local L² and integrability guards
-/

namespace ProjectKoios.MeasureTheory
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  {Ω : Opens E} {μ : Measure E}

/--
L² integrability on every compact subset of the supplied set.

Project Koios declaration ID: `ANALYSIS-LOCAL-DEF-001`.

This is a predicate on existing functions, not a new L² quotient. Compact subsets include the empty set. The measure is explicit; Lebesgue volume is used by the distributional Sobolev predicates below.
-/
def LocallyMemL2On (f : E → F) (s : Set E) (μ : Measure E) : Prop :=
  ∀ K : Set E, K ⊆ s → IsCompact K → MemLp f 2 (μ.restrict K)

omit [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] [NormedSpace ℝ F] in
/--
Global L² membership implies compact-subset local L² membership.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-001`.

Restriction decreases the measure, so this requires neither a finite total measure nor any regularity of a representative.
-/
lemma LocallyMemL2On.of_memLp {f : E → F} (hf : MemLp f 2 μ) :
    LocallyMemL2On f Ω μ := by
  intro K _ _
  exact hf.mono_measure Measure.restrict_le_self

omit [BorelSpace E] [NormedSpace ℝ F] in
/--
Compact-subset local L² membership implies actual local integrability on an open set.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-002`.

Finiteness of the measure on compact sets permits L² to L¹ on each compact subset. This supplies the guard needed to interpret Distribution.ofFun rather than its totalized fallback.
-/
lemma LocallyMemL2On.locallyIntegrableOn [IsFiniteMeasureOnCompacts μ]
    {f : E → F} (hf : LocallyMemL2On f Ω μ) : LocallyIntegrableOn f Ω μ := by
  apply (locallyIntegrableOn_iff Ω.isOpen.isLocallyClosed).mpr
  intro K hKΩ hK
  have : IsFiniteMeasure (μ.restrict K) := isFiniteMeasure_restrict.mpr hK.measure_ne_top
  exact (hf K hKΩ hK).integrable (by norm_num)

omit [BorelSpace E] in
/--
A locally square-integrable real potential times a locally square-integrable vector function is locally integrable.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-003`.

Hölder is applied on each compact subset with exponents 2, 2 and 1. No L² membership of the product is inferred from these hypotheses alone.
-/
lemma LocallyMemL2On.locallyIntegrableOn_smul {v : E → ℝ} {f : E → F}
    (hv : LocallyMemL2On v Ω μ) (hf : LocallyMemL2On f Ω μ) :
    LocallyIntegrableOn (fun x => v x • f x) Ω μ := by
  apply (locallyIntegrableOn_iff Ω.isOpen.isLocallyClosed).mpr
  intro K hKΩ hK
  exact memLp_one_iff_integrable.mp ((hv K hKΩ hK).smul (hf K hKΩ hK))

omit [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] [NormedSpace ℝ F] in
/--
Local L² membership is closed under addition.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-004`.

Both inputs concern the same set and restricted measure.
-/
lemma LocallyMemL2On.add {f h : E → F}
    (hf : LocallyMemL2On f Ω μ) (hh : LocallyMemL2On h Ω μ) :
    LocallyMemL2On (f + h) Ω μ := by
  intro K hKΩ hK
  exact (hf K hKΩ hK).add (hh K hKΩ hK)

omit [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] in
/--
A constant real multiple preserves local L² membership.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-005`.

This is the existing L² scalar action, with no choice of representative.
-/
lemma LocallyMemL2On.smul (c : ℝ) {f : E → F} (hf : LocallyMemL2On f Ω μ) :
    LocallyMemL2On (c • f) Ω μ := by
  intro K hKΩ hK
  exact (hf K hKΩ hK).const_smul c

omit [FiniteDimensional ℝ E] in
/--
A real Schwartz multiplier preserves compact-subset local L² membership.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-006`.

The actual bounded multiplier is in L∞ for each restricted measure; compact smooth cutoffs are available through the existing compact-support-to-Schwartz construction.
-/
lemma LocallyMemL2On.schwartz_smul (g : 𝓢(E, ℝ)) {f : E → F}
    (hf : LocallyMemL2On f Ω μ) : LocallyMemL2On (fun x => g x • f x) Ω μ := by
  intro K hKΩ hK
  exact (g.memLp_top (μ.restrict K)).smul (hf K hKΩ hK)
end ProjectKoios.MeasureTheory

/-!
## B. Ordinary-distribution cutoff calculus
-/

namespace ProjectKoios.Distribution
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  {Ω : Opens E}

local notation "M[" g "]" =>
  ContinuousLinearMap.precompCompactConvergenceCLM F
    (TestFunction.bilinLeftCLM (ContinuousLinearMap.mul ℝ ℝ)
      (SchwartzMap.smooth (g : 𝓢(E, ℝ)) ⊤))

omit [CompleteSpace F] in
/--
Native test transposition agrees with multiplication of a locally integrable function by a real Schwartz function.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-007`.

The locally integrable input guard is explicit. Real test functions and real scalar multiplication are used even for complex-valued outputs; no second distribution multiplication carrier is defined.
-/
lemma ofFun_schwartz_smul (g : 𝓢(E, ℝ)) {f : E → F}
    (hf : LocallyIntegrableOn f Ω volume) :
    _root_.Distribution.ofFun Ω (fun x => g x • f x) volume ⊤ =
      M[g] (_root_.Distribution.ofFun Ω f volume ⊤) := by
  ext φ
  rw [_root_.Distribution.ofFun_apply
    (LocallyIntegrableOn.continuousOn_smul Ω.isOpen.isLocallyClosed hf g.continuous.continuousOn)]
  change (∫ x, φ x • (g x • f x)) =
    _root_.Distribution.ofFun Ω f volume ⊤
      (TestFunction.bilinLeftCLM (ContinuousLinearMap.mul ℝ ℝ) (g.smooth ⊤) φ)
  rw [_root_.Distribution.ofFun_apply hf]
  congr 1
  ext x
  simp [smul_smul]

omit [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] [CompleteSpace F] in
/--
The weak directional Leibniz rule holds on ordinary distributions with a real Schwartz multiplier.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-008`.

The distribution may be nonsmooth and need not be tempered. Multiplication is the adopted continuous test-multiplication transpose, displayed directly in the type.
-/
lemma lineDerivOp_schwartz_mul (g : 𝓢(E, ℝ)) (u : 𝓓'(Ω, F)) (m : E) :
    ∂_{m} (M[g] u) = M[g] (∂_{m} u) + M[(∂_{m} g : 𝓢(E, ℝ))] u := by
  have htest (φ : 𝓓(Ω, ℝ)) :
      ∂_{m} (TestFunction.bilinLeftCLM (ContinuousLinearMap.mul ℝ ℝ) (g.smooth ⊤) φ) =
        TestFunction.bilinLeftCLM (ContinuousLinearMap.mul ℝ ℝ) (g.smooth ⊤) (∂_{m} φ) +
        TestFunction.bilinLeftCLM (ContinuousLinearMap.mul ℝ ℝ)
          ((∂_{m} g : 𝓢(E, ℝ)).smooth ⊤) φ := by
    have hφ : Differentiable ℝ φ := φ.contDiff.differentiable (by simp)
    ext x
    simp only [TestFunction.lineDerivOp_eq_lineDerivCLM (𝕜 := ℝ),
      TestFunction.lineDerivCLM_apply, le_top, ite_true,
      TestFunction.bilinLeftCLM_apply, add_apply,
      SchwartzMap.lineDerivOp_apply_eq_fderiv]
    change lineDeriv ℝ ((φ : E → ℝ) * (g : E → ℝ)) x m =
      lineDeriv ℝ φ x m * g x + φ x * fderiv ℝ g x m
    rw [(hφ.differentiableAt.mul g.differentiableAt).lineDeriv_eq_fderiv,
      hφ.differentiableAt.lineDeriv_eq_fderiv,
      fderiv_mul hφ.differentiableAt g.differentiableAt]
    simp [mul_comm, add_comm]
  ext φ
  simp only [_root_.Distribution.lineDerivOp_apply_apply, add_apply]
  change u (TestFunction.bilinLeftCLM (ContinuousLinearMap.mul ℝ ℝ) (g.smooth ⊤) (- ∂_{m} φ)) =
    (∂_{m} u) (TestFunction.bilinLeftCLM (ContinuousLinearMap.mul ℝ ℝ) (g.smooth ⊤) φ) +
      u (TestFunction.bilinLeftCLM (ContinuousLinearMap.mul ℝ ℝ) ((∂_{m} g : 𝓢(E, ℝ)).smooth ⊤) φ)
  rw [_root_.Distribution.lineDerivOp_apply_apply, htest]
  simp only [map_neg, map_add]
  abel

omit [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] [CompleteSpace F] in
/--
Two weak directions give the full mixed product expansion.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-009`.

The directions need not coincide. No commutation of weak derivatives is needed: the stated mixed order is preserved in each term.
-/
lemma mixed_lineDerivOp_schwartz_mul (g : 𝓢(E, ℝ)) (u : 𝓓'(Ω, F)) (m n : E) :
    ∂_{n} (∂_{m} (M[g] u)) =
      M[g] (∂_{n} (∂_{m} u)) +
      M[(∂_{n} g : 𝓢(E, ℝ))] (∂_{m} u) +
      M[(∂_{m} g : 𝓢(E, ℝ))] (∂_{n} u) +
      M[(∂_{n} (∂_{m} g) : 𝓢(E, ℝ))] u := by
  simp only [lineDerivOp_schwartz_mul, LineDeriv.lineDerivOp_add]
  abel

omit [MeasurableSpace E] [BorelSpace E] [CompleteSpace F] in
/--
Tracing the weak second product rule gives the localized Laplacian identity.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-010`.

The ordinary distributional Laplacian is written as a finite orthonormal-basis trace, not as a new Laplacian operator or an unproved basis-independence interface. The cutoff Laplacian is the existing Schwartz Laplacian. The cross term is bilinear, with factor two and no conjugation; an empty basis is allowed.
-/
lemma trace_schwartz_mul {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) (g : 𝓢(E, ℝ)) (u : 𝓓'(Ω, F)) :
    (∑ i, ∂_{b i} (∂_{b i} (M[g] u))) =
      M[g] (∑ i, ∂_{b i} (∂_{b i} u)) +
      (2 : ℝ) • (∑ i, M[(∂_{b i} g : 𝓢(E, ℝ))] (∂_{b i} u)) +
      M[(Δ g : 𝓢(E, ℝ))] u := by
  have hsum (gs : ι → 𝓢(E, ℝ)) : M[(∑ i, gs i : 𝓢(E, ℝ))] u = ∑ i, M[gs i] u := by
    ext φ
    simp only [sum_apply]
    change u (TestFunction.bilinLeftCLM (ContinuousLinearMap.mul ℝ ℝ)
      ((∑ i, gs i : 𝓢(E, ℝ)).smooth ⊤) φ) = ∑ i, u
        (TestFunction.bilinLeftCLM (ContinuousLinearMap.mul ℝ ℝ) ((gs i).smooth ⊤) φ)
    have ht : TestFunction.bilinLeftCLM (ContinuousLinearMap.mul ℝ ℝ)
        ((∑ i, gs i : 𝓢(E, ℝ)).smooth ⊤) φ =
          ∑ i, TestFunction.bilinLeftCLM (ContinuousLinearMap.mul ℝ ℝ) ((gs i).smooth ⊤) φ := by
      ext x
      simp
    rw [ht, map_sum]
  rw [SchwartzMap.laplacian_eq_sum b, hsum]
  simp only [mixed_lineDerivOp_schwartz_mul, Finset.sum_add_distrib, map_sum]
  rw [two_smul ℝ]
  abel

/-!
## C. Weak local Sobolev predicates
-/

/--
An ordinary distribution is represented by an actual locally square-integrable function.

Project Koios declaration ID: `ANALYSIS-LOCAL-DEF-002`.

The representative uses compact-subset L² membership with Lebesgue volume. Local integrability follows from that predicate, so this definition cannot be satisfied merely by applying ofFun to an unguarded nonintegrable function.
-/
def IsLocallyL2 (u : 𝓓'(Ω, F)) : Prop :=
  ∃ f : E → F, ProjectKoios.MeasureTheory.LocallyMemL2On f Ω volume ∧
    _root_.Distribution.ofFun Ω f volume ⊤ = u

/--
Weak local H² means local L² representability of the distribution and all first and mixed second directional derivatives.

Project Koios declaration ID: `ANALYSIS-LOCAL-DEF-003`.

This is a predicate on Mathlib ordinary distributions, not a new state or Sobolev carrier. All real directions are quantified, not only a selected diagonal trace. The equivalence with compact-cutoff Bessel H² is not established by this definition.
-/
def MemLocalSobolevTwo (u : 𝓓'(Ω, F)) : Prop :=
  IsLocallyL2 u ∧ (∀ m : E, IsLocallyL2 (∂_{m} u)) ∧
    ∀ m n : E, IsLocallyL2 (∂_{n} (∂_{m} u))

omit [CompleteSpace F] in
/--
L²-local representability of ordinary distributions is closed under addition.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-011`.

Witness functions are added using actual local integrability and the adopted additivity of ofFun.
-/
lemma IsLocallyL2.add {u v : 𝓓'(Ω, F)} (hu : IsLocallyL2 u) (hv : IsLocallyL2 v) :
    IsLocallyL2 (u + v) := by
  obtain ⟨f, hf, rfl⟩ := hu
  obtain ⟨h, hh, rfl⟩ := hv
  exact ⟨f + h, hf.add hh,
    _root_.Distribution.ofFun_add hf.locallyIntegrableOn hh.locallyIntegrableOn⟩

omit [CompleteSpace F] in
/--
A constant real multiple preserves L²-local representability.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-012`.

The representative is scaled by the same real constant.
-/
lemma IsLocallyL2.smul (c : ℝ) {u : 𝓓'(Ω, F)} (hu : IsLocallyL2 u) :
    IsLocallyL2 (c • u) := by
  obtain ⟨f, hf, rfl⟩ := hu
  exact ⟨c • f, hf.smul c, _root_.Distribution.ofFun_smul c⟩

omit [CompleteSpace F] in
/--
Smooth real Schwartz multiplication preserves L²-local representability.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-013`.

The native test-transpose action is identified with the locally square-integrable representative product.
-/
lemma IsLocallyL2.schwartz_mul (g : 𝓢(E, ℝ)) {u : 𝓓'(Ω, F)} (hu : IsLocallyL2 u) :
    IsLocallyL2 (M[g] u) := by
  obtain ⟨f, hf, rfl⟩ := hu
  exact ⟨fun x => g x • f x, hf.schwartz_smul g,
    ofFun_schwartz_smul g hf.locallyIntegrableOn⟩

omit [CompleteSpace F] in
/--
Real Schwartz localization preserves weak local H².

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-014`.

First and mixed second product rules reduce every derivative to bounded smooth multiples of the supplied local weak-derivative representatives. No global L² assumption or classical smoothness of the input is required.
-/
lemma MemLocalSobolevTwo.schwartz_mul (g : 𝓢(E, ℝ)) {u : 𝓓'(Ω, F)}
    (hu : MemLocalSobolevTwo u) : MemLocalSobolevTwo (M[g] u) := by
  refine ⟨hu.1.schwartz_mul g, ?_, ?_⟩
  · intro m
    rw [lineDerivOp_schwartz_mul]
    exact ((hu.2.1 m).schwartz_mul g).add (hu.1.schwartz_mul (∂_{m} g))
  · intro m n
    rw [mixed_lineDerivOp_schwartz_mul]
    exact ((((hu.2.2 m n).schwartz_mul g).add
      ((hu.2.1 m).schwartz_mul (∂_{n} g))).add
      ((hu.2.1 n).schwartz_mul (∂_{m} g))).add
      (hu.1.schwartz_mul (∂_{n} (∂_{m} g)))

/--
A guarded regular distribution is L²-locally representable exactly when its given function is locally L².

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-015`.

The locally integrable input premise is essential: injectivity of ofFun gives equality only a.e. on the open set. Compact restrictions transport this equality; no pointwise conclusion is asserted.
-/
lemma IsLocallyL2.ofFun_iff {f : E → F} (hf : LocallyIntegrableOn f Ω volume) :
    IsLocallyL2 (_root_.Distribution.ofFun Ω f volume ⊤) ↔
      ProjectKoios.MeasureTheory.LocallyMemL2On f Ω volume := by
  constructor
  · rintro ⟨h, hh, heq⟩ K hKΩ hK
    have hae := _root_.Distribution.ofFun_injective hh.locallyIntegrableOn hf heq
    exact (memLp_congr_ae (ae_restrict_of_ae_restrict_of_subset hKΩ hae)).mp (hh K hKΩ hK)
  · intro h
    exact ⟨f, h, rfl⟩

/-!
## D. Guarded weak Schrödinger localization
-/

/--
A weak H²-local Schrödinger equation forces its potential product to be locally L².

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-016`.

Local L² of the real potential and wavefunction first gives a genuine locally integrable product. The equation identifies its distribution with the finite trace of local L² weak second derivatives, and guarded injectivity transfers that representability back to the product. This does not derive H²-local regularity from an operator domain.
-/
lemma potential_smul_locallyMemL2_of_weak_eq {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) {v : E → ℝ} {f : E → F}
    (hv : ProjectKoios.MeasureTheory.LocallyMemL2On v Ω volume)
    (hf : ProjectKoios.MeasureTheory.LocallyMemL2On f Ω volume)
    (hH2 : MemLocalSobolevTwo (_root_.Distribution.ofFun Ω f volume ⊤))
    (heq : (∑ i, ∂_{b i} (∂_{b i} (_root_.Distribution.ofFun Ω f volume ⊤))) =
      _root_.Distribution.ofFun Ω (fun x => v x • f x) volume ⊤) :
    ProjectKoios.MeasureTheory.LocallyMemL2On (fun x => v x • f x) Ω volume := by
  apply (IsLocallyL2.ofFun_iff (hv.locallyIntegrableOn_smul hf)).mp
  rw [← heq]
  classical
  apply Finset.sum_induction
  · intro a c ha hc
    exact ha.add hc
  · exact ⟨0, fun K _ _ => MemLp.zero,
      _root_.Distribution.ofFun_zero⟩
  · intro i _
    exact hH2.2.2 (b i) (b i)

omit [CompleteSpace F] in
/--
A guarded weak Schrödinger equation satisfies the exact cutoff localization identity.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-017`.

With the source sign convention −Δf + vf = 0, the hypothesis is the equivalent weak trace identity Δf = vf. The conclusion is Δ(gf) = g(vf) + 2 Σ (Dᵢg)(Dᵢf) + (Δg)f in ordinary distributions. Rough first derivatives remain distributions; their L²-local regularity requires the separate H²-local hypothesis. The equation is not a UCP or nonvanishing assumption.
-/
lemma localized_weak_eq {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) (g : 𝓢(E, ℝ)) {v : E → ℝ} {f : E → F}
    (hv : ProjectKoios.MeasureTheory.LocallyMemL2On v Ω volume)
    (hf : ProjectKoios.MeasureTheory.LocallyMemL2On f Ω volume)
    (heq : (∑ i, ∂_{b i} (∂_{b i} (_root_.Distribution.ofFun Ω f volume ⊤))) =
      _root_.Distribution.ofFun Ω (fun x => v x • f x) volume ⊤) :
    (∑ i, ∂_{b i} (∂_{b i}
      (_root_.Distribution.ofFun Ω (fun x => g x • f x) volume ⊤))) =
      _root_.Distribution.ofFun Ω (fun x => g x • (v x • f x)) volume ⊤ +
      (2 : ℝ) • (∑ i, M[(∂_{b i} g : 𝓢(E, ℝ))]
        (∂_{b i} (_root_.Distribution.ofFun Ω f volume ⊤))) +
      _root_.Distribution.ofFun Ω (fun x => (Δ g : 𝓢(E, ℝ)) x • f x) volume ⊤ := by
  rw [ofFun_schwartz_smul g hf.locallyIntegrableOn, trace_schwartz_mul, heq,
    ← ofFun_schwartz_smul g (hv.locallyIntegrableOn_smul hf),
    ← ofFun_schwartz_smul (Δ g) hf.locallyIntegrableOn]

/-!
## E. Compatibility with the adopted global Sobolev API
-/

/--
An L² weak directional derivative identified in tempered distributions is the same derivative on ordinary compact tests.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-018`.

The scalar codomain is complex. A real compact test is embedded into complex Schwartz space, with its derivative identified explicitly. Both L² representatives are locally integrable before ofFun is evaluated; no smoothness of either input is assumed.
-/
lemma lineDerivOp_ofFun_of_tempered_eq (u v : Lp ℂ 2 (volume : Measure E)) (m : E)
    (heq : ∂_{m} (u : 𝓢'(E, ℂ)) = (v : 𝓢'(E, ℂ))) :
    ∂_{m} (_root_.Distribution.ofFun Ω u volume ⊤) =
      _root_.Distribution.ofFun Ω v volume ⊤ := by
  ext φ
  let φc : 𝓢(E, ℂ) :=
    (φ.hasCompactSupport.comp_left (map_zero Complex.ofRealCLM)).toSchwartzMap
      (Complex.ofRealCLM.contDiff.comp φ.contDiff)
  have hφ : Differentiable ℝ φ := φ.contDiff.differentiable (by simp)
  have hder (x : E) : (∂_{m} φc : 𝓢(E, ℂ)) x = ((∂_{m} φ : 𝓓(Ω, ℝ)) x : ℂ) := by
    simp only [SchwartzMap.lineDerivOp_apply_eq_fderiv,
      TestFunction.lineDerivOp_eq_lineDerivCLM (𝕜 := ℝ),
      TestFunction.lineDerivCLM_apply, le_top, ite_true]
    change fderiv ℝ (Complex.ofRealCLM ∘ φ) x m = ((lineDeriv ℝ (φ : E → ℝ) x m : ℝ) : ℂ)
    rw [Complex.ofRealCLM.fderiv_comp_left hφ.differentiableAt,
      hφ.differentiableAt.lineDeriv_eq_fderiv]
    rfl
  have h := congrArg (fun T : 𝓢'(E, ℂ) => T φc) heq
  rw [_root_.TemperedDistribution.lineDerivOp_apply_apply, map_neg,
    Lp.toTemperedDistribution_apply, Lp.toTemperedDistribution_apply] at h
  rw [_root_.Distribution.lineDerivOp_apply_apply, map_neg,
    _root_.Distribution.ofFun_apply (((Lp.memLp u).locallyIntegrable (by norm_num)).locallyIntegrableOn Ω),
    _root_.Distribution.ofFun_apply (((Lp.memLp v).locallyIntegrable (by norm_num)).locallyIntegrableOn Ω)]
  have hval (x : E) : φc x = (φ x : ℂ) := rfl
  simpa only [hder, hval, Complex.real_smul, smul_eq_mul] using h

/--
An actual global complex H² class has the weak H²-local interpretation.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-019`.

The proof reuses Mathlib Sobolev derivative monotonicity and L² representability, then transports each first and mixed second derivative through compact tests. This is the global-to-local direction only, not the converse compact-localization characterization or physical Hamiltonian regularity.
-/
lemma memLocalSobolevTwo_of_memSobolev (u : Lp ℂ 2 (volume : Measure E))
    (hu : _root_.TemperedDistribution.MemSobolev 2 2 (u : 𝓢'(E, ℂ))) :
    MemLocalSobolevTwo (_root_.Distribution.ofFun Ω u volume ⊤) := by
  refine ⟨⟨u, ProjectKoios.MeasureTheory.LocallyMemL2On.of_memLp (Lp.memLp u), rfl⟩, ?_, ?_⟩
  · intro m
    have hm := _root_.TemperedDistribution.MemSobolev.lineDerivOp (m := m) hu
    obtain ⟨v, hv⟩ := _root_.TemperedDistribution.memSobolev_zero_iff.mp (hm.mono (by norm_num))
    exact ⟨v, ProjectKoios.MeasureTheory.LocallyMemL2On.of_memLp (Lp.memLp v),
      (lineDerivOp_ofFun_of_tempered_eq u v m hv).symm⟩
  · intro m n
    have hm := _root_.TemperedDistribution.MemSobolev.lineDerivOp (m := m) hu
    obtain ⟨v, hv⟩ := _root_.TemperedDistribution.memSobolev_zero_iff.mp (hm.mono (by norm_num))
    have hn := _root_.TemperedDistribution.MemSobolev.lineDerivOp (m := n) hm
    obtain ⟨w, hw⟩ := _root_.TemperedDistribution.memSobolev_zero_iff.mp (hn.mono (by norm_num))
    refine ⟨w, ProjectKoios.MeasureTheory.LocallyMemL2On.of_memLp (Lp.memLp w), ?_⟩
    rw [lineDerivOp_ofFun_of_tempered_eq u v m hv]
    apply (lineDerivOp_ofFun_of_tempered_eq v w n ?_).symm
    rw [← hv]
    exact hw
end ProjectKoios.Distribution

/-!
## F. Compact-local first-derivative cutoff bridge

The ordinary and tempered test conventions differ: ordinary distributions use real compact tests,
whereas tempered distributions use complex Schwartz tests. Reflection below first embeds real
compact tests, then splits compact complex tests into real and imaginary parts and uses native
Schwartz-topology compact-support density. Local weak derivatives are globalized only after an
arbitrary global real test is multiplied by the cutoff to give a genuine test inside the open set.
All integral splittings use actual integrability of the cutoff products. This supplies the needed
H¹-local-to-cutoff-H¹ direction, not a full equivalence or a physical-domain regularity result.
The complete proof companion is `ANALYSIS-LOCAL-LEM-023-weak-local-h1-cutoff.tex`; `AUD-SRC-042`.
-/

namespace ProjectKoios.MeasureTheory
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/--
A compactly supported smooth multiplier inside the open set turns compact-local L² into actual global L².

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-020`.

The input function need not be globally square-integrable. Hölder is applied on the compact
topological support, then the product is extended using the measurable indicator identity;
vanishing of the multiplier outside its support is proved pointwise.
-/
lemma LocallyMemL2On.memLp_schwartz_smul_of_hasCompactSupport
    {Ω : Opens E} {f : E → F} (hf : LocallyMemL2On f Ω volume)
    (g : 𝓢(E,ℝ)) (hgc : HasCompactSupport (g : E → ℝ))
    (hgΩ : tsupport (g : E → ℝ) ⊆ Ω) :
    MemLp (fun x => g x • f x) 2 volume := by
  have hp : MemLp (fun x => g x • f x) 2 (volume.restrict (tsupport (g : E → ℝ))) :=
    (g.memLp_top (volume.restrict (tsupport (g : E → ℝ)))).smul (hf _ hgΩ hgc)
  have hi := (memLp_indicator_iff_restrict
    ((isClosed_tsupport (f := (g : E → ℝ))).measurableSet.nullMeasurableSet)).mpr hp
  have heq : (tsupport (g : E → ℝ)).indicator (fun x => g x • f x) = (fun x => g x • f x) := by
    ext x
    by_cases hx : x ∈ tsupport (g : E → ℝ)
    · simp [hx]
    · simp [hx, image_eq_zero_of_notMem_tsupport hx]
  rwa [heq] at hi
end ProjectKoios.MeasureTheory

namespace ProjectKoios.Distribution
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

/--
An ordinary global weak first derivative of actual complex L² classes is also their tempered weak derivative.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-021`.

Actual L² supplies both local integrability guards. Real compact tests embed into complex Schwartz
space with their derivatives explicitly identified. Compact complex tests split into real and
imaginary tests; native compact-support Schwartz density then establishes the full equality.
Neither pointwise differentiability nor an assumed ordinary-to-tempered injection is used.
-/
lemma lineDerivOp_tempered_eq_of_ofFun_eq (u v : Lp ℂ 2 (volume : Measure E)) (m : E)
    (heq : ∂_{m} (_root_.Distribution.ofFun (⊤ : Opens E) u volume ⊤) =
      _root_.Distribution.ofFun (⊤ : Opens E) v volume ⊤) :
    ∂_{m} (u : 𝓢'(E,ℂ)) = (v : 𝓢'(E,ℂ)) := by
  let toC (φ : 𝓓((⊤ : Opens E),ℝ)) : 𝓢(E,ℂ) :=
    (φ.hasCompactSupport.comp_left (map_zero Complex.ofRealCLM)).toSchwartzMap
      (Complex.ofRealCLM.contDiff.comp φ.contDiff)
  have hreal (φ : 𝓓((⊤ : Opens E),ℝ)) :
      (∂_{m} (u : 𝓢'(E,ℂ))) (toC φ) = (v : 𝓢'(E,ℂ)) (toC φ) := by
    have hφ : Differentiable ℝ φ := φ.contDiff.differentiable (by simp)
    have hder (x : E) : (∂_{m} (toC φ) : 𝓢(E,ℂ)) x = ((∂_{m} φ : 𝓓((⊤ : Opens E),ℝ)) x : ℂ) := by
      simp only [SchwartzMap.lineDerivOp_apply_eq_fderiv,
        TestFunction.lineDerivOp_eq_lineDerivCLM (𝕜 := ℝ),
        TestFunction.lineDerivCLM_apply, le_top, ite_true]
      change fderiv ℝ (Complex.ofRealCLM ∘ φ) x m = ((lineDeriv ℝ (φ : E → ℝ) x m : ℝ) : ℂ)
      rw [Complex.ofRealCLM.fderiv_comp_left hφ.differentiableAt,
        hφ.differentiableAt.lineDeriv_eq_fderiv]
      rfl
    have h := congrArg (fun T : 𝓓'((⊤ : Opens E),ℂ) => T φ) heq
    rw [_root_.Distribution.lineDerivOp_apply_apply, map_neg,
      _root_.Distribution.ofFun_apply (((Lp.memLp u).locallyIntegrable (by norm_num)).locallyIntegrableOn ⊤),
      _root_.Distribution.ofFun_apply (((Lp.memLp v).locallyIntegrable (by norm_num)).locallyIntegrableOn ⊤)] at h
    rw [_root_.TemperedDistribution.lineDerivOp_apply_apply, map_neg,
      Lp.toTemperedDistribution_apply, Lp.toTemperedDistribution_apply]
    have hval (x : E) : toC φ x = (φ x : ℂ) := rfl
    simpa only [hder,hval,Complex.real_smul,smul_eq_mul] using h
  apply DFunLike.ext'
  apply Continuous.ext_on SchwartzMap.dense_hasCompactSupport
    (∂_{m} (u : 𝓢'(E,ℂ))).continuous (v : 𝓢'(E,ℂ)).continuous
  intro φ hφ
  let φr : 𝓓((⊤ : Opens E),ℝ) :=
    ⟨fun x => (φ x).re, Complex.reCLM.contDiff.comp (φ.smooth ⊤),
      hφ.comp_left (map_zero Complex.reCLM), subset_univ _⟩
  let φi : 𝓓((⊤ : Opens E),ℝ) :=
    ⟨fun x => (φ x).im, Complex.imCLM.contDiff.comp (φ.smooth ⊤),
      hφ.comp_left (map_zero Complex.imCLM), subset_univ _⟩
  have hsplit : φ = toC φr + Complex.I • toC φi := by
    ext x
    change φ x = ((φ x).re : ℂ) + Complex.I * ((φ x).im : ℂ)
    simpa only [mul_comm] using (Complex.re_add_im (φ x)).symm
  rw [hsplit]
  simp only [map_add, map_smul, hreal]
  have hv := map_add (v : 𝓢'(E,ℂ)) (toC φr) (Complex.I • toC φi)
  simp only [map_smul] at hv
  exact hv.symm

/--
A locally represented weak first derivative gives the exact global weak derivative of a compact cutoff product.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-022`.

Both the function and supplied derivative are compact-locally L² on the open set, and the real
smooth cutoff has compact topological support strictly inside it. Every global compact real test
is multiplied by the cutoff to become a valid local test. Actual L² products guard all Bochner
integrals before splitting the derivative integral. The unlocalized input need not be global L².
-/
lemma localized_lineDerivOp_ofFun_top
    (Ω : Opens E) {u v : E → ℂ}
    (hu : ProjectKoios.MeasureTheory.LocallyMemL2On u Ω volume)
    (hv : ProjectKoios.MeasureTheory.LocallyMemL2On v Ω volume)
    (m : E) (g : 𝓢(E,ℝ)) (hgc : HasCompactSupport (g : E → ℝ))
    (hgΩ : tsupport (g : E → ℝ) ⊆ Ω)
    (heq : ∂_{m} (_root_.Distribution.ofFun Ω u volume ⊤) =
      _root_.Distribution.ofFun Ω v volume ⊤) :
    ∂_{m} (_root_.Distribution.ofFun (⊤ : Opens E) (fun x => g x • u x) volume ⊤) =
      _root_.Distribution.ofFun (⊤ : Opens E)
        (fun x => g x • v x + (∂_{m} g : 𝓢(E,ℝ)) x • u x) volume ⊤ := by
  have hgu := hu.memLp_schwartz_smul_of_hasCompactSupport g hgc hgΩ
  have hgv := hv.memLp_schwartz_smul_of_hasCompactSupport g hgc hgΩ
  have hds := SchwartzMap.tsupport_lineDerivOp_subset m g
  have hdc : HasCompactSupport (∂_{m} g : 𝓢(E,ℝ)) :=
    hgc.of_isClosed_subset (isClosed_tsupport (∂_{m} g : 𝓢(E,ℝ))) hds
  have hdgu := hu.memLp_schwartz_smul_of_hasCompactSupport (∂_{m} g) hdc (hds.trans hgΩ)
  have hgu1 := hgu.locallyIntegrable (by norm_num)
  have hgv1 := hgv.locallyIntegrable (by norm_num)
  have hdgu1 := hdgu.locallyIntegrable (by norm_num)
  ext φ
  let θ : 𝓓(Ω,ℝ) := ⟨fun x => φ x * g x, φ.contDiff.mul (g.smooth ⊤),
    hgc.mul_left, (tsupport_mul_subset_right (f := φ) (g := g)).trans hgΩ⟩
  have hφ : Differentiable ℝ φ := φ.contDiff.differentiable (by simp)
  have hg : Differentiable ℝ (g : E → ℝ) := g.differentiable
  have hder (x : E) : (∂_{m} θ : 𝓓(Ω,ℝ)) x =
      (∂_{m} φ : 𝓓((⊤ : Opens E),ℝ)) x * g x + φ x * (∂_{m} g : 𝓢(E,ℝ)) x := by
    simp only [TestFunction.lineDerivOp_eq_lineDerivCLM (𝕜 := ℝ),
      TestFunction.lineDerivCLM_apply, le_top, ite_true,
      SchwartzMap.lineDerivOp_apply_eq_fderiv]
    change lineDeriv ℝ (fun x => φ x * g x) x m =
      lineDeriv ℝ (φ : E → ℝ) x m * g x + φ x * fderiv ℝ (g : E → ℝ) x m
    have hmul : DifferentiableAt ℝ (fun y => φ y * g y) x := (hφ x).mul (hg x)
    rw [hmul.lineDeriv_eq_fderiv,
      (hφ x).lineDeriv_eq_fderiv, fderiv_fun_mul (hφ x) (hg x)]
    simp [mul_comm, add_comm]
  have h := congrArg (fun T : 𝓓'(Ω,ℂ) => T θ) heq
  rw [_root_.Distribution.lineDerivOp_apply_apply, map_neg,
    _root_.Distribution.ofFun_apply hu.locallyIntegrableOn,
    _root_.Distribution.ofFun_apply hv.locallyIntegrableOn] at h
  have hiA := (∂_{m} φ : 𝓓((⊤ : Opens E),ℝ)).integrable_smul (hgu1.locallyIntegrableOn ⊤)
  have hiB := φ.integrable_smul (hdgu1.locallyIntegrableOn ⊤)
  have hiC := φ.integrable_smul (hgv1.locallyIntegrableOn ⊤)
  have hfun : (fun x => (∂_{m} θ : 𝓓(Ω,ℝ)) x • u x) =
      (fun x => (∂_{m} φ : 𝓓((⊤ : Opens E),ℝ)) x • (g x • u x) +
        φ x • ((∂_{m} g : 𝓢(E,ℝ)) x • u x)) := by
    ext x
    rw [hder]
    simp only [add_smul, mul_smul]
  rw [hfun, integral_add hiA hiB] at h
  have hrhs : (fun x => θ x • v x) = fun x => φ x • (g x • v x) := by
    ext x
    exact mul_smul _ _ _
  rw [hrhs] at h
  rw [_root_.Distribution.lineDerivOp_apply_apply, map_neg,
    _root_.Distribution.ofFun_apply (hgu1.locallyIntegrableOn ⊤),
    _root_.Distribution.ofFun_apply ((hgv1.add hdgu1).locallyIntegrableOn ⊤)]
  have hsum : (fun x => φ x • (g x • v x + (∂_{m} g : 𝓢(E,ℝ)) x • u x)) =
      (fun x => φ x • (g x • v x) + φ x • ((∂_{m} g : 𝓢(E,ℝ)) x • u x)) := by
    ext x
    exact smul_add _ _ _
  rw [hsum, integral_add hiC hiB]
  linear_combination h

/--
Compact-local L² first weak derivatives produce an actual global Bessel-H¹ class after compact cutoff.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-023`.

The input is an actual function locally square-integrable on the supplied open set, with locally
square-integrable representatives of all first ordinary weak directional derivatives. The real
cutoff has compact topological support inside that set. Its product is represented by an actual
global L² class equal to the product only a.e.; every first basis derivative has an actual L²
witness by the proved local-to-global test calculation and ordinary-to-tempered reflection.
The global H¹ characterization applies without H², global L² of the original input, classical
differentiability or a physical operator domain. This is one needed direction, not a full local
Sobolev equivalence or an admissible complex Schrödinger test theorem.
-/
lemma exists_memSobolev_one_cutoff_of_locallyL2_weak_derivatives
    (Ω : Opens E) {f : E → ℂ}
    (hf : ProjectKoios.MeasureTheory.LocallyMemL2On f Ω volume)
    (hdf : ∀ m : E, IsLocallyL2 (∂_{m} (_root_.Distribution.ofFun Ω f volume ⊤)))
    (g : 𝓢(E,ℝ)) (hgc : HasCompactSupport (g : E → ℝ))
    (hgΩ : tsupport (g : E → ℝ) ⊆ Ω) :
    ∃ u : Lp ℂ 2 (volume : Measure E), u =ᵐ[volume] (fun x => g x • f x) ∧
      _root_.TemperedDistribution.MemSobolev 1 2 (u : 𝓢'(E,ℂ)) := by
  have hgf := hf.memLp_schwartz_smul_of_hasCompactSupport g hgc hgΩ
  let u : Lp ℂ 2 (volume : Measure E) := hgf.toLp (fun x => g x • f x)
  have hueq : u =ᵐ[volume] (fun x => g x • f x) := hgf.coeFn_toLp
  refine ⟨u,hueq,?_⟩
  apply (ProjectKoios.TemperedDistribution.memSobolev_one_iff (stdOrthonormalBasis ℝ E)).mpr
  refine ⟨_root_.TemperedDistribution.memSobolev_zero_iff.mpr ⟨u,rfl⟩, ?_⟩
  intro i
  let m := (stdOrthonormalBasis ℝ E) i
  obtain ⟨v,hv,hveq⟩ := hdf m
  have hgv := hv.memLp_schwartz_smul_of_hasCompactSupport g hgc hgΩ
  have hds := SchwartzMap.tsupport_lineDerivOp_subset m g
  have hdc : HasCompactSupport (∂_{m} g : 𝓢(E,ℝ)) :=
    hgc.of_isClosed_subset (isClosed_tsupport (∂_{m} g : 𝓢(E,ℝ))) hds
  have hdfg := hf.memLp_schwartz_smul_of_hasCompactSupport (∂_{m} g) hdc (hds.trans hgΩ)
  have hw : MemLp (fun x => g x • v x + (∂_{m} g : 𝓢(E,ℝ)) x • f x) 2 volume := hgv.add hdfg
  let w : Lp ℂ 2 (volume : Measure E) := hw.toLp _
  have hweq : w =ᵐ[volume] (fun x => g x • v x + (∂_{m} g : 𝓢(E,ℝ)) x • f x) := hw.coeFn_toLp
  have hordinary : ∂_{m} (_root_.Distribution.ofFun (⊤ : Opens E) u volume ⊤) =
      _root_.Distribution.ofFun (⊤ : Opens E) w volume ⊤ := by
    rw [_root_.Distribution.ofFun_congr_ae (ae_restrict_of_ae hueq),
      _root_.Distribution.ofFun_congr_ae (ae_restrict_of_ae hweq)]
    exact localized_lineDerivOp_ofFun_top Ω hf hv m g hgc hgΩ hveq.symm
  exact _root_.TemperedDistribution.memSobolev_zero_iff.mpr
    ⟨w, lineDerivOp_tempered_eq_of_ofFun_eq u w m hordinary⟩

/-!
## G. Actual cutoff H¹ function and derivative realizations

The basis-only first-derivative construction below records the actual H¹ carrier and its a.e.
function/derivative identities, rather than only a Sobolev membership predicate on an L² class.
It is the local input to the source admissible-test proof; `AUD-SRC-045` and its full companion
under `GARRIGUE2018-UCP-LEM-011`. The intended Mathlib subject/namespace is unchanged.
-/

open scoped _root_.BesselPotentialSpace
variable {ι : Type*} [Fintype ι]

/--
Local L² first weak basis derivatives yield an actual cutoff H¹ element with exact a.e. product realizations.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-024`.

The original function and derivative witnesses need only be locally L² on the supplied open set.
An actual finite orthonormal basis suffices; no all-direction witness package, global L²/H¹,
H² or classical differentiability is required. Compact support inside the open set globalizes
the products. Guarded ordinary-to-tempered reflection and the first-order characterization give
H¹, and L² distribution injectivity identifies the function and every first basis derivative.
The formulas are a.e., not representative-wise. Zero dimension is included.
-/
lemma exists_bessel_one_cutoff_of_locallyL2_basis_weak_derivatives
    (Ω : Opens E) (b : OrthonormalBasis ι ℝ E) {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ Ω volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) Ω volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun Ω ψ volume ⊤) =
      _root_.Distribution.ofFun Ω (G i) volume ⊤)
    (η : 𝓢(E,ℝ)) (hηc : HasCompactSupport (η : E → ℝ)) (hηΩ : tsupport (η : E → ℝ) ⊆ Ω) :
    ∃ u : H^{1}(E,ℂ),
      ProjectKoios.BesselPotentialSpace.toL2CLM u =ᵐ[volume] (fun x => η x • ψ x) ∧
      ∀ i, ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM (b i) u =ᵐ[volume]
        (fun x => η x • G i x + (∂_{b i} η : 𝓢(E,ℝ)) x • ψ x) := by
  have hηψ := hψ.memLp_schwartz_smul_of_hasCompactSupport η hηc hηΩ
  let u0 : Lp ℂ 2 (volume : Measure E) := hηψ.toLp _
  have hu0 : u0 =ᵐ[volume] (fun x => η x • ψ x) := hηψ.coeFn_toLp
  have hw i : MemLp (fun x => η x • G i x + (∂_{b i} η : 𝓢(E,ℝ)) x • ψ x) 2 volume := by
    have hs := SchwartzMap.tsupport_lineDerivOp_subset (b i) η
    exact ((hG i).memLp_schwartz_smul_of_hasCompactSupport η hηc hηΩ).add
      (hψ.memLp_schwartz_smul_of_hasCompactSupport (∂_{b i} η)
        (hηc.of_isClosed_subset (isClosed_tsupport (∂_{b i} η : 𝓢(E,ℝ))) hs) (hs.trans hηΩ))
  let W (i : ι) : Lp ℂ 2 (volume : Measure E) := (hw i).toLp _
  have hW i : W i =ᵐ[volume] (fun x => η x • G i x + (∂_{b i} η : 𝓢(E,ℝ)) x • ψ x) :=
    (hw i).coeFn_toLp
  have htemp i : ∂_{b i} (u0 : 𝓢'(E,ℂ)) = (W i : 𝓢'(E,ℂ)) := by
    apply lineDerivOp_tempered_eq_of_ofFun_eq
    rw [_root_.Distribution.ofFun_congr_ae (ae_restrict_of_ae hu0),
      _root_.Distribution.ofFun_congr_ae (ae_restrict_of_ae (hW i))]
    exact localized_lineDerivOp_ofFun_top Ω hψ (hG i) (b i) η hηc hηΩ (hder i)
  have hsob : TemperedDistribution.MemSobolev 1 2 (u0 : 𝓢'(E,ℂ)) := by
    apply (ProjectKoios.TemperedDistribution.memSobolev_one_iff b).mpr
    exact ⟨TemperedDistribution.memSobolev_zero_iff.mpr ⟨u0,rfl⟩,
      fun i => TemperedDistribution.memSobolev_zero_iff.mpr ⟨W i,htemp i⟩⟩
  let u : H^{1}(E,ℂ) := hsob.toBesselPotentialSpace
  have huDistr : (u : 𝓢'(E,ℂ)) = (u0 : 𝓢'(E,ℂ)) :=
    TemperedDistribution.MemSobolev.toBesselPotentialSpace_toDistr _
  have hP : ProjectKoios.BesselPotentialSpace.toL2CLM u = u0 := by
    apply (LinearMap.ker_eq_bot.mp Lp.ker_toTemperedDistributionCLM_eq_bot :
      Function.Injective (Lp.toTemperedDistributionCLM ℂ (volume : Measure E) 2))
    change (ProjectKoios.BesselPotentialSpace.toL2CLM u : 𝓢'(E,ℂ)) = (u0 : 𝓢'(E,ℂ))
    rw [ProjectKoios.BesselPotentialSpace.toL2CLM_toDistr]
    exact huDistr
  refine ⟨u,by simpa only [hP] using hu0,?_⟩
  intro i
  have hD : ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM (b i) u = W i := by
    apply (LinearMap.ker_eq_bot.mp Lp.ker_toTemperedDistributionCLM_eq_bot :
      Function.Injective (Lp.toTemperedDistributionCLM ℂ (volume : Measure E) 2))
    change (ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM (b i) u : 𝓢'(E,ℂ)) = (W i : 𝓢'(E,ℂ))
    rw [ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM_toDistr, huDistr]
    exact htemp i
  simpa only [hD] using hW i

/-!
## H. Weak-local cutoff Green identities

Both ηψ and (Dᵢη)ψ are actual global H¹ elements by the existing local realization. Applying the
proved native-density Green identity to those two elements justifies the source's weak cross-term
integration by parts, without classically differentiating ψ. Every energy, cross and second-cutoff
term is genuinely integrable. The real outside consumer is Garrigue's Lemma 2.2(i) energy step;
full proof in its `GARRIGUE2018-UCP-LEM-012` companion and API record `AUD-SRC-048`.
-/

open Filter
open scoped _root_.BesselPotentialSpace Topology
local notation "P" => ProjectKoios.BesselPotentialSpace.toL2CLM
local notation "D" => ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM

private lemma inner_integral {f g : E → ℂ} {u v : Lp ℂ 2 (volume : Measure E)}
    (hu : u =ᵐ[volume] f) (hv : v =ᵐ[volume] g) :
    RCLike.re (inner ℂ u v) = ∫ x, RCLike.re (inner ℂ (f x) (g x)) := by
  rw [L2.inner_def]
  change RCLike.re (∫ x, inner ℂ (u x) (v x)) = _
  rw [← integral_re (L2.integrable_inner (𝕜 := ℂ) u v)]
  apply integral_congr_ae
  filter_upwards [hu,hv] with x hx hy
  rw [hx,hy]

private lemma re_inner_integrable {f g : E → ℂ}
    (hf : MemLp f 2 volume) (hg : MemLp g 2 volume) :
    Integrable (fun x => RCLike.re (inner ℂ (f x) (g x))) volume := by
  have h := (L2.integrable_inner (𝕜 := ℂ) (hf.toLp f) (hg.toLp g)).re
  apply h.congr
  filter_upwards [hf.coeFn_toLp,hg.coeFn_toLp] with x hx hy
  rw [hx,hy]

private lemma normSq_ae {f : E → ℂ} {u : Lp ℂ 2 (volume : Measure E)}
    (hu : u =ᵐ[volume] f) : ‖u‖ ^ 2 = ∫ x, ‖f x‖ ^ 2 := by
  rw [norm_sq_eq_re_inner (𝕜 := ℂ) u,inner_integral hu hu]
  exact integral_congr_ae (Eventually.of_forall fun x => (norm_sq_eq_re_inner (𝕜 := ℂ) (f x)).symm)

/--
A weak-local H¹ function has an actual cutoff realization with integrable energies and the exact weak Green correction.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-025`.

Local L² function and first weak basis representatives suffice. Applying first-order Green to
ηψ and (Dᵢη)ψ proves 2Cᵢ + Jᵢ + Lᵢ = 0, where Cᵢ is the real cross pairing,
Jᵢ = ∫‖(Dᵢη)ψ‖² and Lᵢ = ∫ηDᵢ²η‖ψ‖². The constructed cutoff H¹ derivative also has the exact
squared-norm expansion. Every individual term is integrable, not merely assigned a totalized
integral. No potential, weak Schrödinger equation, global L²/H¹/H² of the original function,
classical derivative of ψ, or Caccioppoli bound is assumed. The supporting source-neutral result
realizes the Green step used in corrected Garrigue2018 Lemma 2.2(i), p. 6.
-/
lemma exists_bessel_one_cutoff_with_green_identity
    (Ω : Opens E) (b : OrthonormalBasis ι ℝ E) {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ Ω volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) Ω volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun Ω ψ volume ⊤) =
      _root_.Distribution.ofFun Ω (G i) volume ⊤)
    (η : 𝓢(E,ℝ)) (hηc : HasCompactSupport (η : E → ℝ)) (hηΩ : tsupport (η : E → ℝ) ⊆ Ω) :
    ∃ v : H^{1}(E,ℂ),
      P v =ᵐ[volume] (fun x => η x • ψ x) ∧
      (∀ i, D (b i) v =ᵐ[volume] (fun x => η x • G i x + (∂_{b i} η : 𝓢(E,ℝ)) x • ψ x)) ∧
      ∀ i,
        Integrable (fun x => ‖η x • G i x‖ ^ 2) volume ∧
        Integrable (fun x => ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) volume ∧
        Integrable (fun x => η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2) volume ∧
        Integrable (fun x => RCLike.re (inner ℂ (η x • G i x) ((∂_{b i} η : 𝓢(E,ℝ)) x • ψ x))) volume ∧
        2 * (∫ x, RCLike.re (inner ℂ (η x • G i x) ((∂_{b i} η : 𝓢(E,ℝ)) x • ψ x))) +
          (∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) +
          (∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2) = 0 ∧
        ‖D (b i) v‖ ^ 2 = (∫ x, ‖η x • G i x‖ ^ 2) +
          2 * (∫ x, RCLike.re (inner ℂ (η x • G i x) ((∂_{b i} η : 𝓢(E,ℝ)) x • ψ x))) +
          (∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) := by
  obtain ⟨v,hv,hDv⟩ := exists_bessel_one_cutoff_of_locallyL2_basis_weak_derivatives Ω b hψ hG hder η hηc hηΩ
  refine ⟨v,hv,hDv,?_⟩
  intro i
  let dη : 𝓢(E,ℝ) := ∂_{b i} η
  let ddη : 𝓢(E,ℝ) := ∂_{b i} dη
  have hdc : HasCompactSupport (dη : E → ℝ) := hηc.of_isClosed_subset
    (isClosed_tsupport (dη : E → ℝ)) (SchwartzMap.tsupport_lineDerivOp_subset (b i) η)
  have hds : tsupport (dη : E → ℝ) ⊆ Ω := (SchwartzMap.tsupport_lineDerivOp_subset (b i) η).trans hηΩ
  obtain ⟨w,hw,hDw⟩ := exists_bessel_one_cutoff_of_locallyL2_basis_weak_derivatives Ω b hψ hG hder dη hdc hds
  have hq := (hG i).memLp_schwartz_smul_of_hasCompactSupport (Ω := Ω) η hηc hηΩ
  have hp := hψ.memLp_schwartz_smul_of_hasCompactSupport (Ω := Ω) η hηc hηΩ
  have hr := hψ.memLp_schwartz_smul_of_hasCompactSupport (Ω := Ω) dη hdc hds
  have hl := hψ.memLp_schwartz_smul_of_hasCompactSupport (Ω := Ω) ddη
    (hdc.of_isClosed_subset (isClosed_tsupport (ddη : E → ℝ))
      (SchwartzMap.tsupport_lineDerivOp_subset (b i) dη))
    ((SchwartzMap.tsupport_lineDerivOp_subset (b i) dη).trans hds)
  have hq2 := (memLp_two_iff_integrable_sq_norm hq.aestronglyMeasurable).mp hq
  have hr2 := (memLp_two_iff_integrable_sq_norm hr.aestronglyMeasurable).mp hr
  have hC := re_inner_integrable hq hr
  have hL := re_inner_integrable hp hl
  have hLeq (x : E) : RCLike.re (inner ℂ (η x • ψ x) (ddη x • ψ x)) = η x * ddη x * ‖ψ x‖ ^ 2 := by
    simp only [RCLike.inner_apply,Complex.real_smul,RCLike.re_eq_complex_re,
      Complex.mul_re,Complex.mul_im,Complex.conj_re,Complex.conj_im,Complex.ofReal_re,
      Complex.ofReal_im,← Complex.normSq_eq_norm_sq,Complex.normSq_apply]
    ring
  have hLp : Integrable (fun x => η x * ddη x * ‖ψ x‖ ^ 2) volume := hL.congr (Eventually.of_forall hLeq)
  refine ⟨hq2,hr2,hLp,hC,?_,?_⟩
  · have hg := ProjectKoios.BesselPotentialSpace.re_inner_lineDerivToL2CLM_add_eq_zero (b i) v w
    change RCLike.re (inner ℂ (P v) (D (b i) w)) +
      RCLike.re (inner ℂ (D (b i) v) (P w)) = 0 at hg
    rw [inner_integral hv (hDw i),inner_integral (hDv i) hw] at hg
    change (∫ x, RCLike.re (inner ℂ (η x • ψ x) (dη x • G i x + ddη x • ψ x))) +
      (∫ x, RCLike.re (inner ℂ (η x • G i x + dη x • ψ x) (dη x • ψ x))) = 0 at hg
    have heq1 (x : E) : RCLike.re (inner ℂ (η x • ψ x) (dη x • G i x + ddη x • ψ x)) =
        RCLike.re (inner ℂ (η x • G i x) (dη x • ψ x)) + η x * ddη x * ‖ψ x‖ ^ 2 := by
      rw [inner_add_right,map_add,hLeq]
      congr 1
      simp only [RCLike.inner_apply,Complex.real_smul,RCLike.re_eq_complex_re,
        Complex.mul_re,Complex.mul_im,Complex.conj_re,Complex.conj_im,Complex.ofReal_re,
        Complex.ofReal_im]
      ring
    have heq2 (x : E) : RCLike.re (inner ℂ (η x • G i x + dη x • ψ x) (dη x • ψ x)) =
        RCLike.re (inner ℂ (η x • G i x) (dη x • ψ x)) + ‖dη x • ψ x‖ ^ 2 := by
      rw [inner_add_left,map_add]
      congr 1
      exact (norm_sq_eq_re_inner (𝕜 := ℂ) _).symm
    simp_rw [heq1,heq2] at hg
    rw [integral_add hC hLp,integral_add hC hr2] at hg
    linear_combination hg
  · have heq : D (b i) v = hq.toLp _ + hr.toLp _ := by
      apply Lp.ext
      filter_upwards [hDv i,hq.coeFn_toLp,hr.coeFn_toLp,Lp.coeFn_add (hq.toLp _) (hr.toLp _)] with x hx hy hz ha
      rw [ha,Pi.add_apply,hy,hz]
      exact hx
    rw [heq,norm_add_sq (𝕜 := ℂ),normSq_ae hq.coeFn_toLp,normSq_ae hr.coeFn_toLp,
      inner_integral hq.coeFn_toLp hr.coeFn_toLp]

/-!
## I. Guarded first weak derivative restriction
-/

/--
An actual whole-domain first weak derivative restricts to every open domain through native test inclusion.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-026`.

Both functions are genuinely locally integrable before Distribution.ofFun is used, so no
nonintegrable totalized distribution is identified with a function. Real compact tests include
into the native whole-domain test space with identical functions and first derivatives. The
complete real Banach codomain may be a native complex spin Hilbert space; no scalar PDE or
coupled-system estimate is assumed or concluded. Coordinates and the original functions do not move.
-/
lemma lineDerivOp_ofFun_eq_on_open_of_eq_on_top
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    (Ω : Opens E) {f g : E → F} (hf : LocallyIntegrableOn f (⊤ : Opens E) volume)
    (hg : LocallyIntegrableOn g (⊤ : Opens E) volume) (m : E)
    (hd : ∂_{m} (_root_.Distribution.ofFun (⊤ : Opens E) f volume ⊤) =
      _root_.Distribution.ofFun (⊤ : Opens E) g volume ⊤) :
    ∂_{m} (_root_.Distribution.ofFun Ω f volume ⊤) = _root_.Distribution.ofFun Ω g volume ⊤ := by
  have hfΩ : LocallyIntegrableOn f Ω volume := hf.mono_set (subset_univ _)
  have hgΩ : LocallyIntegrableOn g Ω volume := hg.mono_set (subset_univ _)
  ext φ
  let φtop : 𝓓(⊤,ℝ) := TestFunction.monoCLM ℝ φ
  have hφ : (φtop : E → ℝ) = φ := by simp [φtop,TestFunction.monoCLM_apply]
  have hdφ : ((∂_{m} φtop : 𝓓(⊤,ℝ)) : E → ℝ) = (∂_{m} φ : 𝓓(Ω,ℝ)) := by
    ext x
    simp only [TestFunction.lineDerivOp_eq_lineDerivCLM (𝕜 := ℝ),TestFunction.lineDerivCLM_apply,
      le_top,ite_true]
    rw [hφ]
  have hnφ : ((-∂_{m} φtop : 𝓓(⊤,ℝ)) : E → ℝ) = (-∂_{m} φ : 𝓓(Ω,ℝ)) := by
    ext x
    change -((∂_{m} φtop : 𝓓(⊤,ℝ)) x) = -((∂_{m} φ : 𝓓(Ω,ℝ)) x)
    rw [congrFun hdφ x]
  have hh := congrArg (fun T : 𝓓'(⊤,F) => T φtop) hd
  rw [_root_.Distribution.lineDerivOp_apply_apply,_root_.Distribution.ofFun_apply hf,
    _root_.Distribution.ofFun_apply hg] at hh
  rw [_root_.Distribution.lineDerivOp_apply_apply,_root_.Distribution.ofFun_apply hfΩ,
    _root_.Distribution.ofFun_apply hgΩ]
  simpa only [hφ,hnφ] using hh

/-!
## J. Proof schematic

```mermaid
flowchart TD
    localL2["ANALYSIS-LOCAL-DEF-001<br/>actual compact-subset L2"]
    guard["ANALYSIS-LOCAL-LEM-002/003<br/>local integrability and rough product guard"]
    tests["Native test transposition<br/>ordinary weak product rules"]
    localH2["ANALYSIS-LOCAL-DEF-002/003<br/>local representatives and mixed weak derivatives"]
    stability["ANALYSIS-LOCAL-LEM-014<br/>weak local H2 cutoff stability"]
    pde["Supplied weak equation<br/>and guarded injectivity"]
    consequence["ANALYSIS-LOCAL-LEM-016/017<br/>local L2 potential product<br/>and exact cutoff identity"]
    globalH2["Pinned global H2 and L2 derivative witnesses"]
    bridge["ANALYSIS-LOCAL-LEM-018/019<br/>compact-test derivative transport<br/>global to weak local H2"]
    localL2 --> guard
    localL2 -->|predicate ingredient for every derivative| localH2
    tests --> stability
    localH2 --> stability
    tests --> consequence
    guard --> consequence
    localH2 --> consequence
    pde --> consequence
    globalH2 --> bridge
    bridge --> localH2
    localFirst["Actual local L2 function<br/>and first ordinary weak derivative witnesses"]
    cutoffSupport["Real smooth cutoff<br/>compact topological support inside open set"]
    firstCharacterization["ANALYSIS-SOBOLEV-LEM-007<br/>global H1 from actual first L2 derivatives"]
    compactProduct["ANALYSIS-LOCAL-LEM-020<br/>compact cutoff products are global L2"]
    localTests["ANALYSIS-LOCAL-LEM-022<br/>multiply global tests by cutoff<br/>guarded local-to-global derivative identity"]
    reflection["ANALYSIS-LOCAL-LEM-021<br/>real and imaginary compact tests<br/>native Schwartz density"]
    cutoffH1["ANALYSIS-LOCAL-LEM-023<br/>actual cutoff L2 class lies in Bessel H1"]
    localFirst --> compactProduct
    cutoffSupport --> compactProduct
    cutoffSupport --> localTests
    compactProduct --> localTests
    localTests --> reflection
    reflection --> cutoffH1
    firstCharacterization --> cutoffH1
    basisWitnesses["Actual first weak representatives<br/>along a finite orthonormal basis"]
    realizedCutoff["ANALYSIS-LOCAL-LEM-024<br/>actual cutoff H1 carrier<br/>a.e. function and derivative product identities"]
    basisWitnesses --> realizedCutoff
    localTests --> realizedCutoff
    reflection --> realizedCutoff
    firstCharacterization --> realizedCutoff
    green["ANALYSIS-DENSITY-LEM-015<br/>actual H1 first-order Green identity"]
    localGreen["ANALYSIS-LOCAL-LEM-025<br/>integrable local cutoff terms<br/>exact weak Green and squared-norm identities"]
    realizedCutoff --> localGreen
    green --> localGreen
    actualWhole["Actually locally integrable functions<br/>whole-domain first weak derivative equality"]
    inclusion["Native real compact-test inclusion<br/>identical function and first derivative<br/>no moved coordinates"]
    restricted["ANALYSIS-LOCAL-LEM-026<br/>same guarded ordinary weak derivative on every open set<br/>real Banach codomain, including spin Hilbert spaces"]
    actualWhole --> inclusion
    inclusion --> restricted
```
-/

end ProjectKoios.Distribution

/-!
## K. Actual weak-local H² cutoff and trace prerequisites

The supporting results below keep ordinary functions and derivative coordinates unchanged.
A compact closed-ball guard first supplies honest whole-open-ball mass. A supplied actual H¹
cutoff derivative interface then upgrades that same state to native H² and proves its a.e.
Laplacian product, including both first-derivative product terms. Native local-H² predicates
also supply basis representatives and a genuine finite trace in any complete real Banach
codomain. No original global L²/H¹/H² or classical derivative is introduced.
Complete four-proof companion: `ANALYSIS-LOCAL-LEM-027-weak-local-h2-cutoff.tex`;
`AUD-SRC-054`.
-/

open MeasureTheory Metric Set Filter TopologicalSpace
open scoped _root_.BesselPotentialSpace Topology Laplacian

namespace ProjectKoios.MeasureTheory.LocallyMemL2On
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] [NormedAddCommGroup F]

/--
Compact-local L² supplies actual open-ball square integrability under compact closed-ball containment.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-029`.

The radius is any real and the codomain need not be complete. Local regularity on an open ball
alone is not asserted to give finite whole-ball mass. The displayed closed-ball containment is
used before restricting the genuine compact mass. Complete proof:
`ANALYSIS-LOCAL-LEM-027-weak-local-h2-cutoff.tex`; `AUD-SRC-054`.
-/
lemma integrableOn_sq_norm_ball_of_closedBall_subset (Ω : Opens E) {ψ : E → F}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ Ω volume)
    (a : E) (R : ℝ) (hroom : closedBall a R ⊆ Ω) :
    IntegrableOn (fun x => ‖ψ x‖^2) (ball a R) volume := by
  have hm := hψ (closedBall a R) hroom (isCompact_closedBall a R)
  have hmc : IntegrableOn (fun x => ‖ψ x‖^2) (closedBall a R) volume :=
    (memLp_two_iff_integrable_sq_norm hm.aestronglyMeasurable).mp hm
  exact hmc.mono_set ball_subset_closedBall

end ProjectKoios.MeasureTheory.LocallyMemL2On

namespace ProjectKoios.Distribution
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
local notation "P₁" => ProjectKoios.BesselPotentialSpace.toL2CLM
local notation "D" => ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM

/--
The same actual H¹ cutoff derivative state upgrades to H² with its a.e. Laplacian product formula.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-027`.

All first and mixed second representatives have actual compact-local L² guards and ordinary
weak identities. Apply the existing H¹ cutoff construction to ηGᵢ and (Dᵢη)ψ; their sum realizes
Dᵢv, not a new independently chosen cutoff state. The finite derivative sum is a genuine L²
Laplacian representative, so the proved native H² characterization upgrades v. The formula
contains η times the weak Hessian trace, twice the first product term, and (Δη)ψ. No homogeneous
cutoff PDE, classical derivative of ψ or original global regularity is asserted.
Complete proof: `ANALYSIS-LOCAL-LEM-027-weak-local-h2-cutoff.tex`; `AUD-SRC-054`.
-/
lemma exists_laplacian_L2_of_weak_hessian_cutoff {ι : Type*} [Fintype ι]
    (Ω : Opens E) (b : OrthonormalBasis ι ℝ E)
    {ψ : E → ℂ} {G : ι → E → ℂ} {H : ι → ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ Ω volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) Ω volume)
    (hH : ∀ i j, ProjectKoios.MeasureTheory.LocallyMemL2On (H i j) Ω volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun Ω ψ volume ⊤) =
      _root_.Distribution.ofFun Ω (G i) volume ⊤)
    (hderG : ∀ i j, ∂_{b j} (_root_.Distribution.ofFun Ω (G i) volume ⊤) =
      _root_.Distribution.ofFun Ω (H i j) volume ⊤)
    (η : 𝓢(E,ℝ)) (hηc : HasCompactSupport (η : E → ℝ)) (hηΩ : tsupport (η : E → ℝ) ⊆ Ω)
    (v : H^{1}(E,ℂ))
    (hDv : ∀ i, D (b i) v =ᵐ[volume]
      (fun x => η x • G i x+(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x)) :
    ∃ L : Lp ℂ 2 (volume : Measure E),
      L =ᵐ[volume] (fun x => η x • ∑ i, H i i x +
        (2:ℝ) • ∑ i, (∂_{b i} η : 𝓢(E,ℝ)) x • G i x + (Δ η : 𝓢(E,ℝ)) x • ψ x) ∧
      (L : 𝓢'(E,ℂ)) = Δ (v : 𝓢'(E,ℂ)) ∧
      _root_.TemperedDistribution.MemSobolev 2 2 (v : 𝓢'(E,ℂ)) := by
  classical
  have hwi (i : ι) := exists_bessel_one_cutoff_of_locallyL2_basis_weak_derivatives
    Ω b (hG i) (hH i) (hderG i) η hηc hηΩ
  choose w hw hDw using hwi
  have hri (i : ι) : ∃ r : H^{1}(E,ℂ),
      P₁ r =ᵐ[volume] (fun x => (∂_{b i} η : 𝓢(E,ℝ)) x • ψ x) ∧
      ∀ j, D (b j) r =ᵐ[volume] (fun x => (∂_{b i} η : 𝓢(E,ℝ)) x • G j x +
        (∂_{b j} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x • ψ x) := by
    have hds := SchwartzMap.tsupport_lineDerivOp_subset (b i) η
    have hdc : HasCompactSupport (∂_{b i} η : 𝓢(E,ℝ)) :=
      hηc.of_isClosed_subset (isClosed_tsupport (∂_{b i} η : 𝓢(E,ℝ))) hds
    exact exists_bessel_one_cutoff_of_locallyL2_basis_weak_derivatives
      Ω b hψ hG hder (∂_{b i} η) hdc (hds.trans hηΩ)
  choose r hr hDr using hri
  have hEqD i : D (b i) v = P₁ (w i+r i) := by
    apply Lp.ext
    rw [map_add]
    filter_upwards [hDv i,hw i,hr i,Lp.coeFn_add (P₁ (w i)) (P₁ (r i))] with x hx hy hz ha
    rw [ha,Pi.add_apply,hy,hz,hx]
  have hDi i : ∂_{b i} (v : 𝓢'(E,ℂ)) = (w i+r i : H^{1}(E,ℂ)) := by
    rw [← ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM_toDistr,hEqD,
      ProjectKoios.BesselPotentialSpace.toL2CLM_toDistr]
  let L : Lp ℂ 2 (volume : Measure E) := ∑ i, D (b i) (w i+r i)
  have hL : (L : 𝓢'(E,ℂ)) = Δ (v : 𝓢'(E,ℂ)) := by
    change Lp.toTemperedDistributionCLM ℂ volume 2 (∑ i, _) = _
    rw [map_sum,_root_.TemperedDistribution.laplacian_eq_sum b]
    apply Finset.sum_congr rfl
    intro i _
    rw [Lp.toTemperedDistributionCLM_apply,
      ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM_toDistr,hDi]
  have hLae i : D (b i) (w i+r i) =ᵐ[volume]
      (fun x => (η x • H i i x+(∂_{b i} η : 𝓢(E,ℝ)) x • G i x) +
        ((∂_{b i} η : 𝓢(E,ℝ)) x • G i x+
          (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x • ψ x)) := by
    rw [map_add]
    filter_upwards [hDw i i,hDr i i,Lp.coeFn_add (D (b i) (w i)) (D (b i) (r i))] with x hx hy ha
    rw [ha,Pi.add_apply,hx,hy]
  refine ⟨L,?_,hL,?_⟩
  · filter_upwards [Lp.coeFn_fun_finsetSum Finset.univ (fun i => D (b i) (w i+r i)),
      ae_all_iff.mpr hLae] with x hx ha
    rw [hx]
    simp_rw [ha]
    rw [SchwartzMap.laplacian_eq_sum b η]
    simp only [sum_apply,Finset.sum_add_distrib,Finset.smul_sum,Finset.sum_smul,two_smul]
    abel
  · apply ProjectKoios.TemperedDistribution.memSobolev_two_of_laplacian
    · exact v.memSobolev_toDistr.mono (by norm_num : (0:ℝ) ≤ 1)
    · exact _root_.TemperedDistribution.memSobolev_zero_iff.mpr ⟨L,hL.symm⟩

/--
A native local-H² distribution predicate has actual basis weak representatives in a real Banach codomain.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-028`.

The complete real Banach codomain may be norm-valued, including a spin Hilbert space. This
extracts representatives of the supplied distribution predicate. A consumer interpreting the
original function must still supply its genuine local integrability; totalized `ofFun` alone
does not establish regularity of a nonintegrable original function. Complete proof:
`ANALYSIS-LOCAL-LEM-027-weak-local-h2-cutoff.tex`; `AUD-SRC-054`.
-/
lemma exists_basis_weak_hessian_representatives {Y : Type*} [NormedAddCommGroup Y]
    [NormedSpace ℝ Y] [CompleteSpace Y] {ι : Type*} [Fintype ι]
    (Ω : Opens E) (b : OrthonormalBasis ι ℝ E) {ψ : E → Y}
    (hH2 : MemLocalSobolevTwo (_root_.Distribution.ofFun Ω ψ volume ⊤)) :
    ∃ G : ι → E → Y, ∃ H : ι → ι → E → Y,
      (∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) Ω volume) ∧
      (∀ i j, ProjectKoios.MeasureTheory.LocallyMemL2On (H i j) Ω volume) ∧
      (∀ i, ∂_{b i} (_root_.Distribution.ofFun Ω ψ volume ⊤) =
        _root_.Distribution.ofFun Ω (G i) volume ⊤) ∧
      (∀ i j, ∂_{b j} (_root_.Distribution.ofFun Ω (G i) volume ⊤) =
        _root_.Distribution.ofFun Ω (H i j) volume ⊤) := by
  have hfirst i := hH2.2.1 (b i)
  have hsecond i j := hH2.2.2 (b i) (b j)
  choose G hG hGE using hfirst
  choose H hH hHE using hsecond
  refine ⟨G,H,hG,hH,fun i => (hGE i).symm,?_⟩
  intro i j
  rw [hGE i]
  exact (hHE i j).symm

/--
Actual local weak Hessian representatives have a genuine local-L² finite trace and ordinary distribution identity.

Project Koios declaration ID: `ANALYSIS-LOCAL-LEM-030`.

The codomain is any complete real Banach space. Actual local-L² guards justify finite
additivity of `ofFun`; ordinary weak identities identify the trace without totalized classical
derivative operators or pointwise claims. Complete proof:
`ANALYSIS-LOCAL-LEM-027-weak-local-h2-cutoff.tex`; `AUD-SRC-054`.
-/
lemma trace_of_basis_weak_hessian_representatives {Y : Type*} [NormedAddCommGroup Y]
    [NormedSpace ℝ Y] [CompleteSpace Y] {ι : Type*} [Fintype ι] (Ω : Opens E)
    (b : OrthonormalBasis ι ℝ E) {ψ : E → Y} {G : ι → E → Y} {H : ι → ι → E → Y}
    (hH : ∀ i j, ProjectKoios.MeasureTheory.LocallyMemL2On (H i j) Ω volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun Ω ψ volume ⊤) =
      _root_.Distribution.ofFun Ω (G i) volume ⊤)
    (hderG : ∀ i j, ∂_{b j} (_root_.Distribution.ofFun Ω (G i) volume ⊤) =
      _root_.Distribution.ofFun Ω (H i j) volume ⊤) :
    ProjectKoios.MeasureTheory.LocallyMemL2On (fun x => ∑ i, H i i x) Ω volume ∧
    _root_.Distribution.ofFun Ω (fun x => ∑ i, H i i x) volume ⊤ =
      ∑ i, ∂_{b i} (∂_{b i} (_root_.Distribution.ofFun Ω ψ volume ⊤)) := by
  classical
  have hl (s : Finset ι) :
      ProjectKoios.MeasureTheory.LocallyMemL2On (fun x => ∑ i ∈ s, H i i x) Ω volume := by
    intro K hK hKc
    exact memLp_finsetSum s (fun i _ => hH i i K hK hKc)
  have he (s : Finset ι) : _root_.Distribution.ofFun Ω (fun x => ∑ i ∈ s, H i i x) volume ⊤ =
      ∑ i ∈ s, _root_.Distribution.ofFun Ω (H i i) volume ⊤ := by
    induction s using Finset.induction_on with
    | empty =>
      simp only [Finset.sum_empty]
      change _root_.Distribution.ofFun Ω (0 : E → Y) volume ⊤ = 0
      exact _root_.Distribution.ofFun_zero
    | @insert i s hi ih =>
      have hf : (fun x => ∑ j ∈ insert i s, H j j x) = H i i+(fun x => ∑ j ∈ s, H j j x) := by
        funext x
        simp only [Finset.sum_insert hi,Pi.add_apply]
      rw [hf,_root_.Distribution.ofFun_add (hH i i).locallyIntegrableOn (hl s).locallyIntegrableOn,
        ih,Finset.sum_insert hi]
  refine ⟨hl Finset.univ,?_⟩
  rw [he Finset.univ]
  apply Finset.sum_congr rfl
  intro i _
  rw [← hderG i i,← hder i]

end ProjectKoios.Distribution

/-!
## L. Second-order local proof schematic

```mermaid
flowchart TD
    guard["LOCAL029: compact closed-ball containment gives actual whole-ball mass"]
    local["Actual first and mixed second weak representatives on the same open window"]
    first["Existing actual H1 cutoff derivative state"]
    products["H1 realizations of eta G and derivative eta times psi"]
    upgrade["LOCAL027: native L2 Laplacian product and H2 membership of the same state"]
    extract["LOCAL028: native local-H2 predicate gives real-Banach basis representatives"]
    trace["LOCAL030: actual finite weak-Hessian trace"]
    local --> products --> upgrade
    first --> upgrade
    extract --> local --> trace
    consumer["Centered derivative-mass consumers and actual unit endpoint"]
    guard --> consumer
    trace --> consumer
    upgrade --> consumer
```
-/
