/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Mathematics.ForMathlib.Analysis.FunctionalSpaces.SobolevForm
public import Mathlib.Analysis.FunctionalSpaces.SobolevInequality
public import Mathlib.MeasureTheory.Function.LpSeminorm.LpNorm
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Critical Sobolev bounds on actual H¹ realizations

Native smooth GNS passes to the original-function realization of Bessel H¹, with actual Lq membership.

## i. Overview

The domain is a finite-dimensional real inner-product space with Lebesgue volume and a finite
orthonormal basis. The codomain is a complex inner-product space, complete for the H¹ extension.
The derivative comparison works in every dimension, including an empty basis. The critical
estimate explicitly requires n > 2 and a positive finite exponent q with 1/q = 1/2 − 1/n.
No conclusion in dimensions one or two is supplied by this critical p = 2 ingredient.

Native orthonormal reconstruction, Parseval and finite Cauchy–Schwarz bound the ordinary smooth
Fréchet derivative norm by the square root of the basis derivative squares. Actual integral
monotonicity gives its L² estimate. Mathlib's native smooth compact-support Gagliardo–Nirenberg–
Sobolev inequality then bounds the genuinely integrable q-th power. Viewing the complex Hilbert
codomain as real for that application does not rescale derivatives or Fourier conventions.

The already proved simultaneous function/derivative approximation and a native a.e. subsequence
permit guarded Fatou closure. Actual q-power integrability is proved before deriving Lq
membership; neither is inferred from an unguarded totalized integral. The H¹ function uses
`ProjectKoios.BesselPotentialSpace.toL2CLM`, not native Bessel `toLp`, which stores J¹u.
There is no new weak, Sobolev, Lp or physical state carrier and no classical derivative of a rough
input. Only the actual cutoff state, not the original local solution, will need global H¹.

Promotion target: Mathlib `Analysis/FunctionalSpaces/SobolevInequality.lean`, semantic namespaces
`MeasureTheory` and `BesselPotentialSpace`; these local additions use the `ProjectKoios` prefix.
Staging imports only Mathlib and the same staging tree. Garrigue's local cutoff construction is
an actual outside consumer. The centered scalar leaf now assembles the selected n > 2
positive-measure-to-all-order-mass implication under the explicit first-order weak interface;
all printed dimensions, alternate weak encodings and UCP remain separate. The critical-exponent
constructor below discharges the exponent's existence rather than passing it to that endpoint.
All-three-library fit and exact bytes: `AUD-SRC-050` and `AUD-SRC-053`.
Complete four-result proof companion: `GARRIGUE2018-UCP-LEM-015-critical-sobolev-cutoff.tex`.

## ii. Key results

- `MeasureTheory.lpNorm_fderiv_schwartz_le_sqrt_sum_sq`: ordinary smooth derivative controlled by actual basis L² norms.
- `MeasureTheory.integral_norm_rpow_schwartz_le_of_critical`: native smooth critical bound with genuine power integrability.
- `BesselPotentialSpace.exists_critical_sobolev_bound`: one positive constant before every actual H¹ input; genuine Lq and power integrability.

## iii. Table of contents

- A. Ordinary derivative comparison
- B. Smooth critical inequality
- C. Guarded H¹ closure
- D. Positive finite critical exponent from dimension
- E. Proof schematic

## iv. References

- Pinned Mathlib `Analysis/InnerProductSpace/PiL2.lean`, `OrthonormalBasis.sum_repr'` and
  `sum_sq_norm_inner_right`; `Analysis/Real/Sqrt.lean`, finite Cauchy–Schwarz and root continuity.
- Pinned Mathlib `Analysis/FunctionalSpaces/SobolevInequality.lean`,
  `eLpNorm_le_eLpNorm_fderiv_of_eq_inner` and `eLpNormLESNormFDerivOfEqInnerConst`; the native
  inputs are smooth and compactly supported, not rough local solutions.
- Pinned Mathlib Schwartz `fderivCLM`, actual L² inner-product integrals, finite real lpNorm
  formulas, `MemLp.integrable_norm_rpow` and `integrable_norm_rpow_iff`.
- `ANALYSIS-DENSITY-LEM-009`, simultaneous Bessel/function/derivative approximation;
  `ANALYSIS-FORM-LEM-001`, guarded Fatou closure; native convergence-in-measure subsequence.
- Corrected Garrigue arXiv:1804.07564v7, §2 Step 1, Proposition 2.1, p. 5, and its cited
  de Figueiredo–Gossez Proposition 3 proof pp. 344–345 motivate the later source consumer.
  This generic ingredient is native-library analysis, not a separately printed Garrigue theorem.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter
