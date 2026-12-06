/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Mathematics.ForMathlib.Analysis.FunctionalSpaces.BesselPotentialSpace
public import ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Integral.WeightedPairing
import Mathlib.MeasureTheory.Function.ConvergenceInMeasure
import Mathlib.MeasureTheory.Integral.Lebesgue.DominatedConvergence

/-!
# Sobolev form closure and admissible cutoff tests

Actual form closure and weak-form continuity extend compact smooth equations to fixed-cutoff H¹ tests.

## i. Overview

The function spaces are the adopted Bessel H¹ and L² carriers on a finite-dimensional real
inner-product space with Lebesgue volume, with complete complex inner-product codomain. A real
a.e.-nonnegative measurable weight w satisfies an actual integrable quadratic bound on every
compactly supported Schwartz function. The bound uses a finite list of first directional
derivatives and the original-function L² norm, not the stored J¹ representative.

The proved H¹ approximation supplies L² convergence of the function and each listed derivative.
An a.e.-convergent subsequence identifies the weighted pointwise limit; Fatou then gives a finite
nonnegative integral bounded by the limiting real quadratic expression. Only after this finite
bound is established is actual Bochner integrability concluded. Applying the extension to H¹
differences and squeezing the quadratic bound proves weighted-mass convergence to zero.
The coefficients a and c need no sign assumptions here: the supplied bound itself forces its
quadratic expression nonnegative. Smallness a < 1 belongs to later energy absorption, not this
closure argument. The directions need not form a basis, because this result transports a given
bound and does not assert an H¹ norm equivalence for that list.

Promotion target: Mathlib `Analysis/FunctionalSpaces/SobolevForm.lean` (proposed new file), namespaces
`MeasureTheory` for the guarded Fatou helper and `BesselPotentialSpace` for form closure. Local
imports remain in Mathlib-only staging; the real outside consumer is Garrigue's unit-ball potential
form preparation. Source/proof record: `AUD-SRC-041`; complete proof companion in the matching
`ANALYSIS-FORM-LEM-003-sobolev-form-closure.tex` dossier. Promotion intent is not upstream acceptance.

The complex-pairing lemmas now give actual potential integrability and continuity on H¹.
For a supplied finite family of actual L² first-order coefficients, native L² inner products give
kinetic continuity. Their sum is a continuous complex-valued weak residual, conjugate-linear in
the test argument rather than complex-linear. The previously proved Schwartz density in the native Bessel norm and fixed-cutoff
multiplication extend a supplied compact-smooth weak equation to cutoff H¹ tests. Continuity,
integrability and approximation are proved, not supplied as endpoint assumptions. The source
consumer supplies the local solution and its actual weak derivatives separately. No new form or
Sobolev carrier, classical/H² regularity, energy estimate or UCP package is introduced.
Complete proofs: `GARRIGUE2018-UCP-LEM-011-admissible-cutoff-testing.tex`; `AUD-SRC-045`.

Section E extends an actual compact-smooth squared-Laplacian bound to the actual original
realization of native H². One H² sequence controls function and ordinary Laplacian L² norms;
a.e. subsequence convergence and guarded Fatou prove genuine weighted integrability first.
The coefficients a,c remain signed. This is inequality extension, not unbounded square-root
monotonicity or a new operator-domain theorem. Complete proof:
`ANALYSIS-FORM-LEM-007-squared-laplacian-form-closure.tex`; `AUD-SRC-054`.

## ii. Key results

- `MeasureTheory.integral_bound_of_ae_tendsto_nonneg`: guarded Fatou bound with a real limiting majorant.
- `BesselPotentialSpace.integral_weight_mul_sq_norm_le_of_compactlySupported_bound`: form closure to H¹.
- `BesselPotentialSpace.tendsto_integral_weight_mul_sq_norm_sub_of_compactlySupported_bound`:
  weighted squared differences tend to zero under actual H¹ convergence.
- `potential_pairing_continuous_of_compactlySupported_bound`: integrable continuous potential pairing.
- `weak_form_continuous_of_compactlySupported_bound`: integrable continuous complex weak residual.
- `weak_eq_schwartzMul_of_smooth_tests`: compact-smooth equations extend to fixed-cutoff H¹ tests.

## iii. Table of contents

- A. Guarded Fatou closure
- B. Sobolev form extension and convergence
- C. Complex weak-form continuity and test extension
- D. First-order proof schematic
- E. Actual H² squared-Laplacian form closure
- F. Second-order closure schematic

## iv. References

- Pinned Mathlib `Integral/Lebesgue/Add.lean`, Fatou's lemma; `Function/ConvergenceInMeasure.lean`,
  an a.e.-convergent subsequence of L²-convergent classes; `ofReal_integral_eq_lintegral_ofReal`
  and `hasFiniteIntegral_iff_ofReal`, with actual nonnegativity/integrability guards.
- `ANALYSIS-DENSITY-LEM-009`, one actual H¹ smooth approximation controlling function and derivatives.
- Pinned Mathlib `MeasureTheory/Function/L2Space.lean`, actual inner-product pairings;
  `Topology/Sequences.lean`, sequential continuity on the native metric carrier; native
  `Continuous.ext_on`, equality extended from a dense set. Local `WeightedPairing.lean` supplies
  the proved weighted complex limit; `AUD-SRC-045` records residual continuity and test extension.
- Garrigue, corrected arXiv:1804.07564v7, §2 Step 2, Lemma 2.2(i), pp. 5–6: potential form bound and
  cutoff-solution testing motivate the source-facing application, not an assumed local-energy result.

## A. Guarded Fatou closure
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter
open scoped SchwartzMap BesselPotentialSpace Topology LineDeriv ComplexConjugate
namespace ProjectKoios.MeasureTheory
variable {X : Type*} [MeasurableSpace X] {μ : Measure X}
/--
An a.e. limit of nonnegative integrable functions inherits a convergent real integral bound.

Project Koios declaration ID: `ANALYSIS-FORM-LEM-001`.

Actual measurability and a.e. nonnegativity of the limit are explicit. Fatou first proves finiteness of its nonnegative integral; Bochner integrability is a conclusion, not inferred from a totalized integral.
-/
lemma integral_bound_of_ae_tendsto_nonneg {f : ℕ → X → ℝ} {g : X → ℝ}
    (hf : ∀ n, Integrable (f n) μ) (hf0 : ∀ n, 0 ≤ᵐ[μ] f n)
    (hg : AEStronglyMeasurable g μ) (hg0 : 0 ≤ᵐ[μ] g)
    (hlim : ∀ᵐ x ∂μ, Tendsto (fun n => f n x) atTop (𝓝 (g x)))
    {q : ℕ → ℝ} {Q : ℝ} (hq : Tendsto q atTop (𝓝 Q))
    (hbound : ∀ n, (∫ x, f n x ∂μ) ≤ q n) :
    Integrable g μ ∧ (∫ x, g x ∂μ) ≤ Q := by
  have hmajor n : (∫⁻ x, ENNReal.ofReal (f n x) ∂μ) ≤ ENNReal.ofReal (q n) := by
    rw [← ofReal_integral_eq_lintegral_ofReal (hf n) (hf0 n)]
    exact ENNReal.ofReal_le_ofReal (hbound n)
  have hfatou : (∫⁻ x, ENNReal.ofReal (g x) ∂μ) ≤ ENNReal.ofReal Q := by
    calc
      _ = ∫⁻ x, liminf (fun n => ENNReal.ofReal (f n x)) atTop ∂μ := by
        apply lintegral_congr_ae
        filter_upwards [hlim] with x hx
        exact ((ENNReal.continuous_ofReal.tendsto (g x)).comp hx).liminf_eq.symm
      _ ≤ liminf (fun n => ∫⁻ x, ENNReal.ofReal (f n x) ∂μ) atTop :=
        lintegral_liminf_le' fun n => (hf n).aestronglyMeasurable.aemeasurable.ennreal_ofReal
      _ ≤ liminf (fun n => ENNReal.ofReal (q n)) atTop :=
        liminf_le_liminf (Eventually.of_forall hmajor)
      _ = _ := ((ENNReal.continuous_ofReal.tendsto Q).comp hq).liminf_eq
  have hint : Integrable g μ := ⟨hg, (hasFiniteIntegral_iff_ofReal hg0).mpr
    (hfatou.trans_lt ENNReal.ofReal_lt_top)⟩
  have hQ : 0 ≤ Q := ge_of_tendsto' hq fun n =>
    (integral_nonneg_of_ae (hf0 n)).trans (hbound n)
  refine ⟨hint, ?_⟩
  rw [← ofReal_integral_eq_lintegral_ofReal hint hg0] at hfatou
  exact (ENNReal.ofReal_le_ofReal_iff hQ).mp hfatou