open scoped SchwartzMap BesselPotentialSpace LineDeriv Topology ComplexConjugate NNReal ENNReal

namespace ProjectKoios.MeasureTheory
variable {E F ι : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [CompleteSpace F] [Fintype ι]

/-!
## A. Ordinary derivative comparison
-/

omit [CompleteSpace F] in
/--
The smooth Fréchet derivative's real L² norm is bounded by the square root of the basis derivative energies.

Project Koios declaration ID: `ANALYSIS-GNS-LEM-001`.

Native basis reconstruction and Parseval give the pointwise operator-norm comparison. Every
integrand is actually integrable because the functions and their derivatives are Schwartz.
No compact support, nonzero dimension or completeness of the codomain is required here.
-/
lemma lpNorm_fderiv_schwartz_le_sqrt_sum_sq (b : OrthonormalBasis ι ℝ E) (f : 𝓢(E,F)) :
    lpNorm (fderiv ℝ f) 2 volume ≤ Real.sqrt (∑ i, ‖(∂_{b i} f : 𝓢(E,F)).toLp 2‖^2) := by
  have norm_le_basis (b : OrthonormalBasis ι ℝ E) (T : E →L[ℝ] F) :
      ‖T‖ ≤ Real.sqrt (∑ i, ‖T (b i)‖^2) := by
    classical
    apply T.opNorm_le_bound (Real.sqrt_nonneg _)
    intro x
    have heq : T x = ∑ i, (inner ℝ (b i) x) • T (b i) := by
      conv_lhs => rw [← b.sum_repr' x]
      simp only [map_sum,map_smul]
    calc
      ‖T x‖ = ‖∑ i, (inner ℝ (b i) x) • T (b i)‖ := congrArg norm heq
      _ ≤ ∑ i, ‖(inner ℝ (b i) x) • T (b i)‖ := norm_sum_le _ _
      _ = ∑ i, ‖inner ℝ (b i) x‖ * ‖T (b i)‖ := by simp only [norm_smul]
      _ ≤ Real.sqrt (∑ i, ‖inner ℝ (b i) x‖^2) * Real.sqrt (∑ i, ‖T (b i)‖^2) :=
        Real.sum_mul_le_sqrt_mul_sqrt Finset.univ _ _
      _ = _ := by rw [b.sum_sq_norm_inner_right,Real.sqrt_sq (norm_nonneg _)]; ring
  have norm_sq_basis (b : OrthonormalBasis ι ℝ E) (T : E →L[ℝ] F) :
      ‖T‖^2 ≤ ∑ i, ‖T (b i)‖^2 := by
    have h := norm_le_basis b T
    have hs : 0 ≤ ∑ i, ‖T (b i)‖^2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
    nlinarith [Real.sq_sqrt hs, norm_nonneg T,Real.sqrt_nonneg (∑ i, ‖T (b i)‖^2)]
  have integral_norm_sq (f : 𝓢(E,F)) :
      (∫ x, ‖f x‖^2) = ‖f.toLp 2‖^2 := by
    rw [norm_sq_eq_re_inner (𝕜 := ℂ),L2.inner_def]
    rw [← integral_re (L2.integrable_inner (𝕜 := ℂ) (f.toLp 2 volume) (f.toLp 2 volume))]
    apply integral_congr_ae
    filter_upwards [f.coeFn_toLp 2 volume] with x hx
    rw [hx]
    exact norm_sq_eq_re_inner (𝕜 := ℂ) _
  classical
  have hm := (SchwartzMap.fderivCLM ℝ E F f).memLp 2 volume
  have hpoint x : ‖fderiv ℝ f x‖^2 ≤ ∑ i, ‖(∂_{b i} f : 𝓢(E,F)) x‖^2 := by
    simpa only [SchwartzMap.lineDerivOp_apply_eq_fderiv] using norm_sq_basis b (fderiv ℝ f x)
  have hi : (∫ x, ‖fderiv ℝ f x‖^2) ≤ ∑ i, ‖(∂_{b i} f : 𝓢(E,F)).toLp 2‖^2 := by
    calc
      _ ≤ ∫ x, ∑ i, ‖(∂_{b i} f : 𝓢(E,F)) x‖^2 := by
        apply integral_mono
        · simpa only [SchwartzMap.fderivCLM_apply] using
            (memLp_two_iff_integrable_sq_norm hm.aestronglyMeasurable).mp hm
        · exact integrable_finsetSum _ fun i _ =>
            (memLp_two_iff_integrable_sq_norm ((∂_{b i} f : 𝓢(E,F)).memLp 2 volume).aestronglyMeasurable).mp
              ((∂_{b i} f : 𝓢(E,F)).memLp 2 volume)
        · exact hpoint
      _ = _ := by
        rw [integral_finsetSum _ fun i _ =>
            (memLp_two_iff_integrable_sq_norm ((∂_{b i} f : 𝓢(E,F)).memLp 2 volume).aestronglyMeasurable).mp
              ((∂_{b i} f : 𝓢(E,F)).memLp 2 volume)]
        simp_rw [integral_norm_sq]
  have hmeas : AEStronglyMeasurable (fderiv ℝ f) volume :=
    ((f.smooth 1).continuous_fderiv one_ne_zero).aestronglyMeasurable
  rw [lpNorm_eq_integral_norm_rpow_toReal (by norm_num) (by norm_num) hmeas]
  norm_num only [ENNReal.toReal_ofNat,Real.rpow_two]
  rw [← Real.sqrt_eq_rpow]
  exact Real.sqrt_le_sqrt hi

/-!
## B. Smooth critical inequality
-/

omit [CompleteSpace F] in
/--
Native smooth critical GNS gives a genuinely integrable q-th power controlled by basis L² derivative norms.

Project Koios declaration ID: `ANALYSIS-GNS-LEM-002`.

The exponent is positive and satisfies 1/q = 1/2 − 1/n with n > 2. The explicit constant is the
native nonnegative GNS constant plus one. Conversion from extended seminorms uses actual finite
Lp bounds before taking real values. The smooth input is compactly supported; no rough-input
embedding is assumed by this supporting lemma.
-/
lemma integral_norm_rpow_schwartz_le_of_critical (b : OrthonormalBasis ι ℝ E) {q : ℝ≥0} (hq : 0 < q)
    (hn : 2 < Module.finrank ℝ E)
    (hcrit : (q:ℝ)⁻¹ = (2:ℝ)⁻¹ - (Module.finrank ℝ E:ℝ)⁻¹)
    (f : 𝓢(E,F)) (hf : HasCompactSupport (f:E→F)) :
    Integrable (fun x => ‖f x‖^(q:ℝ)) volume ∧
      (∫ x, ‖f x‖^(q:ℝ)) ≤
        (((eLpNormLESNormFDerivOfEqInnerConst (volume:Measure E) 2:ℝ)+1) *
          Real.sqrt (∑ i, ‖(∂_{b i} f : 𝓢(E,F)).toLp 2‖^2))^(q:ℝ) := by
  let : InnerProductSpace ℝ F := InnerProductSpace.rclikeToReal ℂ F
  have hm : MemLp (f:E→F) (q:ℝ≥0∞) (volume:Measure E) :=
    f.continuous.memLp_of_hasCompactSupport hf
  have hdf : MemLp (fderiv ℝ f) 2 (volume:Measure E) := by
    have hh := (SchwartzMap.fderivCLM ℝ E F f).memLp 2 (volume:Measure E)
    exact (memLp_congr_ae (Filter.Eventually.of_forall fun x =>
      show (SchwartzMap.fderivCLM ℝ E F f) x = fderiv ℝ f x from rfl)).mp hh
  have hg := eLpNorm_le_eLpNorm_fderiv_of_eq_inner (volume:Measure E) (f.smooth 1) hf
    (p := (2:ℝ≥0)) (p' := q) (by norm_num) (lt_trans (by norm_num : (0:ℕ) < 2) hn) hcrit
  have hreal : lpNorm (f:E→F) (q:ℝ≥0∞) volume ≤
      (eLpNormLESNormFDerivOfEqInnerConst (volume:Measure E) 2:ℝ) *
        lpNorm (fderiv ℝ f) 2 volume := by
    have ht : (eLpNormLESNormFDerivOfEqInnerConst (volume:Measure E) 2:ℝ≥0∞) *
        eLpNorm (fderiv ℝ f) 2 volume ≠ ⊤ := ENNReal.mul_ne_top (by simp) hdf.eLpNorm_ne_top
    simpa only [lpNorm,ENNReal.toReal_mul,ENNReal.coe_toReal] using ENNReal.toReal_mono ht hg
  have hnorm : lpNorm (f:E→F) (q:ℝ≥0∞) volume ≤
      ((eLpNormLESNormFDerivOfEqInnerConst (volume:Measure E) 2:ℝ)+1) *
        Real.sqrt (∑ i, ‖(∂_{b i} f : 𝓢(E,F)).toLp 2‖^2) := by
    calc
      _ ≤ _ := hreal
      _ ≤ _ := (mul_le_mul_of_nonneg_left (lpNorm_fderiv_schwartz_le_sqrt_sum_sq b f) (NNReal.coe_nonneg _)).trans
        (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) (Real.sqrt_nonneg _))
  have hint := hm.integrable_norm_rpow (by exact_mod_cast hq.ne') (by simp)
  have hid : (lpNorm (f:E→F) (q:ℝ≥0∞) volume)^(q:ℝ) = ∫ x, ‖f x‖^(q:ℝ) := by
    rw [lpNorm_nnreal_eq_integral_norm_rpow hq.ne' hm.aestronglyMeasurable]
    rw [← Real.rpow_mul (integral_nonneg fun x => Real.rpow_nonneg (norm_nonneg _) _)]
    simp only [inv_mul_cancel₀ (show (q:ℝ) ≠ 0 by exact_mod_cast hq.ne'),Real.rpow_one]
  refine ⟨by simpa only [ENNReal.coe_toReal] using hint,?_⟩
  rw [← hid]
  exact Real.rpow_le_rpow (lpNorm_nonneg) hnorm (NNReal.coe_nonneg _)
end ProjectKoios.MeasureTheory

/-!
## C. Guarded H¹ closure
-/

namespace ProjectKoios.BesselPotentialSpace
variable {E F ι : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [CompleteSpace F] [Fintype ι]

/--
One positive critical Sobolev constant controls all actual H¹ original-function realizations, with genuine Lq membership.

Project Koios declaration ID: `ANALYSIS-GNS-LEM-003`.

For n > 2 and positive critical exponent q, compact smooth GNS passes to actual Bessel H¹ via
simultaneous function/derivative L² approximation, a.e. subsequence and guarded Fatou. Power
integrability is proved before Lq membership. The constant precedes the H¹ input. No compact
support, classical derivative or H² of that input is assumed. This uses the existing original
function/derivative realization maps, not native J¹-valued toLp and not a new carrier.
-/
lemma exists_critical_sobolev_bound (b : OrthonormalBasis ι ℝ E) {q : ℝ≥0} (hq : 0 < q)
    (hn : 2 < Module.finrank ℝ E)
    (hcrit : (q:ℝ)⁻¹ = (2:ℝ)⁻¹ - (Module.finrank ℝ E:ℝ)⁻¹) :
    ∃ C : ℝ, 0 < C ∧ ∀ u : H^{1}(E,F),
      MemLp (ProjectKoios.BesselPotentialSpace.toL2CLM u) (q:ℝ≥0∞) volume ∧
      Integrable (fun x => ‖ProjectKoios.BesselPotentialSpace.toL2CLM u x‖^(q:ℝ)) volume ∧
      (∫ x, ‖ProjectKoios.BesselPotentialSpace.toL2CLM u x‖^(q:ℝ)) ≤
        (C * Real.sqrt (∑ i, ‖ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM (b i) u‖^2))^(q:ℝ) := by
  let C : ℝ := (eLpNormLESNormFDerivOfEqInnerConst (volume:Measure E) 2:ℝ)+1
  refine ⟨C,add_pos_of_nonneg_of_pos (NNReal.coe_nonneg _) zero_lt_one,?_⟩
  intro u
  obtain ⟨f,hf,_,hfu,hfdu⟩ := ProjectKoios.BesselPotentialSpace.exists_compactlySupported_tendsto u
  obtain ⟨ns,hns,hae⟩ := (tendstoInMeasure_of_tendsto_Lp hfu).exists_seq_tendsto_ae
  have hrepr : ∀ᵐ x ∂volume, ∀ n, (f n).toLp 2 volume x = f n x :=
    ae_all_iff.mpr fun n => (f n).coeFn_toLp 2 volume
  have hlim : ∀ᵐ x ∂volume, Tendsto (fun n => f (ns n) x) atTop (𝓝 (toL2CLM u x)) := by
    filter_upwards [hae,hrepr] with x hx hrep
    simpa only [hrep] using hx
  have hbound n := ProjectKoios.MeasureTheory.integral_norm_rpow_schwartz_le_of_critical
    b hq hn hcrit (f (ns n)) (hf (ns n))
  have hqcont : Tendsto (fun n => (C * Real.sqrt
      (∑ i, ‖(∂_{b i} (f (ns n)) : 𝓢(E,F)).toLp 2‖^2))^(q:ℝ)) atTop
      (𝓝 ((C * Real.sqrt (∑ i, ‖lineDerivToL2CLM (b i) u‖^2))^(q:ℝ))) :=
    (((tendsto_finsetSum _ fun i _ => ((hfdu (b i)).comp hns.tendsto_atTop).norm.pow 2).sqrt).const_mul C).rpow_const (Or.inr q.coe_nonneg)
  have hgmeas : AEStronglyMeasurable (fun x => ‖toL2CLM u x‖^(q:ℝ)) volume :=
    (Real.continuous_rpow_const q.coe_nonneg).comp_aestronglyMeasurable (Lp.aestronglyMeasurable _).norm
  obtain ⟨hint,hineq⟩ := ProjectKoios.MeasureTheory.integral_bound_of_ae_tendsto_nonneg
    (fun n => (hbound n).1)
    (fun n => Eventually.of_forall fun x => Real.rpow_nonneg (norm_nonneg _) _)
    hgmeas (Eventually.of_forall fun x => Real.rpow_nonneg (norm_nonneg _) _)
    (hlim.mono fun x hx => hx.norm.rpow_const (Or.inr q.coe_nonneg)) hqcont (fun n => (hbound n).2)
  refine ⟨?_,hint,hineq⟩
  apply (integrable_norm_rpow_iff (p := (q:ℝ≥0∞)) (Lp.aestronglyMeasurable _)
    (by exact_mod_cast hq.ne') (by simp)).mp
  simpa only [ENNReal.coe_toReal] using hint
end ProjectKoios.BesselPotentialSpace

/-!
## D. Positive finite critical exponent from dimension
-/

namespace ProjectKoios.MeasureTheory

/--
A dimension greater than two supplies a positive finite NNReal critical Sobolev exponent.

Project Koios declaration ID: `ANALYSIS-GNS-LEM-004`.

The inverse is 1/2 - 1/n > 0; constructing its reciprocal discharges the final scalar assembly's
exponent obligation. This does not supply an endpoint in dimensions one or two.
-/
lemma exists_positive_critical_exponent {n : ℕ} (hn : 2 < n) :
    ∃ q : ℝ≥0, 0 < q ∧ (q : ℝ)⁻¹ = (2:ℝ)⁻¹ - (n:ℝ)⁻¹ := by
  have hnR : (2:ℝ) < n := by exact_mod_cast hn
  have hnpos : (0:ℝ) < n := by linarith
  have hp : 0 < (2:ℝ)⁻¹ - (n:ℝ)⁻¹ := sub_pos.mpr ((inv_lt_inv₀ hnpos (by norm_num)).mpr hnR)
  refine ⟨⟨((2:ℝ)⁻¹ - (n:ℝ)⁻¹)⁻¹,(inv_pos.mpr hp).le⟩,?_,?_⟩
  · exact_mod_cast inv_pos.mpr hp
  · exact inv_inv _

end ProjectKoios.MeasureTheory

/-!
## E. Proof schematic

```mermaid
flowchart TD
  basis["Native basis reconstruction and Parseval<br/>finite Cauchy-Schwarz"]
  derivative["ANALYSIS-GNS-LEM-001<br/>ordinary smooth fderiv L2 comparison"]
  native["Pinned native smooth compact GNS<br/>n above 2, positive critical q"]
  smooth["ANALYSIS-GNS-LEM-002<br/>finite seminorm conversion<br/>actual q-power integral bound"]
  approximation["Existing simultaneous H1 approximation<br/>function and basis derivatives in L2"]
  subsequence["Native a.e. subsequence<br/>representative-safe pointwise limit"]
  fatou["Guarded Fatou<br/>actual power integrability first"]
  weak["ANALYSIS-GNS-LEM-003<br/>actual H1 original-function Lq bound<br/>one positive constant before input"]
  consumer["Garrigue actual local cutoff consumer<br/>no global regularity of original function"]
  basis --> derivative
  derivative --> smooth
  native --> smooth
  approximation --> subsequence
  smooth --> fatou
  subsequence --> fatou
  approximation --> fatou
  fatou --> weak
  weak --> consumer
  dimension["Natural dimension n greater than two"]
  exponent["ANALYSIS-GNS-LEM-004<br/>positive inverse gap; reciprocal NNReal q<br/>no undischarged exponent-existence premise"]
  dimension --> exponent
```
-/