end ProjectKoios.MeasureTheory

/-!
## B. Sobolev form extension and convergence
-/

namespace ProjectKoios.BesselPotentialSpace
variable {E F ι : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [CompleteSpace F] [Fintype ι]

/--
A nonnegative potential-mass bound on compact smooth tests extends to every actual H¹ element.

Project Koios declaration ID: `ANALYSIS-FORM-LEM-002`.

The same constants and finite directions are retained. Function and first-derivative L² convergence, representative transport, an a.e. subsequence and guarded Fatou establish actual weighted integrability. Neither H² regularity nor a pointwise derivative of the H¹ input is used.
-/
lemma integral_weight_mul_sq_norm_le_of_compactlySupported_bound
    (b : ι → E) {w : E → ℝ} (hw : AEStronglyMeasurable w volume)
    (hw0 : ∀ᵐ x ∂volume, 0 ≤ w x) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,F), HasCompactSupport (f : E → F) →
      Integrable (fun x => w x * ‖f x‖ ^ 2) volume ∧
      (∫ x, w x * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,F)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (u : H^{1}(E,F)) :
    Integrable (fun x => w x * ‖toL2CLM u x‖ ^ 2) volume ∧
      (∫ x, w x * ‖toL2CLM u x‖ ^ 2) ≤
        a * ∑ i, ‖lineDerivToL2CLM (b i) u‖ ^ 2 + c * ‖toL2CLM u‖ ^ 2 := by
  classical
  obtain ⟨f, hf, _, hfu, hfdu⟩ := exists_compactlySupported_tendsto u
  obtain ⟨ns, hns, hae⟩ := (tendstoInMeasure_of_tendsto_Lp hfu).exists_seq_tendsto_ae
  have hrepr : ∀ᵐ x ∂volume, ∀ n, (f n).toLp 2 volume x = f n x :=
    ae_all_iff.mpr fun n => (f n).coeFn_toLp 2 volume
  have hlim : ∀ᵐ x ∂volume, Tendsto (fun n => f (ns n) x) atTop (𝓝 (toL2CLM u x)) := by
    filter_upwards [hae, hrepr] with x hx hrep
    simpa only [hrep] using hx
  let q : ℝ := a * ∑ i, ‖lineDerivToL2CLM (b i) u‖ ^ 2 + c * ‖toL2CLM u‖ ^ 2
  have hq : Tendsto (fun n =>
      a * ∑ i, ‖(∂_{b i} (f (ns n)) : 𝓢(E,F)).toLp 2‖ ^ 2 +
        c * ‖(f (ns n)).toLp 2‖ ^ 2) atTop (𝓝 q) :=
    ((tendsto_finsetSum _ fun i _ => ((hfdu (b i)).comp hns.tendsto_atTop).norm.pow 2).const_mul a).add
      (((hfu.comp hns.tendsto_atTop).norm.pow 2).const_mul c)
  exact ProjectKoios.MeasureTheory.integral_bound_of_ae_tendsto_nonneg
    (fun n => (hform _ (hf (ns n))).1)
    (fun n => hw0.mono fun x hx => mul_nonneg hx (sq_nonneg _))
    (hw.mul ((Lp.aestronglyMeasurable (toL2CLM u)).norm.pow 2))
    (hw0.mono fun x hx => mul_nonneg hx (sq_nonneg _))
    (hlim.mono fun x hx => (hx.norm.pow 2).const_mul (w x)) hq
    (fun n => (hform _ (hf (ns n))).2)

/--
Actual H¹ convergence implies vanishing weighted squared differences under the compact-test form bound.

Project Koios declaration ID: `ANALYSIS-FORM-LEM-003`.

Every difference is genuinely integrable with the nonnegative weight by the proved extension. Its quadratic upper bound tends to zero by continuous original-function and first-derivative L² realization maps. This is not yet a complex potential-pairing convergence theorem.
-/
lemma tendsto_integral_weight_mul_sq_norm_sub_of_compactlySupported_bound
    (b : ι → E) {w : E → ℝ} (hw : AEStronglyMeasurable w volume)
    (hw0 : ∀ᵐ x ∂volume, 0 ≤ w x) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,F), HasCompactSupport (f : E → F) →
      Integrable (fun x => w x * ‖f x‖ ^ 2) volume ∧
      (∫ x, w x * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,F)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    {v : ℕ → H^{1}(E,F)} {u : H^{1}(E,F)} (hvu : Tendsto v atTop (𝓝 u)) :
    (∀ n, Integrable (fun x => w x * ‖toL2CLM (v n - u) x‖ ^ 2) volume) ∧
      Tendsto (fun n => ∫ x, w x * ‖toL2CLM (v n - u) x‖ ^ 2) atTop (𝓝 0) := by
  have hb n := integral_weight_mul_sq_norm_le_of_compactlySupported_bound b hw hw0 a c hform (v n - u)
  refine ⟨fun n => (hb n).1, ?_⟩
  have hv0 : Tendsto (fun n => v n - u) atTop (𝓝 0) := by
    simpa using hvu.sub_const u
  have hq : Tendsto (fun n =>
      a * ∑ i, ‖lineDerivToL2CLM (b i) (v n - u)‖ ^ 2 + c * ‖toL2CLM (v n - u)‖ ^ 2)
      atTop (𝓝 0) := by
    have hD i := (((lineDerivToL2CLM (b i)).continuous.tendsto 0).comp hv0).norm.pow 2
    have hF := ((toL2CLM.continuous.tendsto 0).comp hv0).norm.pow 2
    simpa using ((tendsto_finsetSum _ fun i _ => hD i).const_mul a).add (hF.const_mul c)
  exact squeeze_zero
    (fun n => integral_nonneg_of_ae (hw0.mono fun x hx => mul_nonneg hx (sq_nonneg _)))
    (fun n => (hb n).2) hq
end ProjectKoios.BesselPotentialSpace

/-!
## C. Complex weak-form continuity and test extension
-/

namespace ProjectKoios.BesselPotentialSpace
variable {E ι : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] [Fintype ι]

/--
A compact-smooth quadratic bound makes the actual complex potential pairing continuous in its H¹ test argument.

Project Koios declaration ID: `ANALYSIS-FORM-LEM-004`.

Actual integrability for every test is a conclusion of form closure and weighted Cauchy–Schwarz.
Weighted squared-difference convergence gives sequential pairing continuity, hence continuity in
the native metrizable H¹ topology. The fixed input and varying test use original-function L²
realizations, not Bessel J¹-valued fields. No a.e. sequence convergence, coefficient signs or PDE
premise is used. The finite derivative directions need not be a basis.
-/
lemma potential_pairing_continuous_of_compactlySupported_bound
    (b : ι → E) {V : E → ℂ} (hV : AEStronglyMeasurable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      Integrable (fun x => ‖V x‖ * ‖f x‖ ^ 2) volume ∧
      (∫ x, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (u : H^{1}(E,ℂ)) :
    (∀ v : H^{1}(E,ℂ), Integrable (fun x => V x * toL2CLM u x * conj (toL2CLM v x)) volume) ∧
      Continuous (fun v : H^{1}(E,ℂ) => ∫ x, V x * toL2CLM u x * conj (toL2CLM v x)) := by
  have hw0 : ∀ᵐ x ∂volume, 0 ≤ ‖V x‖ := Eventually.of_forall fun x => norm_nonneg _
  have hf z := integral_weight_mul_sq_norm_le_of_compactlySupported_bound b hV.norm hw0 a c hform z
  refine ⟨fun v => (ProjectKoios.MeasureTheory.integrable_mul_conj_and_norm_integral_le hV
    (Lp.aestronglyMeasurable _) (Lp.aestronglyMeasurable _) (hf u).1 (hf v).1).1, ?_⟩
  apply continuous_iff_seqContinuous.mpr
  intro vs v hvs
  have hrep n : toL2CLM (vs n - v) =ᵐ[volume] (fun x => toL2CLM (vs n) x - toL2CLM v x) := by
    rw [map_sub]
    exact Lp.coeFn_sub _ _
  obtain ⟨hint,hlim⟩ := tendsto_integral_weight_mul_sq_norm_sub_of_compactlySupported_bound b
    hV.norm hw0 a c hform hvs
  have hm n : (fun x => ‖V x‖ * ‖toL2CLM (vs n - v) x‖ ^ 2) =ᵐ[volume]
      (fun x => ‖V x‖ * ‖toL2CLM (vs n) x - toL2CLM v x‖ ^ 2) :=
    (hrep n).mono fun x hx => congrArg (fun z : ℂ => ‖V x‖ * ‖z‖ ^ 2) hx
  exact (ProjectKoios.MeasureTheory.tendsto_integral_mul_conj_of_weighted_mass_sub hV
    (Lp.aestronglyMeasurable _) (Lp.aestronglyMeasurable _) (fun n => Lp.aestronglyMeasurable _)
    (hf u).1 (hf v).1 (fun n => (hint n).congr (hm n))
    (hlim.congr fun n => integral_congr_ae (hm n))).2

/--
Actual L² first-order coefficients and a controlled potential give an integrable continuous H¹ weak residual.

Project Koios declaration ID: `ANALYSIS-FORM-LEM-005`.

Each kinetic and potential integral is genuinely integrable for every H¹ test. The kinetic
pairings are native L² inner products, and the potential continuity is proved by weighted form
closure. The coefficient family need not be the gradient of the fixed input; a source consumer
must supply that relationship when interpreting a PDE. Conjugation is in the test slot, so no
complex-linear residual map is asserted. No new carrier or first-order equation is assumed.
-/
lemma weak_form_continuous_of_compactlySupported_bound
    (b : ι → E) (G : ι → Lp ℂ 2 (volume : Measure E))
    {V : E → ℂ} (hV : AEStronglyMeasurable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      Integrable (fun x => ‖V x‖ * ‖f x‖ ^ 2) volume ∧
      (∫ x, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (u : H^{1}(E,ℂ)) :
    (∀ (v : H^{1}(E,ℂ)) i, Integrable (fun x => G i x * conj (lineDerivToL2CLM (b i) v x)) volume) ∧
    (∀ v : H^{1}(E,ℂ), Integrable (fun x => V x * toL2CLM u x * conj (toL2CLM v x)) volume) ∧
      Continuous (fun v : H^{1}(E,ℂ) =>
        (∑ i, ∫ x, G i x * conj (lineDerivToL2CLM (b i) v x)) +
          ∫ x, V x * toL2CLM u x * conj (toL2CLM v x)) := by
  have hp := potential_pairing_continuous_of_compactlySupported_bound b hV a c hform u
  refine ⟨?_,hp.1,?_⟩
  · intro v i
    exact (Lp.memLp (G i)).integrable_mul (Lp.memLp (lineDerivToL2CLM (b i) v)).star
  · refine (continuous_finsetSum _ fun i _ => ?_).add hp.2
    have he (z : Lp ℂ 2 (volume : Measure E)) :
        inner ℂ z (G i) = ∫ x, G i x * conj (z x) := by
      rw [L2.inner_def]
      simp only [RCLike.inner_apply]
    exact ((lineDerivToL2CLM (b i)).continuous.inner (continuous_const (y := G i))).congr
      (fun v => he (lineDerivToL2CLM (b i) v))

/--
A compact-smooth weak equation extends to every H¹ test multiplied by a fixed compact Schwartz cutoff.

Project Koios declaration ID: `ANALYSIS-FORM-LEM-006`.

The supplied equation is only on actual compact smooth tests supported in the specified set.
Actual integrability and continuity of the residual are derived from the L² coefficients and
compact-test potential bound. Proved Schwartz density in the native Bessel norm and continuous multiplication
then extend zero to all H¹ inputs; each multiplied smooth test has the required support. No
H¹-testing endpoint, residual continuity or approximation is assumed. The set need not be open;
interpreting original local PDE coefficients is a separate source binding.
-/
lemma weak_eq_schwartzMul_of_smooth_tests
    (b : ι → E) (G : ι → Lp ℂ 2 (volume : Measure E))
    {V : E → ℂ} (hV : AEStronglyMeasurable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      Integrable (fun x => ‖V x‖ * ‖f x‖ ^ 2) volume ∧
      (∫ x, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (u : H^{1}(E,ℂ)) {Ω : Set E}
    (g : 𝓢(E,ℂ)) (hgc : HasCompactSupport (g : E → ℂ)) (hgΩ : tsupport (g : E → ℂ) ⊆ Ω)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) → tsupport (f : E → ℂ) ⊆ Ω →
      (∑ i, ∫ x, G i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x)) +
        (∫ x, V x * toL2CLM u x * conj (f x)) = 0)
    (v : H^{1}(E,ℂ)) :
    (∑ i, ∫ x, G i x * conj (lineDerivToL2CLM (b i) (schwartzMulCLM g v) x)) +
      (∫ x, V x * toL2CLM u x * conj (toL2CLM (schwartzMulCLM g v) x)) = 0 := by
  let R : H^{1}(E,ℂ) → ℂ := fun z =>
    (∑ i, ∫ x, G i x * conj (lineDerivToL2CLM (b i) z x)) +
      ∫ x, V x * toL2CLM u x * conj (toL2CLM z x)
  have hR : Continuous R := (weak_form_continuous_of_compactlySupported_bound b G hV a c hform u).2.2
  have hd := ProjectKoios.SchwartzMap.denseRange_toBesselPotentialSpaceCLM (E := E) (F := ℂ) 1
  have heq : (fun z => R (schwartzMulCLM g z)) = (fun _ : H^{1}(E,ℂ) => (0 : ℂ)) := by
    apply Continuous.ext_on hd ((hR.comp (schwartzMulCLM g).continuous)) continuous_const
    rintro _ ⟨f,rfl⟩
    change R (schwartzMulCLM g (ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM 1 f)) = 0
    rw [schwartzMulCLM_schwartz]
    let gf : 𝓢(E,ℂ) := SchwartzMap.smulLeftCLM ℂ g f
    have hgf : (gf : E → ℂ) = fun x => g x * f x := by
      ext x
      simp only [gf, SchwartzMap.smulLeftCLM_apply_apply g.hasTemperateGrowth, smul_eq_mul]
    have hc : HasCompactSupport (gf : E → ℂ) := by rw [hgf]; exact hgc.mul_right
    have hs : tsupport (gf : E → ℂ) ⊆ Ω := by
      rw [hgf]; exact (tsupport_mul_subset_left (f := g) (g := f)).trans hgΩ
    have he : R (ProjectKoios.SchwartzMap.toBesselPotentialSpaceCLM 1 gf) =
        (∑ i, ∫ x, G i x * conj ((∂_{b i} gf : 𝓢(E,ℂ)) x)) +
          (∫ x, V x * toL2CLM u x * conj (gf x)) := by
      dsimp [R]
      simp only [toL2CLM_schwartz, lineDerivToL2CLM_schwartz]
      congr 1
      · apply Finset.sum_congr rfl
        intro i _
        apply integral_congr_ae
        exact ((∂_{b i} gf : 𝓢(E,ℂ)).coeFn_toLp 2 volume).mono fun x hx => by simp only [hx]
      · apply integral_congr_ae
        exact (gf.coeFn_toLp 2 volume).mono fun x hx => by simp only [hx]
    exact he.trans (hweak gf hc hs)
  exact congrFun heq v
end ProjectKoios.BesselPotentialSpace

/-!
## D. Proof schematic

```mermaid
flowchart TD
    tests["Actual integrable quadratic bound<br/>on compact smooth tests"]
    approx["H1 approximation controls original function<br/>and finitely many first derivatives in L2"]
    ae["L2 convergence supplies a.e. subsequence<br/>representatives explicitly identified"]
    fatou["ANALYSIS-FORM-LEM-001<br/>Fatou proves finite integral before integrability"]
    closed["ANALYSIS-FORM-LEM-002<br/>same form bound on actual H1 inputs"]
    difference["Apply to H1 differences<br/>quadratic bound tends to zero"]
    limit["ANALYSIS-FORM-LEM-003<br/>weighted squared differences tend to zero"]
    tests --> fatou
    approx --> ae
    ae --> fatou
    fatou --> closed
    closed --> difference
    approx --> difference
    difference --> limit
    pair["ANALYSIS-FORM-LEM-004<br/>actual potential integrability and H1 continuity"]
    kinetic["Native L2 inner products<br/>actual L2 first-order coefficients"]
    residual["ANALYSIS-FORM-LEM-005<br/>integrable continuous weak residual"]
    smoothEq["Supplied compact-smooth weak equation<br/>fixed cutoff confines all supports"]
    extension["ANALYSIS-FORM-LEM-006<br/>proved Bessel-norm density extends zero<br/>to actual cutoff H1 tests"]
    limit --> pair
    pair --> residual
    kinetic --> residual
    residual --> extension
    approx --> extension
    smoothEq --> extension
```
-/

/-!
## E. Actual H² squared-Laplacian form closure

The next supporting closure uses one genuine compact-smooth H² approximation controlling both
original-function and Laplacian L² norms. Nonnegative Fatou applies only after actual a.e.
subsequence convergence and integrable smooth weighted masses are supplied. Coefficients a,c
remain signed; strict absorption is not a premise here. This does not establish an unbounded
operator square-root/form-order bridge. Complete derivation:
`ANALYSIS-FORM-LEM-007-squared-laplacian-form-closure.tex`; `AUD-SRC-054`.
-/

namespace ProjectKoios.BesselPotentialSpace
open Filter
open scoped Laplacian
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [CompleteSpace F]
local notation "P₂" => toL2OfNonnegCLM 2 (by norm_num)

/--
A genuinely integrable nonnegative smooth squared-Laplacian form bound closes on actual H².

Project Koios declaration ID: `ANALYSIS-FORM-LEM-007`.

The weight is a.e. strongly measurable and nonnegative a.e. Every compact smooth test has a
supplied genuine weighted integral and the displayed bound. Actual H² approximation controls
both norms with the same signed real a,c. An a.e. subsequence and guarded Fatou prove weighted
integrability of the actual original-function realization, not of J²u by mistake.
Complete proof: `ANALYSIS-FORM-LEM-007-squared-laplacian-form-closure.tex`; `AUD-SRC-054`.
-/
lemma integral_weight_mul_sq_norm_le_of_compactlySupported_laplacian_bound
    {w : E → ℝ} (hw : AEStronglyMeasurable w volume)
    (hw0 : ∀ᵐ x ∂volume, 0 ≤ w x) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,F), HasCompactSupport (f : E → F) →
      Integrable (fun x => w x * ‖f x‖^2) volume ∧
      (∫ x, w x*‖f x‖^2) ≤ a*‖(Δ f : 𝓢(E,F)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (u : H^{2}(E,F)) :
    Integrable (fun x => w x*‖P₂ u x‖^2) volume ∧
      (∫ x, w x*‖P₂ u x‖^2) ≤ a*‖laplacianToL2CLM u‖^2+c*‖P₂ u‖^2 := by
  classical
  obtain ⟨f,hf,_,hfu,hflap⟩ := exists_compactlySupported_tendsto_two u
  obtain ⟨ns,hns,hae⟩ := (tendstoInMeasure_of_tendsto_Lp hfu).exists_seq_tendsto_ae
  have hrepr : ∀ᵐ x ∂volume, ∀ n, (f n).toLp 2 volume x = f n x :=
    ae_all_iff.mpr fun n => (f n).coeFn_toLp 2 volume
  have hlim : ∀ᵐ x ∂volume, Tendsto (fun n => f (ns n) x) atTop (𝓝 (P₂ u x)) := by
    filter_upwards [hae,hrepr] with x hx hrep
    simpa only [hrep] using hx
  have hq : Tendsto
      (fun n => a*‖(Δ (f (ns n)) : 𝓢(E,F)).toLp 2‖^2+c*‖(f (ns n)).toLp 2‖^2)
      atTop (𝓝 (a*‖laplacianToL2CLM u‖^2+c*‖P₂ u‖^2)) :=
    (((hflap.comp hns.tendsto_atTop).norm.pow 2).const_mul a).add
      (((hfu.comp hns.tendsto_atTop).norm.pow 2).const_mul c)
  exact ProjectKoios.MeasureTheory.integral_bound_of_ae_tendsto_nonneg
    (fun n => (hform _ (hf (ns n))).1)
    (fun n => hw0.mono fun x hx => mul_nonneg hx (sq_nonneg _))
    (hw.mul ((Lp.aestronglyMeasurable (P₂ u)).norm.pow 2))
    (hw0.mono fun x hx => mul_nonneg hx (sq_nonneg _))
    (hlim.mono fun x hx => (hx.norm.pow 2).const_mul (w x)) hq
    (fun n => (hform _ (hf (ns n))).2)

end ProjectKoios.BesselPotentialSpace

/-!
## F. Second-order closure schematic

```mermaid
flowchart TD
    smooth["Genuine nonnegative weighted integrals and signed smooth form bound"]
    h2["DENSITY021: one native H2 compact-smooth approximation controls original and Laplacian L2"]
    subsequence["Actual L2 convergence gives an a.e. subsequence, not whole-sequence pointwise convergence"]
    fatou["Guarded nonnegative Fatou: finite integral first"]
    closed["FORM007: actual weighted integrability and unchanged a,c on H2"]
    h2 --> subsequence --> fatou --> closed
    smooth --> fatou
```
-/
