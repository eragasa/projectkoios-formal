/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Integral.Bochner.Set
public import ProjectKoios.Mathematics.ForMathlib.Analysis.SpecialFunctions.Pow.Integral
public import ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Integral.WeightedPairing
public import ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Function.LpSeminorm.CompareExp
public import ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Measure.Lebesgue.EqHaar
public import ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Covering.DensityTheorem
public import ProjectKoios.Mathematics.ForMathlib.Analysis.FunctionalSpaces.SobolevForm
public import ProjectKoios.Mathematics.ForMathlib.Analysis.FunctionalSpaces.SobolevInequality
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.LocalSobolev
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.SchwartzSpace.ScaledCutoff
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Distribution.SchwartzSpace.Deriv
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Normed.Group.Basic
public import ProjectKoios.Mathematics.ForMathlib.MeasureTheory.Function.L2Space
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.MeasureTheory.Measure.Haar.NormedSpace

/-!
# Garrigue: centered scalar mass reduction and weak-local derivative decay

Actual weak testing and centered energy–Sobolev–density estimates prove the selected n > 2 mass implication; actual weak-H² cutoff/form/interpolation proves the selected Lemma 2.2(ii) derivative transfer.

## i. Overview

Source: Louis Garrigue, *Unique continuation for many-body Schrödinger operators and the
Hohenberg-Kohn theorem*, DOI `10.1007/s11040-018-9287-z`, corrected arXiv:1804.07564v7.
The exact locator is §2, Step 2, the opening remark before Lemma 2.2, pp. 5–6. For an actual
complex L² class, finiteness of all inverse-power-weighted squared-norm integrals on the unit
ball is equivalent to `∫ B(0,r), ‖ψ‖² ≤ C_k r^k` for every real `k ≥ 0` and `0 < r ≤ 1`.

For the opening weighted-equivalence portion, the domain is a nontrivial finite-dimensional real
inner-product space with Lebesgue volume. Nontriviality ensures the origin singleton is null;
assigning a totalized inverse power
at an atom would otherwise invalidate the argument. The state is the adopted Mathlib complex L²
class, also underlying Physlib's continuum carrier. No normalization, H² regularity, potential,
Hamiltonian, spin/sector selection or Schrödinger equation is needed for this particular step.
The zero is an integral-mass property at the origin, not a pointwise representative value.

The generic integral comparison is owned in the Mathlib-shaped staging file
`Mathematics/ForMathlib/MeasureTheory/Integral/Bochner/Set.lean`; the inverse-moment converse is
in `Mathematics/ForMathlib/Analysis/SpecialFunctions/Pow/Integral.lean`. Both retain the semantic
`ProjectKoios.MeasureTheory` namespace. This source-facing leaf is Project Koios-owned; it is
not itself an upstream promotion candidate.
Its semantic home is `Analysis/UniqueContinuation`, not the HK1964 historical argument or the
abstract DFT core. A future upstream contribution must select a generic mathematical statement
and independently review its placement, rather than export paper/audit identity as library API.

The reverse implication uses the source's radius-integration argument through Mathlib's
Tonelli-based layer-cake theorem, with reciprocal-radius variable t = 1/r. For positive order k,
the decay rate k+1 makes the large-t kernel t⁻²; the near-zero kernel is t^(k-1). The density
measure is genuinely finite, and density-integral transport is proved before concluding
`IntegrableOn`. Order zero is handled directly from the actual L² class.

The first-order preparation now constructs actual radius-uniform cutoffs supported strictly inside
B(0,2r) and B(0,1) for 0 < r ≤ 1/2. It extends the unit-ball potential form bound from compact
smooth tests to actual global Bessel H¹ elements and proves convergence of the nonnegative
potential-weighted squared differences. Local L¹ of V supplies every smooth-test integrability
guard. The potential may be complex; its norm realizes the source's absolute value. The source's
smallness a < 1 and c > 0 are not needed until later absorption and are not extra premises here.
These are preparatory statements, not the admissibility of η² conjugate ψ. The needed direction
from compact-local first weak derivatives to cutoff global Bessel H¹ is now proved and bound to
the source cutoffs below. Actual integrability, weighted Cauchy–Schwarz and fixed-first-slot
complex potential-pairing convergence are now proved on the original-function H¹ realizations.
They use the existing nonnegative form closure and weighted-difference convergence, not native
Bessel toLp fields representing J¹u. The admissible cutoff test is now proved for the explicit
first-order weak equation on complex compact smooth tests, with actual ordinary first weak basis
derivative representatives. An auxiliary cutoff globalizes only the needed local functions;
continuity plus native density extends the equation, and exact a.e. products identify the test
η²ψ and its weak gradient. The original function need not be globally L² or H¹. This is not a
claim that an alternate second-order ordinary real-test equation has already been converted to
this first-order convention. That compatibility link remains separate. The exact real-energy
identity and Garrigue's local gradient-energy estimate (a Caccioppoli estimate) are now proved
below from this admissible test, the actual H¹ Green identity and the ordinary smooth-cutoff
square-Laplacian formula. The uniform bound uses a < 1, c > 0 and actual integrability of
‖ψ‖² on B1; the latter is explicit at r = 1/2 and is not inferred from compact-local L² on
open B1. The exact energy identity itself needs no signs on a,c. The auxiliary coefficient χG is not asserted to be the full gradient of χψ
outside the common test supports, nor is χψ asserted to solve a homogeneous equation globally.
The earlier cutoff binding LEM-008 keeps its adopted global L² state carrier; the generic local
bridge and the new testing lemma LEM-011 impose no such premise on the original function.
Full preparation proofs are in `GARRIGUE2018-UCP-LEM-007-first-order-cutoff-form-preparation.tex`.

Source attribution is step-specific. In corrected v7, §2 Step 2, Lemma 2.2 and its proof,
pp. 5–6, Garrigue gives the cutoff and integration-by-parts argument without a separate external
citation for that lemma or for smooth approximation and admissible weak testing. The explicit
Bessel-density, closed-graph and guarded Fatou constructions used here are formal realizations
of established analytic prerequisites using pinned Mathlib, not additional results attributed
to Garrigue or claims of new mathematics. Absence of a source citation does not establish novelty.
The neighboring Figueiredo–Gossez attribution concerns §2 Step 1, Proposition 2.1, not Lemma 2.2;
the sequel's Carleman attribution concerns Step 3. Neither is silently substituted for the
first-order preparation, admissible testing or real-energy proof. The comparison with
Figueiredo–Gossez Lemma 1, equation (8), pp. 343–344, records the conventional Caccioppoli
mechanism without replacing Garrigue's fixed a < 1 absorption by an arbitrarily small coefficient.

The first-derivative infinite-order mass-decay conclusion of Lemma 2.2(i) is now derived below
for the stated first-order weak equation: choosing input order k+2 absorbs the r⁻² loss, with
one positive constant before every 0 < r ≤ 1/2. The ordinary local function and its derivative
representatives are not forced into a global L² carrier. The source-level infinite-order
hypothesis is stated directly by its integral masses, without replacing the existing L²-class
`HasInfiniteOrderZero` definition. Current scope remains partial: Proposition 2.1 in all printed
dimensions/weak encodings, alternate equation-encoding compatibility,
the corrected Carleman estimate, its cutoff extension,
Carleman absorption, propagation and UCP/nonvanishing remain unproved. Equation (8) in §2 Step 3 imports
Garrigue's sequel [8, Corollary 1.2]; this module does not assume a Carleman/UCP package or claim
that estimate proved here. There is no conditional HK wrapper or placeholder endpoint.
A critical Sobolev prerequisite for Proposition 2.1 is now also proved for n > 2: native smooth
GNS passes to actual cutoff H¹ realizations with genuine Lq membership and q-power integrability.
The cutoff kinetic correction A−L is proved nonnegative and controls that critical norm. This
requires no potential/PDE premise, global regularity of the original local function, or zero
boundary trace of that original function. The constant precedes the cutoff. This dimension-
restricted prerequisite is not Proposition 2.1 in all printed dimensions. Quantitative cutoff
kinetic control and the critical a.e. zero-set Hölder mass bound are now proved below, preserving
exactly doubled radii. Native fixed density-point selection, guarded ball-volume scaling and
arbitrarily small mass doubling at a supplied origin density point are now proved below.
The centered assembly now keeps B(x₀,r) fixed at one native density point, without translating
ψ, G, V or the PDE. Its original-coordinate form window R=‖x₀‖+2 contains the centered unit
ball; proved native compact-test inclusion restricts ordinary first weak derivatives. Actual
unit-ball square mass follows from compact-local L² on the whole space via its compact closed
ball, not from compact-local data on an open unit ball alone. The same actual energy cutoff
state supplies centered kinetic and critical Sobolev control, then Hölder and guarded Haar
normalization give every positive local contraction at the fixed point. A new source-neutral,
norm-valued centered mass core proves bounded-radius monotonicity and finite dyadic iteration;
for each real order k≥0 it gives a positive constant before every 0<r≤1. The positive finite
critical exponent is constructed from n>2, not left as a final existence premise.

The resulting principal theorem is the selected scalar, real-potential, n>2 implication under
the displayed first-order weak equation and actual ordinary derivative representatives. It is
not the whole printed Proposition 2.1 in dimensions one and two or a proved weak-encoding
conversion. The point is selected before all orders/scales, and an a.e. zero set does not fix the
function's value at that point. The norm-valued mass core accepts native spin Hilbert codomains;
the scalar energy proof does not supply coupled Pauli/magnetic/SOC estimates, spin conservation,
collinearity, matrix-potential uniqueness or physical/HK validation. Historical HK and both
reusable HK interfaces are unchanged. The source/mathematical delta is recorded in
`AUD-SRC-039/040/041/042/043/045/048/049/050/051/052/053`. The exact-energy and uniform-gradient argument is in
`GARRIGUE2018-UCP-LEM-012-local-energy-caccioppoli.tex`. The original implication companion
remains `GARRIGUE2018-UCP-LEM-002-weighted-finiteness-infinite-order.tex`; the complete reverse and
equivalence proof is `GARRIGUE2018-UCP-LEM-004-weighted-finiteness-equivalence.tex`, both under
`proofs/Analysis/UniqueContinuation/`.

Sections R–S now prove the selected scalar real-potential Lemma 2.2(ii) derivative-mass
implication, with an arbitrary fixed center, ordinary weak-H² data and a compact closed unit
ball inside the open window. The same actual cutoff is upgraded to H²; genuine simultaneous
approximation, sign-free squared-form closure, Green interpolation and signed-a absorption are
proved, not supplied as endpoint packages. Gradient transfer uses local H² interpolation in
place of an unproved unbounded form-order bridge; Laplacian localization proves coefficient
eight, not the page-6 printed four. These disclosed deltas are in `AUD-SRC-054` and the complete
nine-proof companion `GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex`.
The new supporting results impose no dimension restriction, but do not broaden the earlier
n > 2 positive-measure theorem or establish alternate encodings, UCP, physical HK or coupled
Pauli/SOC continuation. Original functions may have arbitrary outside values; no global L²,
classical rough derivatives or pointwise zero is inferred.

## ii. Key results

- `HasInfiniteOrderZero`: integral-mass decay at the origin for every real nonnegative order.
- `mass_ball_le_inverse_weighted_mass`: the quantitative source comparison for an L² class.
- `hasInfiniteOrderZero_of_inverse_weighted_integrable`: the weighted-finiteness implication.
- `inverse_weighted_integrable_of_hasInfiniteOrderZero`: the reverse, including order zero.
- `hasInfiniteOrderZero_iff_inverse_weighted_integrable`: the full opening equivalence.
- `exists_local_energy_cutoff`: actual cutoffs with strict support and radius-uniform derivative bounds.
- `potential_form_bound_on_sobolev_one`: the compact-test potential bound extends to actual H¹ inputs.
- `tendsto_potential_form_mass_sub`: potential-weighted squared differences vanish along H¹ limits.
- `exists_local_energy_cutoff_sobolev_one`: local first weak derivatives give actual global Bessel-H¹ cutoff states.
- `potential_pairing_on_sobolev_one`: actual complex integrability and weighted Cauchy–Schwarz on B1.
- `tendsto_potential_pairing_on_sobolev_one`: fixed-first-slot pairing convergence under H¹ convergence.
- `exists_admissible_cutoff_test_of_weak_eq`: the actual η²ψ test and weak gradient satisfy the first-order equation.
- `exists_cutoff_energy_identity_of_weak_eq`: actual integrability, exact real energy and the form-absorption identity.
- `exists_caccioppoli_bound_of_weak_eq`: one positive radius-independent local gradient-energy constant on 0 < r ≤ 1/2.
- `exists_gradient_mass_decay_of_weak_eq`: each real nonnegative mass-decay order transfers to the first weak basis derivatives on 0 < r ≤ 1/2.
- `exists_cutoff_critical_sobolev_bound`: actual local cutoffs have a critical Lq bound controlled by the nonnegative kinetic correction, for n > 2.
- `exists_cutoff_kinetic_bound_of_weak_eq`: one positive uniform constant controls an actual cutoff H¹ kinetic norm by doubled-ball mass.
- `exists_zero_set_mass_bound_of_weak_eq`: for n > 2, a.e. zero sets give the critical complement-measure doubled-radius mass bound.
- `exists_relative_zero_set_mass_bound_of_weak_eq`: exact Haar scaling gives the relative closed-complement mass factor.
- `exists_arbitrarily_small_mass_doubling_of_density`: a fixed origin density-one point gives every positive mass contraction at a sufficiently small uniform radius.
- `potential_form_bound_on_sobolev_one_on_ball`, `exists_admissible_cutoff_test_on_ball_of_weak_eq`, `exists_cutoff_energy_identity_on_ball_of_weak_eq`: proved variable form-window versions, without rewriting established interfaces.
- `exists_centered_cutoff_kinetic_bound_of_weak_eq`, `exists_centered_zero_set_mass_bound_of_weak_eq`, `exists_centered_relative_zero_set_mass_bound_of_weak_eq`: centered actual energy/Sobolev/Hölder/volume control in the original coordinates.
- `exists_centered_arbitrarily_small_mass_doubling_of_density`: every positive contraction at a supplied fixed center.
- `exists_centered_mass_decay_of_density`: proved norm-valued finite iteration applied to the actual scalar mass.
- `exists_infinite_order_mass_point_of_positive_measure_zero_set`: one selected point before all real nonnegative orders, real V and n>2, under the displayed ordinary first-order weak interface.
- `exists_centered_cutoff_two_localization_data`, `exists_centered_cutoff_two_apriori_bound`:
  same actual weak-local H² cutoff and genuine terminal-mass/error estimates.
- `exists_centered_gradient_interpolation_bound`, `exists_centered_gradient_mass_decay_of_weak_hessian`:
  proved H² Green/Young transfer, no potential/PDE premise or unbounded form-order bridge.
- `squared_potential_form_bound_on_sobolev_two`, `squared_potential_controls_centered_cutoff_trace`:
  actual H² approximation/Fatou closure and guarded same-state trace control.
- `exists_centered_laplacian_caccioppoli_of_squared_form`, `exists_centered_laplacian_mass_decay_of_squared_form`,
  `exists_centered_derivative_mass_decay_of_squared_form`: positive signed-a absorption and actual
  derivative-mass transfer in the selected ordinary weak-H² interface, with no dimension threshold.

## iii. Table of contents

- A. Source-specific infinite-order-zero predicate
- B. Weighted-finiteness implication
- C. Radius-integration converse and equivalence
- D. First-order cutoff and potential-form preparation
- E. Complex potential pairing
- F. Admissible cutoff testing in the first-order weak formulation
- G. Exact real energy and Garrigue's local gradient-energy estimate
- H. First-derivative infinite-order mass decay
- I. Critical Sobolev on actual local cutoffs
- J. Uniform cutoff kinetic control
- K. Critical a.e. zero-set mass comparison
- L. Relative complement-volume control
- M. Arbitrarily small mass doubling at a fixed origin density point
- N. Variable form window without changing coordinates
- O. Fixed-center kinetic, critical-volume and density estimates
- P. Centered finite iteration and selected real-potential scalar reduction
- Q. Proof schematic
- R. Centered weak-local H² derivative mass decay
- S. Second-order proof schematic

## iv. References

- [Garrigue2018] L. Garrigue, corrected arXiv:1804.07564v7, §2 Step 2 opening remark before
  Lemma 2.2, pp. 5–6; the displayed converse estimate is the source of the two lemmas below.
  The corrected version remains a version of the 2018 work, not a new 2019 work identity.
- Same source, §2 Step 2, Lemma 2.2(i) and its cutoff/integration-by-parts proof, pp. 5–6:
  the source-specific energy argument motivating the preparation below. No separate external
  citation is supplied there for Lemma 2.2 or its smooth-density/weak-testing prerequisites.
  The explicit Bessel/Fatou form-closure lemmas below are supporting formalization, not separately
  printed source statements or evidence of mathematical originality.
- Same source, §2 Step 2, Lemma 2.2(i), proof p. 6: direct real-energy calculation and the
  local gradient-energy bound now proved below. De Figueiredo–Gossez (1992), Lemma 1,
  equation (8), pp. 343–344, supplies an earlier comparison under its own potential hypotheses;
  Caccioppoli's original historical paper has not been inspected or imported as a proof source.
- Same source, §2 Step 1, Proposition 2.1, p. 5: explicitly adapts Proposition 3 of source
  reference [3], D. G. de Figueiredo and J.-P. Gossez, *Strict monotonicity of eigenvalues and
  unique continuation*, Communications in Partial Differential Equations 17 (1992), 339–346.
  This is the positive-measure-to-infinite-order step, not the attribution of Lemma 2.2;
  its selected n>2 scalar consequence is now proved under the explicit first-order weak interface,
  not in all printed dimensions/encodings. The cited proof fixes x₀ before (10), then iterates
  finitely in (11)–(12), pp. 344–345. Garrigue's origin reduction follows Proposition 2.1; no PDE
  translation before iteration is attributed to either source.
- Same source, introduction, p. 2: credits source reference [9], V. Georgescu, for the broader
  method. This background credit does not identify a separate source for each Step 2 prerequisite.
- Same source, §2 Step 3, equations (7)–(8) and correction footnote 1, pp. 6–7: corrected weight
  and imported Carleman estimate from sequel [8, Corollary 1.2]. These are unfinished dependencies,
  not results supplied or replaced by this slice. Source reference [8] is Garrigue's distinct
  sequel, *Unique continuation for many-body Schrödinger operators and the Hohenberg-Kohn theorem.
  II. The Pauli Hamiltonian*, arXiv:1901.03207; it is not the corrected-version identity of this paper.
- Pinned Mathlib `Analysis/FunctionalSpaces/BesselPotentialSpace.lean`, the native Bessel carrier
  and isometry; `Analysis/Distribution/SchwartzSpace/{Basic,CompactSupport}.lean`, native smooth
  density; `Analysis/Normed/Operator/Banach.lean`, closed graphs; and
  `MeasureTheory/Integral/Lebesgue/Add.lean`, Fatou. The reusable local staging modules own the
  explicit approximation, derivative-continuity and form-closure proofs built from those APIs.
- Pinned Mathlib `MeasureTheory/Integral/Bochner/Basic.lean`, actual norm-integral bounds,
  Hölder 2,2 and guarded integral subtraction. The generic `WeightedPairing.lean` staging module
  proves the square-root weighted bound and convergence; complete supporting derivation in
  `ANALYSIS-PAIRING-LEM-002-complex-potential-pairing.tex`. These are not separately printed
  source theorems or a claim that the source's full result now allows complex coefficients.
- Pinned Mathlib `MeasureTheory/Function/L2Space.lean`, `memLp_two_iff_integrable_sq_norm`;
  `MeasureTheory/Measure/Haar/NormedSpace.lean`, null singletons in a nontrivial real vector space.
- `ProjectKoios.MeasureTheory.integral_ball_le_rpow_mul_inverse_weighted_integral`:
  source-neutral measure estimate with explicit integrability and null-center hypotheses.
- `ProjectKoios.MeasureTheory.integrableOn_inverse_rpow_mul_of_ball_mass_bound`: source-neutral
  inverse moment via the pinned Tonelli layer-cake formula and finite density-measure transport;
  `Mathlib/Analysis/SpecialFunctions/Pow/Integral.lean` and `MeasureTheory/Measure/WithDensity.lean`.

## A. Source-specific infinite-order-zero predicate
-/

@[expose] public section

open MeasureTheory Metric Set Filter
open scoped SchwartzMap BesselPotentialSpace Topology LineDeriv Distributions ComplexConjugate

namespace ProjectKoios.Analysis.UniqueContinuation.Garrigue

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [Nontrivial E] [MeasurableSpace E] [BorelSpace E]

/--
An L² state has an infinite-order zero at the origin when its ball mass has every positive power rate.

Project Koios declaration ID: `GARRIGUE2018-UCP-DEF-001`.

All real exponents `k ≥ 0` are included, with a positive constant depending on the exponent but
independent of `0 < r ≤ 1`. This fixes the unit-scale integral formulation used in §2 Step 2.
It does not select a pointwise value of an L² representative or assert vanishing on a neighborhood.
-/
def HasInfiniteOrderZero (ψ : Lp ℂ 2 (volume : Measure E)) : Prop :=
  ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1 →
    (∫ x in ball (0 : E) r, ‖ψ x‖ ^ 2) ≤ C * r ^ k

/-!
## B. Weighted-finiteness implication
-/

/--
An inverse-power-weighted L² mass on the unit ball controls the unweighted mass of every smaller ball.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-001`.

This adapts the converse estimate displayed in corrected v7, §2 Step 2 before Lemma 2.2, pp. 5–6.
The integral is genuinely finite by the supplied `IntegrableOn` premise, while unweighted squared
norm integrability follows from the actual L² class. Nontriviality of the domain removes the origin
only a.e.; no pointwise cancellation is made there. Exponent zero and radius one are included.
-/
lemma mass_ball_le_inverse_weighted_mass
    (ψ : Lp ℂ 2 (volume : Measure E)) {r k : ℝ}
    (hr : 0 < r) (hr1 : r ≤ 1) (hk : 0 ≤ k)
    (hw : IntegrableOn (fun x => ‖x‖ ^ (-k) * ‖ψ x‖ ^ 2) (ball (0 : E) 1) volume) :
    (∫ x in ball (0 : E) r, ‖ψ x‖ ^ 2) ≤
      r ^ k * ∫ x in ball (0 : E) 1, ‖x‖ ^ (-k) * ‖ψ x‖ ^ 2 := by
  have hf : Integrable (fun x => ‖ψ x‖ ^ 2) volume :=
    (memLp_two_iff_integrable_sq_norm (Lp.aestronglyMeasurable ψ)).mp (Lp.memLp ψ)
  simpa only [sub_zero] using
    ProjectKoios.MeasureTheory.integral_ball_le_rpow_mul_inverse_weighted_integral
      (0 : E) hr hr1 hk (Filter.Eventually.of_forall (fun x => sq_nonneg ‖ψ x‖))
      hf.integrableOn (by simpa only [sub_zero] using hw)

/--
Finiteness of every inverse-power-weighted L² integral implies an infinite-order zero at the origin.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-002`.

This is one direction only of the opening equivalence in corrected v7, §2 Step 2. The positive
coefficient may be the weighted integral plus one; its finiteness is guarded before it is used.
The lemma proves neither the reverse implication nor propagation of flatness to derivatives,
Carleman, local vanishing, UCP, nonvanishing or any Hohenberg–Kohn conclusion.
-/
lemma hasInfiniteOrderZero_of_inverse_weighted_integrable
    (ψ : Lp ℂ 2 (volume : Measure E))
    (hw : ∀ k : ℝ, 0 ≤ k →
      IntegrableOn (fun x => ‖x‖ ^ (-k) * ‖ψ x‖ ^ 2) (ball (0 : E) 1) volume) :
    HasInfiniteOrderZero ψ := by
  intro k hk
  let I : ℝ := ∫ x in ball (0 : E) 1, ‖x‖ ^ (-k) * ‖ψ x‖ ^ 2
  have hI : 0 ≤ I := integral_nonneg fun x =>
    mul_nonneg (Real.rpow_nonneg (norm_nonneg _) _) (sq_nonneg _)
  refine ⟨I + 1, add_pos_of_nonneg_of_pos hI zero_lt_one, ?_⟩
  intro r hr hr1
  calc
    (∫ x in ball (0 : E) r, ‖ψ x‖ ^ 2) ≤ r ^ k * I :=
      mass_ball_le_inverse_weighted_mass ψ hr hr1 hk (hw k hk)
    _ = I * r ^ k := mul_comm _ _
    _ ≤ (I + 1) * r ^ k := mul_le_mul_of_nonneg_right
      (le_add_of_nonneg_right zero_le_one) (Real.rpow_nonneg hr.le _)

/-!
## C. Radius-integration converse and equivalence
-/

omit [Nontrivial E] in
/--
An integral-mass infinite-order zero makes every inverse-power-weighted L² norm finite on the unit ball.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-003`.

This is the remaining implication in corrected §2 Step 2's opening remark, pp. 5–6. For positive
order k, choose the supplied mass-decay order k+1 and apply the Tonelli/layer-cake estimate in
reciprocal radius. Actual L² handles k = 0 directly. The reverse implication alone does not need
nontriviality of the real domain; the full equivalence retains it for the existing other direction.
No derivative-flatness, Carleman or UCP conclusion is inferred.
-/
lemma inverse_weighted_integrable_of_hasInfiniteOrderZero
    (ψ : Lp ℂ 2 (volume : Measure E)) (hψ : HasInfiniteOrderZero ψ) :
    ∀ k : ℝ, 0 ≤ k →
      IntegrableOn (fun x => ‖x‖ ^ (-k) * ‖ψ x‖ ^ 2) (ball (0 : E) 1) volume := by
  have hf : Integrable (fun x => ‖ψ x‖ ^ 2) volume :=
    (memLp_two_iff_integrable_sq_norm (Lp.aestronglyMeasurable ψ)).mp (Lp.memLp ψ)
  intro k hk
  by_cases hk0 : k = 0
  · subst k
    simpa using hf.integrableOn
  · have hkpos : 0 < k := lt_of_le_of_ne hk (Ne.symm hk0)
    obtain ⟨C, hC, hball⟩ := hψ (k + 1) (add_nonneg hk zero_le_one)
    simpa only [sub_zero] using
      ProjectKoios.MeasureTheory.integrableOn_inverse_rpow_mul_of_ball_mass_bound
        volume (0 : E) hkpos hC.le hf.integrableOn
        (Filter.Eventually.of_forall (fun x => sq_nonneg ‖ψ x‖)) hball

/--
An actual complex L² class has an integral-mass infinite-order zero exactly when all inverse-power-weighted norms are finite.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-004`.

This closes only the opening equivalence of corrected §2 Step 2 before Lemma 2.2. All nonnegative
real orders are retained, with actual `IntegrableOn` conclusions. The nontrivial real domain is
needed by the weighted-finiteness-to-mass direction to remove the origin a.e.; the inverse alone
does not justify that cancellation at an atom. Neither this equivalence nor an infinite-order
zero asserts local identically-zero behavior or continuation.
-/
lemma hasInfiniteOrderZero_iff_inverse_weighted_integrable
    (ψ : Lp ℂ 2 (volume : Measure E)) :
    HasInfiniteOrderZero ψ ↔ ∀ k : ℝ, 0 ≤ k →
      IntegrableOn (fun x => ‖x‖ ^ (-k) * ‖ψ x‖ ^ 2) (ball (0 : E) 1) volume :=
  ⟨inverse_weighted_integrable_of_hasInfiniteOrderZero ψ,
    hasInfiniteOrderZero_of_inverse_weighted_integrable ψ⟩

/-!
## D. First-order cutoff and potential-form preparation
-/

omit [Nontrivial E] [MeasurableSpace E] [BorelSpace E] in
/--
The cutoffs used to prepare Lemma 2.2 have a radius-uniform derivative constant and strict unit-ball support.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-005`.

This constructs the cutoff in corrected v7, §2 Step 2, Lemma 2.2 proof opening, p. 6. The actual
real Schwartz function is one on the inner closed ball and lies in [0,1]; topological support is
strictly inside B(0,2r), hence B(0,1) even at r = 1/2. Iterated Frechet derivatives through order
two have bounds C r^(-j). Conversion of the second-derivative bound to a Laplacian trace, and
weak equation testing, remain separate. No wavefunction, potential or positive dimension is needed.
-/
lemma exists_local_energy_cutoff :
    ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1/2 →
      ∃ η : 𝓢(E,ℝ), HasCompactSupport (η : E → ℝ) ∧
        (∀ x, 0 ≤ η x ∧ η x ≤ 1) ∧
        (∀ x ∈ closedBall (0 : E) r, η x = 1) ∧
        tsupport (η : E → ℝ) ⊆ ball (0 : E) (2*r) ∧
        tsupport (η : E → ℝ) ⊆ ball (0 : E) 1 ∧
        ∀ j : ℕ, j ≤ 2 → ∀ x,
          ‖iteratedFDeriv ℝ j (η : E → ℝ) x‖ ≤ C * (r⁻¹)^j := by
  obtain ⟨C, hC, hη⟩ := ProjectKoios.SchwartzMap.exists_scaled_schwartz_cutoff (0 : E)
  refine ⟨C, hC, ?_⟩
  intro r hr hr2
  obtain ⟨η, hc, hb, h1, hs, hd⟩ := hη r hr
  exact ⟨η, hc, hb, h1, hs, hs.trans (ball_subset_ball (by linarith)), hd⟩

omit [Nontrivial E] in
/--
The unit-ball potential form bound on compact smooth tests extends to every actual global H¹ element.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-006`.

This discharges a form-domain prerequisite of corrected v7, Lemma 2.2(i), pp. 5–6; it is not a
separately stated lemma in the source. Garrigue supplies the cutoff energy calculation there
without separately citing this approximation/closure step. The explicit Bessel/Fatou realization
is supporting formalization of established analysis. Local L¹ of V proves genuine test integrability on the compact outer closed ball before the supplied bound is
used. Nonnegative Fatou closure gives actual weighted integrability and the same constants on H¹.
The finite orthonormal derivative sum is the source kinetic form without Fourier rescaling.
Neither a < 1 nor c > 0 is needed for closure; they belong to future absorption. Global Bessel H¹
is the present input. The separate cutoff bridge below constructs such inputs from local first
weak derivatives, not from an unproved physical operator-domain regularity claim.
-/
lemma potential_form_bound_on_sobolev_one {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball (0 : E) 1, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (u : H^{1}(E,ℂ)) :
    IntegrableOn (fun x => ‖V x‖ * ‖ProjectKoios.BesselPotentialSpace.toL2CLM u x‖ ^ 2)
      (ball (0 : E) 1) volume ∧
      (∫ x in ball (0 : E) 1, ‖V x‖ * ‖ProjectKoios.BesselPotentialSpace.toL2CLM u x‖ ^ 2) ≤
        a * ∑ i, ‖ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM (b i) u‖ ^ 2 +
        c * ‖ProjectKoios.BesselPotentialSpace.toL2CLM u‖ ^ 2 := by
  let w : E → ℝ := (ball (0 : E) 1).indicator (fun x => ‖V x‖)
  have hw : AEStronglyMeasurable w volume := hV.aestronglyMeasurable.norm.indicator measurableSet_ball
  have hmul (f : E → ℂ) : (fun x => w x * ‖f x‖ ^ 2) =
      (ball (0 : E) 1).indicator (fun x => ‖V x‖ * ‖f x‖ ^ 2) := by
    ext x
    by_cases hx : x ∈ ball (0 : E) 1 <;> simp [w, hx]
  have ht : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      Integrable (fun x => w x * ‖f x‖ ^ 2) volume ∧
      (∫ x, w x * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2 := by
    intro f hf
    rw [hmul f]
    refine ⟨?_, ?_⟩
    · apply (integrable_indicator_iff measurableSet_ball).mpr
      exact (_root_.MeasureTheory.IntegrableOn.mul_continuousOn
        (hV.integrableOn_isCompact (isCompact_closedBall (0 : E) 1)).norm
        (f.continuous.norm.pow 2).continuousOn (isCompact_closedBall (0 : E) 1)).mono_set
        ball_subset_closedBall
    · simpa only [integral_indicator measurableSet_ball] using hform f hf
  have h := ProjectKoios.BesselPotentialSpace.integral_weight_mul_sq_norm_le_of_compactlySupported_bound
    b hw (Eventually.of_forall fun x => by
      by_cases hx : x ∈ ball (0 : E) 1
      · simpa only [w, indicator_of_mem hx] using norm_nonneg (V x)
      · simp [w, hx]) a c ht u
  rw [hmul (ProjectKoios.BesselPotentialSpace.toL2CLM u), integrable_indicator_iff measurableSet_ball,
    integral_indicator measurableSet_ball] at h
  exact h

omit [Nontrivial E] in
/--
The unit-ball potential-weighted squared difference tends to zero under actual H¹ convergence.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-007`.

The compact-smooth-test bound and local L¹ potential suffice: each difference is genuinely
integrable by the proved form extension, and its quadratic upper bound tends to zero. This
prepares the potential term in corrected Lemma 2.2(i), pp. 5–6. The separate pairing lemmas below
now use this weighted-difference conclusion with actual L² representative transport; full weak
equation testing is not a consequence of this mass statement alone.
-/
lemma tendsto_potential_form_mass_sub {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball (0 : E) 1, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    {v : ℕ → H^{1}(E,ℂ)} {u : H^{1}(E,ℂ)} (hvu : Tendsto v atTop (𝓝 u)) :
    (∀ n, IntegrableOn
      (fun x => ‖V x‖ * ‖ProjectKoios.BesselPotentialSpace.toL2CLM (v n - u) x‖ ^ 2)
      (ball (0 : E) 1) volume) ∧
    Tendsto (fun n => ∫ x in ball (0 : E) 1,
      ‖V x‖ * ‖ProjectKoios.BesselPotentialSpace.toL2CLM (v n - u) x‖ ^ 2) atTop (𝓝 0) := by
  have hb n := potential_form_bound_on_sobolev_one b hV a c hform (v n - u)
  refine ⟨fun n => (hb n).1, ?_⟩
  have hv0 : Tendsto (fun n => v n - u) atTop (𝓝 0) := by simpa using hvu.sub_const u
  have hq : Tendsto (fun n =>
      a * ∑ i, ‖ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM (b i) (v n - u)‖ ^ 2 +
        c * ‖ProjectKoios.BesselPotentialSpace.toL2CLM (v n - u)‖ ^ 2) atTop (𝓝 0) := by
    have hD i := (((ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM (b i)).continuous.tendsto 0).comp hv0).norm.pow 2
    have hF := ((ProjectKoios.BesselPotentialSpace.toL2CLM.continuous.tendsto 0).comp hv0).norm.pow 2
    simpa using ((tendsto_finsetSum _ fun i _ => hD i).const_mul a).add (hF.const_mul c)
  exact squeeze_zero (fun n => integral_nonneg fun x => mul_nonneg (norm_nonneg _) (sq_nonneg _))
    (fun n => (hb n).2) hq

omit [Nontrivial E] in
/--
The source cutoffs applied to a state with locally L² first weak derivatives give actual global Bessel-H¹ states.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-008`.

This realizes a cutoff-regularity prerequisite of corrected v7, §2 Step 2, Lemma 2.2(i), pp. 5–6,
not a separately printed source theorem. H¹-local is interpreted explicitly by local L²
representatives of the first ordinary weak directional derivatives on B1. The existing global
L² state carrier supplies local L² of the state; the generic cutoff bridge itself requires no
global L² or H² assumption on its unlocalized function. The same radius-independent cutoff
constant is retained, including r = 1/2, and the constructed state equals ηψ only a.e.
No potential, Schrödinger equation, normalization, complex pairing or energy estimate is assumed
or concluded. Complete proof: `ANALYSIS-LOCAL-LEM-023-weak-local-h1-cutoff.tex`; `AUD-SRC-042`.
-/
lemma exists_local_energy_cutoff_sobolev_one
    (ψ : Lp ℂ 2 (volume : Measure E))
    (hψ1 : ∀ m : E, ProjectKoios.Distribution.IsLocallyL2
      (∂_{m} (_root_.Distribution.ofFun
        (⟨ball (0 : E) 1, isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤))) :
    ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1/2 →
      ∃ η : 𝓢(E,ℝ), HasCompactSupport (η : E → ℝ) ∧
        (∀ x, 0 ≤ η x ∧ η x ≤ 1) ∧
        (∀ x ∈ closedBall (0 : E) r, η x = 1) ∧
        tsupport (η : E → ℝ) ⊆ ball (0 : E) (2*r) ∧
        tsupport (η : E → ℝ) ⊆ ball (0 : E) 1 ∧
        (∀ j : ℕ, j ≤ 2 → ∀ x,
          ‖iteratedFDeriv ℝ j (η : E → ℝ) x‖ ≤ C * (r⁻¹)^j) ∧
        ∃ u : Lp ℂ 2 (volume : Measure E), u =ᵐ[volume] (fun x => η x • ψ x) ∧
          _root_.TemperedDistribution.MemSobolev 1 2 (u : 𝓢'(E,ℂ)) := by
  obtain ⟨C,hC,hη⟩ := exists_local_energy_cutoff (E := E)
  refine ⟨C,hC,?_⟩
  intro r hr hr2
  obtain ⟨η,hc,hb,h1,hs,hs1,hd⟩ := hη r hr hr2
  refine ⟨η,hc,hb,h1,hs,hs1,hd,?_⟩
  exact ProjectKoios.Distribution.exists_memSobolev_one_cutoff_of_locallyL2_weak_derivatives
    (⟨ball (0 : E) 1, isOpen_ball⟩ : TopologicalSpace.Opens E)
    (ProjectKoios.MeasureTheory.LocallyMemL2On.of_memLp (Lp.memLp ψ)) hψ1 η hc hs1

/-!
## E. Complex potential pairing
-/

omit [Nontrivial E] in
/--
Actual H¹ inputs have an integrable complex unit-ball potential pairing and the weighted Cauchy–Schwarz bound.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-009`.

Local L¹ of V and the same compact-test form bound give actual weighted masses by the proved
form closure. The integrand uses original-function L² realizations, with conjugation in the
second slot, not the native Bessel toLp fields. The generic square-root/Hölder argument then
proves actual complex integrability and its norm bound. Complex V is allowed for this supporting
step; no generalization of the full source theorem is claimed. Neither coefficient smallness,
a Schrödinger equation nor classical/H² regularity is required. Corrected v7 Lemma 2.2(i),
pp. 5–6 motivates the prerequisite, not a separately printed source statement. `AUD-SRC-043`.
-/
lemma potential_pairing_on_sobolev_one {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball (0 : E) 1, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (u v : H^{1}(E,ℂ)) :
    IntegrableOn (fun x => V x * ProjectKoios.BesselPotentialSpace.toL2CLM u x *
      conj (ProjectKoios.BesselPotentialSpace.toL2CLM v x)) (ball (0 : E) 1) volume ∧
      ‖∫ x in ball (0 : E) 1, V x * ProjectKoios.BesselPotentialSpace.toL2CLM u x *
        conj (ProjectKoios.BesselPotentialSpace.toL2CLM v x)‖ ≤
        Real.sqrt (∫ x in ball (0 : E) 1,
          ‖V x‖ * ‖ProjectKoios.BesselPotentialSpace.toL2CLM u x‖ ^ 2) *
        Real.sqrt (∫ x in ball (0 : E) 1,
          ‖V x‖ * ‖ProjectKoios.BesselPotentialSpace.toL2CLM v x‖ ^ 2) := by
  exact ProjectKoios.MeasureTheory.integrable_mul_conj_and_norm_integral_le
    (hV.aestronglyMeasurable.mono_measure Measure.restrict_le_self)
    ((Lp.aestronglyMeasurable _).mono_measure Measure.restrict_le_self)
    ((Lp.aestronglyMeasurable _).mono_measure Measure.restrict_le_self)
    (potential_form_bound_on_sobolev_one b hV a c hform u).1
    (potential_form_bound_on_sobolev_one b hV a c hform v).1

omit [Nontrivial E] in
/--
Actual H¹ convergence passes the complex potential pairing on B1 against a fixed actual H¹ input.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-010`.

Each sequence pairing is genuinely integrable. The weighted-difference theorem uses the L²
class of v_n-v, whereas the measure lemma uses differences of chosen original-function values;
linearity and native L² a.e. subtraction explicitly identify them under restricted volume.
There is no assumption of pointwise sequence convergence or an inference from unweighted L²
convergence alone. No support control or identification with an uncut weak solution is concluded;
these and admissible weak equation testing remain separate. The source's a < 1 and c > 0 are
reserved for later absorption. Includes zero dimension. Complete proof in the matching complex
potential-pairing companion; `AUD-SRC-043`.
-/
lemma tendsto_potential_pairing_on_sobolev_one {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball (0 : E) 1, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (u : H^{1}(E,ℂ)) {vseq : ℕ → H^{1}(E,ℂ)} {v : H^{1}(E,ℂ)}
    (hseq : Tendsto vseq atTop (𝓝 v)) :
    (∀ n, IntegrableOn (fun x => V x * ProjectKoios.BesselPotentialSpace.toL2CLM u x *
      conj (ProjectKoios.BesselPotentialSpace.toL2CLM (vseq n) x)) (ball (0 : E) 1) volume) ∧
    Tendsto (fun n => ∫ x in ball (0 : E) 1,
      V x * ProjectKoios.BesselPotentialSpace.toL2CLM u x *
        conj (ProjectKoios.BesselPotentialSpace.toL2CLM (vseq n) x)) atTop
      (𝓝 (∫ x in ball (0 : E) 1, V x * ProjectKoios.BesselPotentialSpace.toL2CLM u x *
        conj (ProjectKoios.BesselPotentialSpace.toL2CLM v x))) := by
  have hrep n : ProjectKoios.BesselPotentialSpace.toL2CLM (vseq n - v) =ᵐ[volume.restrict (ball (0 : E) 1)]
      (fun x => ProjectKoios.BesselPotentialSpace.toL2CLM (vseq n) x -
        ProjectKoios.BesselPotentialSpace.toL2CLM v x) := by
    rw [map_sub]
    exact ae_restrict_of_ae (Lp.coeFn_sub _ _)
  obtain ⟨hint,hlim⟩ := tendsto_potential_form_mass_sub b hV a c hform hseq
  have hmass n : (fun x => ‖V x‖ * ‖ProjectKoios.BesselPotentialSpace.toL2CLM (vseq n - v) x‖ ^ 2)
      =ᵐ[volume.restrict (ball (0 : E) 1)] (fun x => ‖V x‖ *
        ‖ProjectKoios.BesselPotentialSpace.toL2CLM (vseq n) x -
          ProjectKoios.BesselPotentialSpace.toL2CLM v x‖ ^ 2) :=
    (hrep n).mono fun x hx => congrArg (fun z : ℂ => ‖V x‖ * ‖z‖ ^ 2) hx
  apply ProjectKoios.MeasureTheory.tendsto_integral_mul_conj_of_weighted_mass_sub
    (hV.aestronglyMeasurable.mono_measure Measure.restrict_le_self)
    ((Lp.aestronglyMeasurable _).mono_measure Measure.restrict_le_self)
    ((Lp.aestronglyMeasurable _).mono_measure Measure.restrict_le_self)
    (fun n => (Lp.aestronglyMeasurable _).mono_measure Measure.restrict_le_self)
    (potential_form_bound_on_sobolev_one b hV a c hform u).1
    (potential_form_bound_on_sobolev_one b hV a c hform v).1
    (fun n => (hint n).congr (hmass n))
  exact hlim.congr (fun n => integral_congr_ae (hmass n))

/-!
## F. Admissible cutoff testing in the first-order weak formulation

The supplied equation is the usual complex first-order weak equation on compact smooth tests.
It is not an assumed H¹-testing endpoint. Ordinary first weak derivatives are identified
explicitly, but no equivalence to an alternate second-order ordinary real-test PDE encoding is
asserted here. Source kinetic -Δ fixes the plus signs in the gradient-plus-potential residual.
The sesquilinear test η²ψ corresponds to the bilinear test η² conjugate ψ used in the source
calculation. Complete derivation: `GARRIGUE2018-UCP-LEM-011-admissible-cutoff-testing.tex`;
`AUD-SRC-045`. The source's a < 1 and c > 0 remain for later absorption, not this admissibility.
-/

local notation "P" => ProjectKoios.BesselPotentialSpace.toL2CLM
local notation "D" => ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM

omit [Nontrivial E] in
/--
A weak-local H¹ solution admits the actual η²ψ cutoff test, with genuine pairing integrability and the exact weak gradient.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-011`.

Local L² of the function and its ordinary first weak basis derivative representatives is explicit;
there is no global L²/H¹ or H² premise on the original function. The initial weak equation is
only on complex compact smooth tests inside B1. The same local-L¹ potential and compact-test
form bound supply actual integrability and weak residual continuity. Native density extends the
equation after an auxiliary cutoff; a.e. support/product transport identifies the uncut local
coefficients on all required supports. The conclusion includes an actual H¹ test, its a.e.
function and weak derivative formulas, integrability of every term, and the zero residual.
All existing source cutoffs, including radius r = 1/2, meet the strict support premise. No
ordinary second-order encoding equivalence, real-energy expansion, Caccioppoli, gradient flatness
or UCP is concluded. Complex V is permitted for this supporting step only, not a generalization
of the full source theorem. Corrected v7 §2 Step 2 Lemma 2.2(i), pp. 5–6 motivates the statement;
it is not separately printed there. `AUD-SRC-045`.
-/
lemma exists_admissible_cutoff_test_of_weak_eq {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0 : E) 1) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0 : E) 1) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0 : E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0 : E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball (0 : E) 1, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      tsupport (f : E → ℂ) ⊆ ball (0 : E) 1 →
      (∑ i, ∫ x, G i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x)) +
        (∫ x, V x * ψ x * conj (f x)) = 0)
    (η : 𝓢(E,ℝ)) (hηc : HasCompactSupport (η : E → ℝ))
    (hηΩ : tsupport (η : E → ℝ) ⊆ ball (0 : E) 1) :
    ∃ t : H^{1}(E,ℂ),
      P t =ᵐ[volume] (fun x => (η x)^2 • ψ x) ∧
      (∀ i, D (b i) t =ᵐ[volume] (fun x => (η x)^2 • G i x +
        (2 * η x * (∂_{b i} η : 𝓢(E,ℝ)) x) • ψ x)) ∧
      (∀ i, Integrable (fun x => G i x * conj (D (b i) t x)) volume) ∧
      Integrable (fun x => V x * ψ x * conj (P t x)) volume ∧
      (∑ i, ∫ x, G i x * conj (D (b i) t x)) + (∫ x, V x * ψ x * conj (P t x)) = 0 := by
  classical
  let Ω : TopologicalSpace.Opens E := ⟨ball (0 : E) 1,isOpen_ball⟩
  obtain ⟨χ,hχc,hχΩ,_,hχnear⟩ := ProjectKoios.SchwartzMap.exists_schwartz_cutoff_one_near_compact_in_ball
    (0 : E) zero_lt_one hηc hηΩ
  have hχ1 x (hx : x ∈ tsupport (η : E → ℝ)) : χ x = 1 := (hχnear x hx).self_of_nhds
  obtain ⟨u,hu,_⟩ := ProjectKoios.Distribution.exists_bessel_one_cutoff_of_locallyL2_basis_weak_derivatives
    Ω b hψ hG hder χ hχc hχΩ
  obtain ⟨v,hv,hDv⟩ := ProjectKoios.Distribution.exists_bessel_one_cutoff_of_locallyL2_basis_weak_derivatives
    Ω b hψ hG hder η hηc hηΩ
  have hL i := (hG i).memLp_schwartz_smul_of_hasCompactSupport (Ω := Ω) χ hχc hχΩ
  let L (i : ι) : Lp ℂ 2 (volume : Measure E) := (hL i).toLp _
  have hLae i : L i =ᵐ[volume] (fun x => χ x • G i x) := (hL i).coeFn_toLp
  let W : E → ℂ := (ball (0 : E) 1).indicator V
  have hW : AEStronglyMeasurable W volume := hV.aestronglyMeasurable.indicator measurableSet_ball
  have hWmass (f : E → ℂ) : (fun x => ‖W x‖ * ‖f x‖ ^ 2) =
      (ball (0 : E) 1).indicator (fun x => ‖V x‖ * ‖f x‖ ^ 2) := by
    ext x
    by_cases hx : x ∈ ball (0 : E) 1 <;> simp [W,hx]
  have hWt : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      Integrable (fun x => ‖W x‖ * ‖f x‖ ^ 2) volume ∧
      (∫ x, ‖W x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2 := by
    intro f hf
    rw [hWmass f]
    refine ⟨?_,?_⟩
    · apply (integrable_indicator_iff measurableSet_ball).mpr
      exact (_root_.MeasureTheory.IntegrableOn.mul_continuousOn
        (hV.integrableOn_isCompact (isCompact_closedBall (0 : E) 1)).norm
        (f.continuous.norm.pow 2).continuousOn (isCompact_closedBall (0 : E) 1)).mono_set
        ball_subset_closedBall
    · simpa only [integral_indicator measurableSet_ball] using hform f hf
  let g : 𝓢(E,ℂ) := η.postcompCLM Complex.ofRealCLM
  have hgval x : g x = (η x : ℂ) := rfl
  have hgc : HasCompactSupport (g : E → ℂ) := hηc.comp_left (map_zero Complex.ofRealCLM)
  have hgK : tsupport (g : E → ℂ) ⊆ tsupport (η : E → ℝ) :=
    tsupport_comp_subset (map_zero Complex.ofRealCLM) η
  have hgd (m : E) (x : E) : (∂_{m} g : 𝓢(E,ℂ)) x = ((∂_{m} η : 𝓢(E,ℝ)) x : ℂ) := by
    simp only [SchwartzMap.lineDerivOp_apply_eq_fderiv]
    change fderiv ℝ (Complex.ofRealCLM ∘ η) x m = ((fderiv ℝ (η : E → ℝ) x m : ℝ) : ℂ)
    rw [Complex.ofRealCLM.fderiv_comp_left η.differentiableAt]
    rfl
  let t : H^{1}(E,ℂ) := ProjectKoios.BesselPotentialSpace.schwartzMulCLM g v
  have ht : P t =ᵐ[volume] (fun x => (η x)^2 • ψ x) := by
    filter_upwards [ProjectKoios.BesselPotentialSpace.toL2CLM_schwartzMul_ae g v,hv] with x hx hy
    simp only [t,hx,hy,hgval,Complex.real_smul,smul_eq_mul,Complex.ofReal_pow]
    ring
  have hDt i : D (b i) t =ᵐ[volume] (fun x => (η x)^2 • G i x +
      (2 * η x * (∂_{b i} η : 𝓢(E,ℝ)) x) • ψ x) := by
    filter_upwards [ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM_schwartzMul_ae g v (b i),
      hv,hDv i] with x hx hy hz
    simp only [t,hx,hy,hz,hgval,hgd,Complex.real_smul,smul_eq_mul,Complex.ofReal_pow,
      Complex.ofReal_mul,Complex.ofReal_ofNat]
    ring
  have hDi0 i x (hx : x ∉ tsupport (η : E → ℝ)) : (∂_{b i} η : 𝓢(E,ℝ)) x = 0 :=
    image_eq_zero_of_notMem_tsupport (fun h => hx (SchwartzMap.tsupport_lineDerivOp_subset (b i) η h))
  have hweakL : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      tsupport (f : E → ℂ) ⊆ tsupport (η : E → ℝ) →
      (∑ i, ∫ x, L i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x)) +
        (∫ x, W x * P u x * conj (f x)) = 0 := by
    intro f hf hs
    have hkin : (∑ i, ∫ x, L i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x)) =
        ∑ i, ∫ x, G i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x) := by
      apply Finset.sum_congr rfl
      intro i _
      apply integral_congr_ae
      filter_upwards [hLae i] with x hx
      by_cases hxK : x ∈ tsupport (η : E → ℝ)
      · simp only [hx,hχ1 x hxK,one_smul]
      · have hdf : (∂_{b i} f : 𝓢(E,ℂ)) x = 0 :=
          image_eq_zero_of_notMem_tsupport (fun h => hxK (hs (SchwartzMap.tsupport_lineDerivOp_subset (b i) f h)))
        simp [hdf]
    have hpot : (∫ x, W x * P u x * conj (f x)) = ∫ x, V x * ψ x * conj (f x) := by
      apply integral_congr_ae
      filter_upwards [hu] with x hx
      by_cases hxK : x ∈ tsupport (η : E → ℝ)
      · simp only [W,indicator_of_mem (hηΩ hxK),hx,hχ1 x hxK,one_smul]
      · have hf0 : f x = 0 := image_eq_zero_of_notMem_tsupport (fun h => hxK (hs h))
        simp [hf0]
    rw [hkin,hpot]
    exact hweak f hf (hs.trans hηΩ)
  have heq := ProjectKoios.BesselPotentialSpace.weak_eq_schwartzMul_of_smooth_tests b L hW a c hWt u
    g hgc hgK hweakL v
  have hi := ProjectKoios.BesselPotentialSpace.weak_form_continuous_of_compactlySupported_bound b L hW a c hWt u
  have hkin i : (fun x => L i x * conj (D (b i) t x)) =ᵐ[volume]
      (fun x => G i x * conj (D (b i) t x)) := by
    filter_upwards [hLae i,hDt i] with x hx hd
    by_cases hxK : x ∈ tsupport (η : E → ℝ)
    · simp only [hx,hχ1 x hxK,one_smul]
    · have hη0 : η x = 0 := image_eq_zero_of_notMem_tsupport hxK
      simp only [hd,hη0,hDi0 i x hxK,zero_pow (by norm_num : (2 : ℕ) ≠ 0),zero_smul,add_zero,
        map_zero,mul_zero]
  have hpot : (fun x => W x * P u x * conj (P t x)) =ᵐ[volume]
      (fun x => V x * ψ x * conj (P t x)) := by
    filter_upwards [hu,ht] with x hx ht'
    by_cases hxK : x ∈ tsupport (η : E → ℝ)
    · simp only [W,indicator_of_mem (hηΩ hxK),hx,hχ1 x hxK,one_smul]
    · have hη0 : η x = 0 := image_eq_zero_of_notMem_tsupport hxK
      simp [ht',hη0]
  refine ⟨t,ht,hDt,fun i => (hi.1 t i).congr (hkin i),(hi.2.1 t).congr hpot,?_⟩
  calc
    _ = (∑ i, ∫ x, L i x * conj (D (b i) t x)) + (∫ x, W x * P u x * conj (P t x)) := by
      congr 1
      · exact Finset.sum_congr rfl fun i _ => (integral_congr_ae (hkin i)).symm
      · exact (integral_congr_ae hpot).symm
    _ = 0 := heq

/-!
## G. Exact real energy and Garrigue's local gradient-energy estimate

Corrected v7, §2 Step 2, Lemma 2.2(i), proof p. 6, is the direct source. The local gradient-energy
bound is conventionally a Caccioppoli estimate; de Figueiredo–Gossez Lemma 1, equation (8),
pp. 343–344, is the earlier comparison, not a replacement of Garrigue's fixed-form-bound proof.
The exact real energy needs no signs on a and c. Only the uniform absorbed bound uses a < 1 and
c > 0, together with actual B1 mass finiteness. Full derivation and assumption crosswalk:
`GARRIGUE2018-UCP-LEM-012-local-energy-caccioppoli.tex`; source/API audit `AUD-SRC-048`.
-/

section LocalEnergy
open scoped Laplacian

omit [Nontrivial E] in
/--
Admissible weak testing gives the exact real cutoff energy, the ordinary square-Laplacian correction, and form absorption.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-012`.

The original function and its first ordinary weak basis representatives need only compact-local
L² on B1. The constructed v is the actual cutoff H¹ realization, not a global H¹ assumption on ψ.
Every displayed energy term and the complex potential pairing is genuinely integrable. Native
first-order Green identifies A + Re Q with J + L = ∫½Δ(η²)‖ψ‖² and the cutoff kinetic norm with
A − L; the supplied compact-smooth-test form bound then yields (1−a)A ≤ J + (1−a)L + c‖Pv‖².
No signs on a,c or classical derivatives of ψ are needed. The direct source is corrected Garrigue
v7, Lemma 2.2(i), proof p. 6. Complex V is allowed for this norm-controlled supporting identity,
not asserted as a generalization of the whole UCP theorem. Zero dimension is included.
-/
lemma exists_cutoff_energy_identity_of_weak_eq {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0 : E) 1) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0 : E) 1) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0 : E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0 : E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball (0 : E) 1, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      tsupport (f : E → ℂ) ⊆ ball (0 : E) 1 →
      (∑ i, ∫ x, G i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x)) +
        (∫ x, V x * ψ x * conj (f x)) = 0)
    (η : 𝓢(E,ℝ)) (hηc : HasCompactSupport (η : E → ℝ))
    (hηΩ : tsupport (η : E → ℝ) ⊆ ball (0 : E) 1) :
    ∃ v : H^{1}(E,ℂ),
      P v =ᵐ[volume] (fun x => η x • ψ x) ∧
      (∀ i, Integrable (fun x => ‖η x • G i x‖ ^ 2) volume ∧
        Integrable (fun x => ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) volume ∧
        Integrable (fun x => η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2) volume) ∧
      Integrable (fun x => V x * (η x • ψ x) * conj (η x • ψ x)) volume ∧
      (∑ i, ∫ x, ‖η x • G i x‖ ^ 2) +
        RCLike.re (∫ x, V x * (η x • ψ x) * conj (η x • ψ x)) =
          (∑ i, ∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) +
          ∑ i, ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2 ∧
      Integrable (fun x => (1/2 : ℝ) * (Δ (fun y : E => (η y)^2)) x * ‖ψ x‖ ^ 2) volume ∧
      (∑ i, ∫ x, ‖η x • G i x‖ ^ 2) +
        RCLike.re (∫ x, V x * (η x • ψ x) * conj (η x • ψ x)) =
          ∫ x, (1/2 : ℝ) * (Δ (fun y : E => (η y)^2)) x * ‖ψ x‖ ^ 2 ∧
      (∑ i, ‖D (b i) v‖ ^ 2) = (∑ i, ∫ x, ‖η x • G i x‖ ^ 2) -
          ∑ i, ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2 ∧
      (1-a) * (∑ i, ∫ x, ‖η x • G i x‖ ^ 2) ≤
        (∑ i, ∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) +
        (1-a) * (∑ i, ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2) +
        c * ‖P v‖ ^ 2 := by
  classical
  let Ω : TopologicalSpace.Opens E := ⟨ball (0 : E) 1,isOpen_ball⟩
  obtain ⟨v,hv,hDv,hd⟩ := ProjectKoios.Distribution.exists_bessel_one_cutoff_with_green_identity
    Ω b hψ hG hder η hηc hηΩ
  obtain ⟨t,ht,hDt,hKI,hPI,heq⟩ := exists_admissible_cutoff_test_of_weak_eq b hψ hG hder hV a c hform hweak η hηc hηΩ
  have hpoteq : (fun x => V x * ψ x * conj (P t x)) =ᵐ[volume]
      (fun x => V x * (η x • ψ x) * conj (η x • ψ x)) := by
    filter_upwards [ht] with x hx
    rw [hx]
    simp only [Complex.real_smul,Complex.ofReal_pow,map_mul,map_pow,Complex.conj_ofReal]
    ring
  have hpot := hPI.congr hpoteq
  let A i := ∫ x, ‖η x • G i x‖ ^ 2
  let J i := ∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2
  let L i := ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2
  let C i := ∫ x, RCLike.re (inner ℂ (η x • G i x) ((∂_{b i} η : 𝓢(E,ℝ)) x • ψ x))
  have hpoint (i : ι) (x : E) : RCLike.re (G i x * conj ((η x)^2 • G i x +
      (2 * η x * (∂_{b i} η : 𝓢(E,ℝ)) x) • ψ x)) =
      ‖η x • G i x‖ ^ 2 + 2 * RCLike.re (inner ℂ (η x • G i x) ((∂_{b i} η : 𝓢(E,ℝ)) x • ψ x)) := by
    simp only [RCLike.inner_apply,Complex.real_smul,RCLike.re_eq_complex_re,
      norm_mul,Complex.norm_real,Real.norm_eq_abs,mul_pow,sq_abs,
      Complex.mul_re,Complex.mul_im,Complex.conj_re,Complex.conj_im,Complex.ofReal_re,
      Complex.ofReal_im,Complex.add_re,Complex.add_im,← Complex.normSq_eq_norm_sq,Complex.normSq_apply]
    ring
  have hk i : RCLike.re (∫ x, G i x * conj (D (b i) t x)) = A i - J i - L i := by
    rw [← integral_re (hKI i)]
    have hchange : (∫ x, RCLike.re (G i x * conj (D (b i) t x))) = A i + 2 * C i := by
      calc
        _ = ∫ x, ‖η x • G i x‖ ^ 2 + 2 * RCLike.re
            (inner ℂ (η x • G i x) ((∂_{b i} η : 𝓢(E,ℝ)) x • ψ x)) := by
          apply integral_congr_ae
          filter_upwards [hDt i] with x hx
          rw [hx,hpoint]
        _ = _ := by rw [integral_add (hd i).1 ((hd i).2.2.2.1.const_mul 2),integral_const_mul]
    rw [hchange]
    have hg := (hd i).2.2.2.2.1
    change 2 * C i + J i + L i = 0 at hg
    linarith
  have henergy : (∑ i, A i) + RCLike.re (∫ x, V x * (η x • ψ x) * conj (η x • ψ x)) =
      (∑ i, J i) + ∑ i, L i := by
    have hh := congrArg (RCLike.re : ℂ →+ ℝ) heq
    simp only [map_add,map_sum,map_zero] at hh
    rw [integral_congr_ae hpoteq] at hh
    simp_rw [hk,Finset.sum_sub_distrib] at hh
    linarith
  have hnorm : (∑ i, ‖D (b i) v‖ ^ 2) = (∑ i, A i) - ∑ i, L i := by
    rw [← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    have hn := (hd i).2.2.2.2.2
    have hg := (hd i).2.2.2.2.1
    change ‖D (b i) v‖ ^ 2 = A i + 2 * C i + J i at hn
    change 2 * C i + J i + L i = 0 at hg
    linarith
  have hfv := potential_form_bound_on_sobolev_one b hV a c hform v
  have hwae : (fun x => ‖V x‖ * ‖P v x‖ ^ 2) =ᵐ[volume.restrict (ball (0 : E) 1)]
      (fun x => ‖V x‖ * ‖η x • ψ x‖ ^ 2) := by
    filter_upwards [ae_restrict_of_ae hv] with x hx
    rw [hx]
  have hwint := hfv.1.congr hwae
  have hwbound : (∫ x in ball (0 : E) 1, ‖V x‖ * ‖η x • ψ x‖ ^ 2) ≤
      a * (∑ i, ‖D (b i) v‖ ^ 2) + c * ‖P v‖ ^ 2 := by
    rw [← integral_congr_ae hwae]
    exact hfv.2
  have hzero x (hx : x ∉ ball (0 : E) 1) : V x * (η x • ψ x) * conj (η x • ψ x) = 0 := by
    have he : η x = 0 := image_eq_zero_of_notMem_tsupport (fun h => hx (hηΩ h))
    simp [he]
  have hneg : -RCLike.re (∫ x, V x * (η x • ψ x) * conj (η x • ψ x)) ≤
      ∫ x in ball (0 : E) 1, ‖V x‖ * ‖η x • ψ x‖ ^ 2 := by
    calc
      _ = ∫ x in ball (0 : E) 1, -RCLike.re (V x * (η x • ψ x) * conj (η x • ψ x)) := by
        rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hzero,← integral_re hpot.integrableOn,integral_neg]
      _ ≤ _ := integral_mono hpot.re.neg.integrableOn hwint fun x => by
        calc
          _ ≤ ‖V x * (η x • ψ x) * conj (η x • ψ x)‖ :=
            (neg_le_abs _).trans (RCLike.abs_re_le_norm _)
          _ = _ := by simp only [norm_mul,Complex.norm_conj]; ring
  obtain ⟨hLapInt,hLapValue⟩ := ProjectKoios.SchwartzMap.integrable_laplacian_sq_mul_norm_sq
    b η ψ (fun i => (hd i).2.1) (fun i => (hd i).2.2.1)
  refine ⟨v,hv,fun i => ⟨(hd i).1,(hd i).2.1,(hd i).2.2.1⟩,hpot,henergy,hLapInt,
    henergy.trans hLapValue.symm,hnorm,?_⟩
  rw [hnorm] at hwbound
  linarith

omit [Nontrivial E] in
private lemma integral_bound_on_ball {ψ : E → ℂ} {f : E → ℝ} {r q : ℝ}
    (hf : Integrable f volume) (hmass : IntegrableOn (fun x => ‖ψ x‖ ^ 2) (ball (0 : E) r) volume)
    (hz : ∀ x, x ∉ ball (0 : E) r → f x = 0)
    (hb : ∀ x ∈ ball (0 : E) r, f x ≤ q * ‖ψ x‖ ^ 2) :
    (∫ x, f x) ≤ q * ∫ x in ball (0 : E) r, ‖ψ x‖ ^ 2 := by
  calc
    _ = ∫ x in ball (0 : E) r, f x := (setIntegral_eq_integral_of_forall_compl_eq_zero hz).symm
    _ ≤ ∫ x in ball (0 : E) r, q * ‖ψ x‖ ^ 2 :=
      setIntegral_mono_on hf.integrableOn (hmass.const_mul q) measurableSet_ball hb
    _ = _ := integral_const_mul q _

omit [Nontrivial E] in
/--
Garrigue's local gradient-energy estimate holds with one positive constant independent of the small radius.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-013`.

This is the Caccioppoli estimate derived in corrected v7, §2 Step 2, Lemma 2.2(i), proof p. 6:
Σᵢ∫Bᵣ‖Gᵢ‖² ≤ C r⁻²∫B₂ᵣ‖ψ‖² for 0 < r ≤ 1/2. The hypotheses are the same local first weak
representatives and compact-smooth-test equation/form bound as for the exact energy identity,
with a < 1 and c > 0; no extra a ≥ 0 premise is introduced. Actual integrability of ‖ψ‖² on B1
is explicit, since compact-local L² on the open unit ball alone does not supply finite B1 mass
at the endpoint r = 1/2. Ambient H¹-local source regularity can supply this guard. The original
function requires no global L²/H¹ or H², and may be arbitrary outside B1. Zero dimension is
included. This estimate alone is not derivative infinite-order vanishing, Proposition 2.1 or UCP.
-/
lemma exists_caccioppoli_bound_of_weak_eq {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0 : E) 1) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0 : E) 1) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0 : E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0 : E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball (0 : E) 1, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      tsupport (f : E → ℂ) ⊆ ball (0 : E) 1 →
      (∑ i, ∫ x, G i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x)) +
        (∫ x, V x * ψ x * conj (f x)) = 0)
    (ha : a < 1) (hc : 0 < c)
    (hmass : IntegrableOn (fun x => ‖ψ x‖ ^ 2) (ball (0 : E) 1) volume) :
    ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1/2 →
      (∀ i, IntegrableOn (fun x => ‖G i x‖ ^ 2) (ball (0 : E) r) volume) ∧
      (∑ i, ∫ x in ball (0 : E) r, ‖G i x‖ ^ 2) ≤
        C * (r⁻¹)^2 * ∫ x in ball (0 : E) (2*r), ‖ψ x‖ ^ 2 := by
  classical
  obtain ⟨K,hK,hcut⟩ := exists_local_energy_cutoff (E := E)
  let n : ℝ := Fintype.card ι
  let α : ℝ := 1-a
  have hα : 0 < α := by dsimp [α]; linarith
  have hn : 0 ≤ n := Nat.cast_nonneg _
  let C : ℝ := (n*K^2+α*n*K+c+1)/α
  have hC : 0 < C := by dsimp [C]; positivity
  refine ⟨C,hC,?_⟩
  intro r hr hr2
  obtain ⟨η,hηc,hηb,hη1,hηs,hηΩ,hηd⟩ := hcut r hr hr2
  obtain ⟨v,hv,hint,hpot,henergy,_,_,hnorm,habs⟩ :=
    exists_cutoff_energy_identity_of_weak_eq b hψ hG hder hV a c hform hweak η hηc hηΩ
  have hm := hmass.mono_set (ball_subset_ball (by linarith : 2*r ≤ 1))
  let M : ℝ := ∫ x in ball (0 : E) (2*r), ‖ψ x‖ ^ 2
  have hM : 0 ≤ M := integral_nonneg fun x => sq_nonneg _
  have hs : 0 ≤ (r⁻¹)^2 := sq_nonneg _
  have hs1 : 1 ≤ (r⁻¹)^2 := by
    have hh := mul_le_mul_of_nonneg_right (show r ≤ 1 by linarith) (inv_nonneg.mpr hr.le)
    simp only [mul_inv_cancel₀ hr.ne',one_mul] at hh
    nlinarith [sq_nonneg (r⁻¹-1)]
  have hd (j : ℕ) (hj : j ≤ 2) (i : ι) (x : E) :
      ‖(∂^{fun _ : Fin j => b i} η : 𝓢(E,ℝ)) x‖ ≤ K * (r⁻¹)^j := by
    rw [SchwartzMap.iteratedLineDerivOp_eq_iteratedFDeriv]
    calc
      _ ≤ ‖iteratedFDeriv ℝ j (η : E → ℝ) x‖ := by
        simpa only [b.norm_eq_one,Finset.prod_const_one,mul_one] using
          (iteratedFDeriv ℝ j (η : E → ℝ) x).le_opNorm (fun _ => b i)
      _ ≤ _ := hηd j hj x
  have hd1 (i : ι) (x : E) : ‖(∂_{b i} η : 𝓢(E,ℝ)) x‖ ≤ K * r⁻¹ := by
    simpa only [LineDeriv.iteratedLineDerivOp_one,pow_one] using hd 1 (by norm_num) i x
  have hd2 (i : ι) (x : E) : ‖(∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x‖ ≤ K * (r⁻¹)^2 := by
    simpa only [LineDeriv.iteratedLineDerivOp_succ_left,LineDeriv.iteratedLineDerivOp_fin_zero,Fin.tail] using hd 2 (by norm_num) i x
  have hη0 x (hx : x ∉ ball (0 : E) (2*r)) : η x = 0 :=
    image_eq_zero_of_notMem_tsupport (fun h => hx (hηs h))
  have hd0 (i : ι) (x : E) (hx : x ∉ ball (0 : E) (2*r)) : (∂_{b i} η : 𝓢(E,ℝ)) x = 0 :=
    image_eq_zero_of_notMem_tsupport (fun h => hx (hηs (SchwartzMap.tsupport_lineDerivOp_subset (b i) η h)))
  have hJ (i : ι) : (∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) ≤ K^2 * (r⁻¹)^2 * M := by
    apply integral_bound_on_ball (hint i).2.1 hm
    · intro x hx; simp [hd0 i x hx]
    · intro x _
      rw [norm_smul,mul_pow]
      have hh : ‖(∂_{b i} η : 𝓢(E,ℝ)) x‖ ^ 2 ≤ (K*r⁻¹)^2 := by
        nlinarith [hd1 i x,norm_nonneg ((∂_{b i} η : 𝓢(E,ℝ)) x),mul_nonneg hK.le (inv_nonneg.mpr hr.le)]
      calc
        _ ≤ (K*r⁻¹)^2 * ‖ψ x‖ ^ 2 := mul_le_mul_of_nonneg_right hh (sq_nonneg _)
        _ = _ := by ring
  have hL (i : ι) : (∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2) ≤
      K * (r⁻¹)^2 * M := by
    apply integral_bound_on_ball (hint i).2.2 hm
    · intro x hx; simp [hη0 x hx]
    · intro x _
      apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
      calc
        _ ≤ η x * |(∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x| :=
          mul_le_mul_of_nonneg_left (le_abs_self _) (hηb x).1
        _ ≤ 1 * |(∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x| :=
          mul_le_mul_of_nonneg_right (hηb x).2 (abs_nonneg _)
        _ ≤ _ := by simpa only [one_mul,← Real.norm_eq_abs] using hd2 i x
  have hPnorm : ‖P v‖ ^ 2 = ∫ x, ‖η x • ψ x‖ ^ 2 := by
    rw [norm_sq_eq_re_inner (𝕜 := ℂ) (P v),L2.inner_def]
    rw [← integral_re (L2.integrable_inner (𝕜 := ℂ) (P v) (P v))]
    apply integral_congr_ae
    filter_upwards [hv] with x hx
    rw [hx]
    exact (norm_sq_eq_re_inner (𝕜 := ℂ) _).symm
  have hPint : Integrable (fun x => ‖η x • ψ x‖ ^ 2) volume := by
    have hp := hψ.memLp_schwartz_smul_of_hasCompactSupport
      (Ω := (⟨ball (0 : E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E)) η hηc hηΩ
    exact (memLp_two_iff_integrable_sq_norm hp.aestronglyMeasurable).mp hp
  have hPvM : ‖P v‖ ^ 2 ≤ M := by
    rw [hPnorm]
    suffices h : (∫ x, ‖η x • ψ x‖ ^ 2) ≤ 1*M by simpa only [one_mul] using h
    apply integral_bound_on_ball hPint hm
    · intro x hx; simp [hη0 x hx]
    · intro x _
      rw [norm_smul,mul_pow,Real.norm_eq_abs,abs_of_nonneg (hηb x).1]
      have hh : (η x)^2 ≤ 1 := by nlinarith [(hηb x).1,(hηb x).2]
      simpa only [one_mul] using mul_le_mul_of_nonneg_right hh (sq_nonneg ‖ψ x‖)
  have hJsum : (∑ i, ∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) ≤ n*K^2*(r⁻¹)^2*M := by
    simpa only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_assoc] using
      Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => hJ i)
  have hLsum : (∑ i, ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2) ≤ n*K*(r⁻¹)^2*M := by
    simpa only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_assoc] using
      Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => hL i)
  have hupper : α * (∑ i, ∫ x, ‖η x • G i x‖ ^ 2) ≤ (n*K^2+α*n*K+c+1)*(r⁻¹)^2*M := by
    have hl := mul_le_mul_of_nonneg_left hLsum hα.le
    have hp := mul_le_mul_of_nonneg_left (hPvM.trans (by nlinarith : M ≤ (r⁻¹)^2*M)) hc.le
    change α * (∑ i, ∫ x, ‖η x • G i x‖ ^ 2) ≤ _ at habs
    nlinarith [mul_nonneg hs hM]
  have hA : (∑ i, ∫ x, ‖η x • G i x‖ ^ 2) ≤ C*(r⁻¹)^2*M := by
    apply (mul_le_mul_iff_right₀ hα).mp
    calc
      _ ≤ _ := hupper
      _ = _ := by dsimp [C]; field_simp [hα.ne']
  have hinner (i : ι) : (fun x => ‖η x • G i x‖ ^ 2) =ᵐ[volume.restrict (ball (0 : E) r)] (fun x => ‖G i x‖ ^ 2) := by
    filter_upwards [ae_restrict_mem measurableSet_ball] with x hx
    rw [hη1 x (ball_subset_closedBall hx),one_smul]
  refine ⟨fun i => (hint i).1.integrableOn.congr (hinner i),?_⟩
  calc
    _ = ∑ i, ∫ x in ball (0 : E) r, ‖η x • G i x‖ ^ 2 :=
      Finset.sum_congr rfl (fun i _ => (integral_congr_ae (hinner i)).symm)
    _ ≤ ∑ i, ∫ x, ‖η x • G i x‖ ^ 2 := Finset.sum_le_sum fun i _ =>
      setIntegral_le_integral (hint i).1 (Eventually.of_forall fun x => sq_nonneg _)
    _ ≤ _ := hA
end LocalEnergy

/-!
## H. First-derivative infinite-order mass decay

The final implication in corrected v7, Lemma 2.2(i), proof p. 6, chooses an arbitrarily high
input mass order to offset the two powers lost in the uniform energy estimate. No additional
analytic endpoint is assumed. Native real-power multiplication and addition give the exact
radius algebra. Complete proof: `GARRIGUE2018-UCP-LEM-014-gradient-infinite-order-decay.tex`;
all-three-library inspection and source delta: `AUD-SRC-049`.
-/

omit [Nontrivial E] in
/--
Every nonnegative real mass-decay order of a weak solution transfers to its first weak basis derivatives.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-014`.

This is the final implication of corrected v7, §2 Step 2, Lemma 2.2(i), proof p. 6, for the
explicit first-order complex compact-test equation and ordinary local weak representatives.
The proved Caccioppoli constant A is chosen before the order and radius. For desired order k,
use original mass order k+2 and the constant A Bₖ₊₂ 2^(k+2). Actual inner gradient integrability
is retained. A half-unit neighborhood suffices for infinite-order vanishing at the origin;
no integrability of the original gradient on the whole open B1 is silently inferred. The input
mass hypothesis is written for the ordinary local function, not an extra global-L² state class.
No original global L²/H¹/H², a ≥ 0, classical derivative or nontrivial-dimension premise is added.
The actual B1 mass guard remains explicit. This does not prove Proposition 2.1, Lemma 2.2(ii),
alternate equation-encoding compatibility, Carleman, UCP/nonvanishing or electronic HK.
-/
lemma exists_gradient_mass_decay_of_weak_eq {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0 : E) 1) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0 : E) 1) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0 : E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0 : E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball (0 : E) 1, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      tsupport (f : E → ℂ) ⊆ ball (0 : E) 1 →
      (∑ i, ∫ x, G i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x)) +
        (∫ x, V x * ψ x * conj (f x)) = 0)
    (ha : a < 1) (hc : 0 < c)
    (hmass : IntegrableOn (fun x => ‖ψ x‖ ^ 2) (ball (0 : E) 1) volume)
    (hflat : ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1 →
      (∫ x in ball (0 : E) r, ‖ψ x‖ ^ 2) ≤ C * r ^ k) :
    ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1/2 →
      (∀ i, IntegrableOn (fun x => ‖G i x‖ ^ 2) (ball (0 : E) r) volume) ∧
      (∑ i, ∫ x in ball (0 : E) r, ‖G i x‖ ^ 2) ≤ C * r ^ k := by
  obtain ⟨A,hA,hbound⟩ := exists_caccioppoli_bound_of_weak_eq b hψ hG hder hV a c hform hweak ha hc hmass
  intro k hk
  obtain ⟨B,hB,hdecay⟩ := hflat (k+2) (by linarith)
  refine ⟨A*B*(2:ℝ)^(k+2),mul_pos (mul_pos hA hB) (Real.rpow_pos_of_pos (by norm_num) _),?_⟩
  intro r hr hr2
  obtain ⟨hInt,hgrad⟩ := hbound r hr hr2
  refine ⟨hInt,hgrad.trans ?_⟩
  calc
    _ ≤ A*(r⁻¹)^2*(B*(2*r)^(k+2)) :=
      mul_le_mul_of_nonneg_left (hdecay (2*r) (by positivity) (by linarith))
        (mul_nonneg hA.le (sq_nonneg _))
    _ = A*B*(2:ℝ)^(k+2)*r^k := by
      rw [Real.mul_rpow (by norm_num : (0:ℝ) ≤ 2) hr.le,Real.rpow_add hr,Real.rpow_two]
      field_simp [hr.ne']

/-!
## I. Critical Sobolev on actual local cutoffs

Corrected v7, §2 Step 1, Proposition 2.1, p. 5 adapts de Figueiredo–Gossez Proposition 3. Its
proof uses the scaled Sobolev mechanism, pp. 344–345, in dimensions at least three. Native smooth
GNS has now been extended to actual H¹ inputs in the reusable SobolevInequality staging subject.
Here it is applied to the constructed cutoff, never to an uncut function assigned a zero trace.
The exact local Green correction identifies the kinetic term. Full four-result proof companion:
`GARRIGUE2018-UCP-LEM-015-critical-sobolev-cutoff.tex`; pinned libraries and source delta:
`AUD-SRC-050`. The positive-measure reduction is still not assembled.
-/

open scoped NNReal ENNReal

omit [Nontrivial E] in
/--
Actual local weak cutoffs satisfy the critical Sobolev bound with their nonnegative kinetic correction.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-015`.

For n > 2 and positive critical q, one constant precedes every real compact smooth cutoff supported
inside B1. The constructed H¹ element realizes ηψ; its actual Lq membership, q-power integrability
and individual energy/correction integrability are returned. The exact kinetic norm is A−L ≥ 0,
where A = Σ∫‖ηGᵢ‖² and L = Σ∫ηDᵢ²η‖ψ‖². No potential, PDE, global L²/H¹/H² of the original
function, classical derivative, original zero boundary trace or assumed Sobolev endpoint is used.
This is a dimension-restricted prerequisite of corrected v7 Proposition 2.1, not that proposition,
a density-point consequence, the remaining quantitative mass estimate, or UCP/nonvanishing.
-/
lemma exists_cutoff_critical_sobolev_bound {ι : Type*} [Fintype ι] (b : OrthonormalBasis ι ℝ E) {q : ℝ≥0} (hq : 0 < q)
    (hn : 2 < Module.finrank ℝ E)
    (hcrit : (q:ℝ)⁻¹ = (2:ℝ)⁻¹ - (Module.finrank ℝ E:ℝ)⁻¹)
    {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0:E) 1) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0:E) 1) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0:E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0:E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤) :
    ∃ C : ℝ, 0 < C ∧ ∀ η : 𝓢(E,ℝ), HasCompactSupport (η:E→ℝ) →
      tsupport (η:E→ℝ) ⊆ ball (0:E) 1 →
      ∃ v : H^{1}(E,ℂ),
        ProjectKoios.BesselPotentialSpace.toL2CLM v =ᵐ[volume] (fun x => η x • ψ x) ∧
        MemLp (fun x => η x • ψ x) (q:ℝ≥0∞) volume ∧
        Integrable (fun x => ‖η x • ψ x‖^(q:ℝ)) volume ∧
        (∀ i, Integrable (fun x => ‖η x • G i x‖^2) volume ∧
          Integrable (fun x => η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖^2) volume) ∧
        (∑ i, ‖ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM (b i) v‖^2) =
          (∑ i, ∫ x, ‖η x • G i x‖^2) -
            ∑ i, ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖^2 ∧
        0 ≤ (∑ i, ∫ x, ‖η x • G i x‖^2) -
            ∑ i, ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖^2 ∧
        (∫ x, ‖η x • ψ x‖^(q:ℝ)) ≤
          (C * Real.sqrt ((∑ i, ∫ x, ‖η x • G i x‖^2) -
            ∑ i, ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖^2))^(q:ℝ) := by
  obtain ⟨C,hC,hSob⟩ := ProjectKoios.BesselPotentialSpace.exists_critical_sobolev_bound
    (F := ℂ) b hq hn hcrit
  refine ⟨C,hC,?_⟩
  intro η hηc hηΩ
  obtain ⟨v,hv,_,hd⟩ := ProjectKoios.Distribution.exists_bessel_one_cutoff_with_green_identity
    ⟨ball (0:E) 1,isOpen_ball⟩ b hψ hG hder η hηc hηΩ
  have hnrm : (∑ i, ‖ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM (b i) v‖^2) =
      (∑ i, ∫ x, ‖η x • G i x‖^2) -
        ∑ i, ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖^2 := by
    rw [← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    have hg := (hd i).2.2.2.2.1
    have he := (hd i).2.2.2.2.2
    linarith
  have heq : (fun x => ‖ProjectKoios.BesselPotentialSpace.toL2CLM v x‖^(q:ℝ)) =ᵐ[volume]
      (fun x => ‖η x • ψ x‖^(q:ℝ)) := hv.mono fun x hx => congrArg (fun z : ℂ => ‖z‖^(q:ℝ)) hx
  obtain ⟨hm,hi,hb⟩ := hSob v
  refine ⟨v,hv,(memLp_congr_ae hv).mp hm,hi.congr heq,fun i => ⟨(hd i).1,(hd i).2.2.1⟩,hnrm,?_,?_⟩
  · rw [← hnrm]; exact Finset.sum_nonneg fun i _ => sq_nonneg _
  · rw [← integral_congr_ae heq,← hnrm]; exact hb

/-!
## J. Uniform cutoff kinetic control

The exact source energy and norm identities cancel the signed correction: with α = 1−a > 0,
α(A−L) ≤ J+c‖Pv‖². No sign of L or a ≥ 0 is required. Quantitative cutoff support and first
derivative bounds give one positive constant before every 0 < r ≤ 1/2. Direct energy source:
corrected v7, Lemma 2.2(i), proof p. 6; this supplies the kinetic input to the Sobolev/Hölder
mechanism of Proposition 2.1, p. 5, compared with de Figueiredo–Gossez Proposition 3 proof p. 344.
Full proof: `GARRIGUE2018-UCP-LEM-016-cutoff-kinetic-zero-set-holder.tex`; `AUD-SRC-051`.
-/

omit [Nontrivial E] in
/--
Actual cutoff H¹ kinetic norms have one positive uniform bound by doubled-ball mass.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-016`.

The original function remains weak-local, without global L²/H¹/H² or classical derivatives.
With a < 1,c > 0 and actual B1 mass, the exact A−L kinetic identity cancels the signed correction
from the proved absorption inequality. No L ≥ 0 or a ≥ 0 assumption is introduced. The constant
precedes the radius, and the returned cutoff retains strict B₂ᵣ/B1 support and equality on the
inner closed ball. The actual original-function mass bound and actual H¹ realization are returned.
Zero dimension and arbitrary outside values are allowed; the B1 mass guard remains at r = 1/2.
-/
lemma exists_cutoff_kinetic_bound_of_weak_eq {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0 : E) 1) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0 : E) 1) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0 : E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0 : E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball (0 : E) 1, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      tsupport (f : E → ℂ) ⊆ ball (0 : E) 1 →
      (∑ i, ∫ x, G i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x)) +
        (∫ x, V x * ψ x * conj (f x)) = 0)
    (ha : a < 1) (hc : 0 < c)
    (hmass : IntegrableOn (fun x => ‖ψ x‖ ^ 2) (ball (0 : E) 1) volume) :
    ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1/2 →
      ∃ η : 𝓢(E,ℝ), ∃ v : H^{1}(E,ℂ),
        HasCompactSupport (η:E→ℝ) ∧ (∀ x, 0 ≤ η x ∧ η x ≤ 1) ∧
        (∀ x ∈ closedBall (0:E) r, η x = 1) ∧
        tsupport (η:E→ℝ) ⊆ ball (0:E) (2*r) ∧ tsupport (η:E→ℝ) ⊆ ball (0:E) 1 ∧
        P v =ᵐ[volume] (fun x => η x • ψ x) ∧
        ‖P v‖^2 ≤ ∫ x in ball (0:E) (2*r), ‖ψ x‖^2 ∧
        (∑ i, ‖D (b i) v‖^2) ≤ C*(r⁻¹)^2*∫ x in ball (0:E) (2*r), ‖ψ x‖^2 := by
  classical
  obtain ⟨K,hK,hcut⟩ := exists_local_energy_cutoff (E := E)
  let n : ℝ := Fintype.card ι
  let α : ℝ := 1-a
  have hα : 0 < α := by dsimp [α]; linarith
  have hn : 0 ≤ n := Nat.cast_nonneg _
  let C : ℝ := (n*K^2+c+1)/α
  have hC : 0 < C := by dsimp [C]; positivity
  refine ⟨C,hC,?_⟩
  intro r hr hr2
  obtain ⟨η,hηc,hηb,hη1,hηs,hηΩ,hηd⟩ := hcut r hr hr2
  obtain ⟨v,hv,hint,hpot,henergy,_,_,hnorm,habs⟩ :=
    exists_cutoff_energy_identity_of_weak_eq b hψ hG hder hV a c hform hweak η hηc hηΩ
  have hm := hmass.mono_set (ball_subset_ball (by linarith : 2*r ≤ 1))
  let M : ℝ := ∫ x in ball (0 : E) (2*r), ‖ψ x‖ ^ 2
  have hM : 0 ≤ M := integral_nonneg fun x => sq_nonneg _
  have hs : 0 ≤ (r⁻¹)^2 := sq_nonneg _
  have hs1 : 1 ≤ (r⁻¹)^2 := by
    have hh := mul_le_mul_of_nonneg_right (show r ≤ 1 by linarith) (inv_nonneg.mpr hr.le)
    simp only [mul_inv_cancel₀ hr.ne',one_mul] at hh
    nlinarith [sq_nonneg (r⁻¹-1)]
  have hd (j : ℕ) (hj : j ≤ 2) (i : ι) (x : E) :
      ‖(∂^{fun _ : Fin j => b i} η : 𝓢(E,ℝ)) x‖ ≤ K * (r⁻¹)^j := by
    rw [SchwartzMap.iteratedLineDerivOp_eq_iteratedFDeriv]
    calc
      _ ≤ ‖iteratedFDeriv ℝ j (η : E → ℝ) x‖ := by
        simpa only [b.norm_eq_one,Finset.prod_const_one,mul_one] using
          (iteratedFDeriv ℝ j (η : E → ℝ) x).le_opNorm (fun _ => b i)
      _ ≤ _ := hηd j hj x
  have hd1 (i : ι) (x : E) : ‖(∂_{b i} η : 𝓢(E,ℝ)) x‖ ≤ K * r⁻¹ := by
    simpa only [LineDeriv.iteratedLineDerivOp_one,pow_one] using hd 1 (by norm_num) i x
  have hη0 x (hx : x ∉ ball (0 : E) (2*r)) : η x = 0 :=
    image_eq_zero_of_notMem_tsupport (fun h => hx (hηs h))
  have hd0 (i : ι) (x : E) (hx : x ∉ ball (0 : E) (2*r)) : (∂_{b i} η : 𝓢(E,ℝ)) x = 0 :=
    image_eq_zero_of_notMem_tsupport (fun h => hx (hηs (SchwartzMap.tsupport_lineDerivOp_subset (b i) η h)))
  have hJ (i : ι) : (∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) ≤ K^2 * (r⁻¹)^2 * M := by
    apply integral_bound_on_ball (hint i).2.1 hm
    · intro x hx; simp [hd0 i x hx]
    · intro x _
      rw [norm_smul,mul_pow]
      have hh : ‖(∂_{b i} η : 𝓢(E,ℝ)) x‖ ^ 2 ≤ (K*r⁻¹)^2 := by
        nlinarith [hd1 i x,norm_nonneg ((∂_{b i} η : 𝓢(E,ℝ)) x),mul_nonneg hK.le (inv_nonneg.mpr hr.le)]
      calc
        _ ≤ (K*r⁻¹)^2 * ‖ψ x‖ ^ 2 := mul_le_mul_of_nonneg_right hh (sq_nonneg _)
        _ = _ := by ring
  have hPnorm : ‖P v‖ ^ 2 = ∫ x, ‖η x • ψ x‖ ^ 2 := by
    rw [norm_sq_eq_re_inner (𝕜 := ℂ) (P v),L2.inner_def]
    rw [← integral_re (L2.integrable_inner (𝕜 := ℂ) (P v) (P v))]
    apply integral_congr_ae
    filter_upwards [hv] with x hx
    rw [hx]
    exact (norm_sq_eq_re_inner (𝕜 := ℂ) _).symm
  have hPint : Integrable (fun x => ‖η x • ψ x‖ ^ 2) volume := by
    have hp := hψ.memLp_schwartz_smul_of_hasCompactSupport
      (Ω := (⟨ball (0 : E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E)) η hηc hηΩ
    exact (memLp_two_iff_integrable_sq_norm hp.aestronglyMeasurable).mp hp
  have hPvM : ‖P v‖ ^ 2 ≤ M := by
    rw [hPnorm]
    suffices h : (∫ x, ‖η x • ψ x‖ ^ 2) ≤ 1*M by simpa only [one_mul] using h
    apply integral_bound_on_ball hPint hm
    · intro x hx; simp [hη0 x hx]
    · intro x _
      rw [norm_smul,mul_pow,Real.norm_eq_abs,abs_of_nonneg (hηb x).1]
      have hh : (η x)^2 ≤ 1 := by nlinarith [(hηb x).1,(hηb x).2]
      simpa only [one_mul] using mul_le_mul_of_nonneg_right hh (sq_nonneg ‖ψ x‖)
  have hJsum : (∑ i, ∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) ≤ n*K^2*(r⁻¹)^2*M := by
    simpa only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_assoc] using
      Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => hJ i)
  have hkin : α * (∑ i, ‖D (b i) v‖^2) ≤
      (∑ i, ∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖^2) + c*‖P v‖^2 := by
    rw [hnorm]
    dsimp only [α]
    nlinarith [habs]
  have hupper : α * (∑ i, ‖D (b i) v‖^2) ≤ (n*K^2+c+1)*(r⁻¹)^2*M := by
    have hp := mul_le_mul_of_nonneg_left (hPvM.trans (by nlinarith : M ≤ (r⁻¹)^2*M)) hc.le
    nlinarith [mul_nonneg hs hM]
  have hbound : (∑ i, ‖D (b i) v‖^2) ≤ C*(r⁻¹)^2*M := by
    apply (mul_le_mul_iff_right₀ hα).mp
    calc
      _ ≤ _ := hupper
      _ = _ := by dsimp [C]; field_simp [hα.ne']
  exact ⟨η,v,hηc,hηb,hη1,hηs,hηΩ,hv,hPvM,hbound⟩

/-!
## K. Critical a.e. zero-set mass comparison

Native finite-set exponent comparison is Hölder's inequality with the finite measure factor.
Apply it to the same actual cutoff state as the kinetic estimate, using the proved H¹ Sobolev
bound. For critical q, 1−2/q = 2/n. The result keeps the source radii r and 2r, a constant before
both the zero set and radius, actual mass integrability, and only a.e. vanishing. The relative
volume/density-point step and dyadic iteration have not yet been assembled.
-/

omit [Nontrivial E] in
/--
For n > 2, measurable a.e. zero sets give a uniform critical doubled-radius mass bound.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-017`.

With the same local weak equation, norm-potential form bound, a < 1,c > 0 and explicit actual B1
mass, one positive C precedes every measurable Z on which ψ is zero a.e. and every 0 < r ≤ 1/2.
The conclusion is M(r) ≤ C vol(Bᵣ minus Z)^(2/n) r⁻² M(2r), with actual inner mass integrability.
The positive finite critical q is supplied with its relation; q > 2 is proved, not added.
No pointwise-zero representative, global original regularity, zero boundary trace or assumed
Sobolev/energy endpoint is used. This is the Hölder/energy mechanism in corrected v7 Proposition
2.1 and de Figueiredo–Gossez Proposition 3 proof p. 344, not density-point selection, translated
assembly, dyadic decay, the full proposition in all dimensions, or UCP/nonvanishing.
-/
lemma exists_zero_set_mass_bound_of_weak_eq {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) {q : ℝ≥0} (hq : 0 < q)
    (hn : 2 < Module.finrank ℝ E)
    (hcrit : (q:ℝ)⁻¹ = (2:ℝ)⁻¹ - (Module.finrank ℝ E:ℝ)⁻¹)
    {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0:E) 1) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0:E) 1) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0:E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0:E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      (∫ x in ball (0:E) 1, ‖V x‖*‖f x‖^2) ≤
        a*∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      tsupport (f:E→ℂ) ⊆ ball (0:E) 1 →
      (∑ i, ∫ x, G i x*conj ((∂_{b i} f : 𝓢(E,ℂ)) x))+(∫ x, V x*ψ x*conj (f x)) = 0)
    (ha : a < 1) (hc : 0 < c)
    (hmass : IntegrableOn (fun x => ‖ψ x‖^2) (ball (0:E) 1) volume) :
    ∃ C : ℝ, 0 < C ∧ ∀ Z : Set E, MeasurableSet Z → ψ =ᵐ[volume.restrict Z] 0 →
      ∀ r : ℝ, 0 < r → r ≤ 1/2 →
        IntegrableOn (fun x => ‖ψ x‖^2) (ball (0:E) r) volume ∧
        (∫ x in ball (0:E) r, ‖ψ x‖^2) ≤
          C*(volume (ball (0:E) r \ Z)).toReal^(2/(Module.finrank ℝ E:ℝ)) *
            (r⁻¹)^2 * ∫ x in ball (0:E) (2*r), ‖ψ x‖^2 := by
  obtain ⟨K,hK,hcut⟩ := exists_cutoff_kinetic_bound_of_weak_eq b hψ hG hder hV a c hform hweak ha hc hmass
  obtain ⟨S,hS,hSob⟩ := ProjectKoios.BesselPotentialSpace.exists_critical_sobolev_bound (F := ℂ) b hq hn hcrit
  refine ⟨S^2*K,mul_pos (sq_pos_of_pos hS) hK,?_⟩
  intro Z hZ hzero r hr hr2
  obtain ⟨η,v,_,_,hη1,_,_,hv,_,hkin⟩ := hcut r hr hr2
  obtain ⟨hmq,hqInt,hqBound⟩ := hSob v
  have hqpos : 0 < (q:ℝ) := by exact_mod_cast hq
  have hdpos : 0 < (Module.finrank ℝ E:ℝ) := by exact_mod_cast (lt_trans (by norm_num : (0:ℕ)<2) hn)
  have hq2 : (2:ℝ≥0) ≤ q := by
    have hlt : (q:ℝ)⁻¹ < (2:ℝ)⁻¹ := by linarith [inv_pos.mpr hdpos]
    have hh := (inv_lt_inv₀ hqpos (by norm_num : (0:ℝ)<2)).mp hlt
    exact_mod_cast hh.le
  have htheta : 1-2/(q:ℝ) = 2/(Module.finrank ℝ E:ℝ) := by
    rw [div_eq_mul_inv,hcrit,div_eq_mul_inv]
    ring
  have hlp : lpNorm (P v) (q:ℝ≥0∞) volume ≤ S*Real.sqrt (∑ i, ‖D (b i) v‖^2) := by
    rw [lpNorm_nnreal_eq_integral_norm_rpow hq.ne' hmq.aestronglyMeasurable]
    calc
      _ ≤ ((S*Real.sqrt (∑ i, ‖D (b i) v‖^2))^(q:ℝ))^((q:ℝ)⁻¹) :=
        Real.rpow_le_rpow (integral_nonneg fun x => Real.rpow_nonneg (norm_nonneg _) _) hqBound (inv_nonneg.mpr hqpos.le)
      _ = _ := by
        rw [← Real.rpow_mul (mul_nonneg hS.le (Real.sqrt_nonneg _)),mul_inv_cancel₀ hqpos.ne',Real.rpow_one]
  have hKnonneg : 0 ≤ ∑ i, ‖D (b i) v‖^2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hlpsq : (lpNorm (P v) (q:ℝ≥0∞) volume)^2 ≤ S^2*(∑ i, ‖D (b i) v‖^2) := by
    calc
      _ ≤ (S*Real.sqrt (∑ i, ‖D (b i) v‖^2))^2 :=
        (sq_le_sq₀ lpNorm_nonneg (mul_nonneg hS.le (Real.sqrt_nonneg _))).mpr hlp
      _ = _ := by rw [mul_pow,Real.sq_sqrt hKnonneg]
  have hvzero : (P v : E→ℂ) =ᵐ[volume.restrict Z] 0 := by
    filter_upwards [ae_restrict_of_ae hv,hzero] with x hx hz
    simp only [hx,hz,Pi.zero_apply,smul_zero]
  have hfin : volume (ball (0:E) r) ≠ ⊤ := ne_top_of_le_ne_top
    (isCompact_closedBall (0:E) r).measure_ne_top (measure_mono ball_subset_closedBall)
  obtain ⟨_,hHolder⟩ := ProjectKoios.MeasureTheory.integral_sq_norm_le_measure_sdiff_rpow_mul_lpNorm_sq
    hq2 hmq hfin hZ hvzero
  have hmassEq : (∫ x in ball (0:E) r, ‖ψ x‖^2) = ∫ x in ball (0:E) r, ‖P v x‖^2 := by
    apply integral_congr_ae
    filter_upwards [ae_restrict_of_ae hv,ae_restrict_mem measurableSet_ball] with x hx hxr
    rw [hx,hη1 x (ball_subset_closedBall hxr),one_smul]
  refine ⟨hmass.mono_set (ball_subset_ball (by linarith : r ≤ 1)),?_⟩
  rw [hmassEq]
  rw [htheta] at hHolder
  calc
    _ ≤ _ := hHolder
    _ ≤ (volume (ball (0:E) r \ Z)).toReal^(2/(Module.finrank ℝ E:ℝ)) *
        (S^2*(K*(r⁻¹)^2*∫ x in ball (0:E) (2*r), ‖ψ x‖^2)) :=
      mul_le_mul_of_nonneg_left
        (hlpsq.trans (mul_le_mul_of_nonneg_left hkin (sq_nonneg _)))
        (Real.rpow_nonneg ENNReal.toReal_nonneg _)
    _ = _ := by ring

/-!
## L. Relative complement-volume control

Native closed-ball Haar scaling cancels the critical radius factor. Only inclusion of the open
complement in the closed complement is used, not boundary equality. The unit-ball measure is
proved positive and finite, and the chosen source constant precedes Z, ε and r. This is the
relative-volume step underlying de Figueiredo–Gossez (10), p. 344, adapted to corrected Garrigue
v7 Proposition 2.1 p. 5 with its proved fixed-a energy input. Full exposition: `AUD-SRC-052` and
`GARRIGUE2018-UCP-LEM-018-relative-volume-density-contraction.tex`.
-/

open scoped Topology

omit [Nontrivial E] in
/--
Critical weak-local zero-set mass is controlled by a relative closed-ball complement threshold.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-018`.

For n > 2, the positive constant precedes the measurable a.e. zero set, nonnegative ε and
0 < r ≤ 1/2. A closed-ball complement bound gives M(r) ≤ C ε^(2/n) M(2r), with actual inner mass
integrability. The proof uses the already proved same-witness energy/Sobolev/Hölder estimate and
native Haar scaling. No open/closed boundary equality, a ≥ 0, original global regularity, zero
trace, pointwise vanishing or assumed density/decay endpoint is introduced. Actual B1 mass remains
explicit at the endpoint. This relative comparison is not Proposition 2.1 or UCP.
-/
lemma exists_relative_zero_set_mass_bound_of_weak_eq {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) {q : ℝ≥0} (hq : 0 < q)
    (hn : 2 < Module.finrank ℝ E)
    (hcrit : (q:ℝ)⁻¹ = (2:ℝ)⁻¹ - (Module.finrank ℝ E:ℝ)⁻¹)
    {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0:E) 1) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0:E) 1) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0:E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0:E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      (∫ x in ball (0:E) 1, ‖V x‖*‖f x‖^2) ≤
        a*∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      tsupport (f:E→ℂ) ⊆ ball (0:E) 1 →
      (∑ i, ∫ x, G i x*conj ((∂_{b i} f : 𝓢(E,ℂ)) x))+(∫ x, V x*ψ x*conj (f x)) = 0)
    (ha : a < 1) (hc : 0 < c)
    (hmass : IntegrableOn (fun x => ‖ψ x‖^2) (ball (0:E) 1) volume) :
    ∃ C : ℝ, 0 < C ∧ ∀ Z : Set E, MeasurableSet Z → ψ =ᵐ[volume.restrict Z] 0 →
      ∀ ε : ℝ, 0 ≤ ε → ∀ r : ℝ, 0 < r → r ≤ 1/2 →
        (volume (closedBall (0:E) r \ Z)).toReal ≤ ε*(volume (closedBall (0:E) r)).toReal →
        IntegrableOn (fun x => ‖ψ x‖^2) (ball (0:E) r) volume ∧
        (∫ x in ball (0:E) r, ‖ψ x‖^2) ≤ C*ε^(2/(Module.finrank ℝ E:ℝ)) * ∫ x in ball (0:E) (2*r), ‖ψ x‖^2 := by
  obtain ⟨K,hK,hbound⟩ := exists_zero_set_mass_bound_of_weak_eq b hq hn hcrit hψ hG hder hV a c hform hweak ha hc hmass
  have hν : 0 < (volume (closedBall (0:E) 1)).toReal :=
    ENNReal.toReal_pos (Metric.measure_closedBall_pos volume (0:E) zero_lt_one).ne' measure_closedBall_lt_top.ne
  refine ⟨K*(volume (closedBall (0:E) 1)).toReal^(2/(Module.finrank ℝ E:ℝ)),
    mul_pos hK (Real.rpow_pos_of_pos hν _),?_⟩
  intro Z hZ hz ε hε r hr hr2 hsmall
  obtain ⟨hm,hb⟩ := hbound Z hZ hz r hr hr2
  have hf := ProjectKoios.MeasureTheory.critical_measure_factor_le_of_closedBall_sdiff_le
    volume (lt_trans (by norm_num : (0:ℕ) < 2) hn) (0:E) hr hε hsmall
  have hM : 0 ≤ ∫ x in ball (0:E) (2*r), ‖ψ x‖^2 := integral_nonneg fun _ => sq_nonneg _
  refine ⟨hm,hb.trans ?_⟩
  calc
    _ = K*((volume (ball (0:E) r \ Z)).toReal^(2/(Module.finrank ℝ E:ℝ))*(r⁻¹)^2) *
        (∫ x in ball (0:E) (2*r), ‖ψ x‖^2) := by ring
    _ ≤ K*((volume (closedBall (0:E) 1)).toReal^(2/(Module.finrank ℝ E:ℝ))*ε^(2/(Module.finrank ℝ E:ℝ))) *
        (∫ x in ball (0:E) (2*r), ‖ψ x‖^2) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hf hK.le) hM
    _ = _ := by ring

/-!
## M. Arbitrarily small mass doubling at a fixed origin density point

Native Haar density selects one fixed point in any measurable positive-measure set; generic
`exists_radius_measure_closedBall_sdiff_le` gives all complement thresholds there. The result
below assumes the origin is such a density point and proves every positive mass contraction,
choosing a radius before all tested radii. Transporting the PDE/form hypotheses to a selected
point and finite dyadic decay have not been proved and are not assumed as a package.
-/

omit [Nontrivial E] in
/--
An a.e. zero set of density one at the fixed origin gives every positive small-scale mass contraction.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-019`.

With the preceding weak-local hypotheses and n > 2, for each κ > 0 there is 0 < ρ ≤ 1/2 before
all 0 < r ≤ ρ, giving actual inner mass integrability and M(r) ≤ κ M(2r). The origin is fixed
before κ and supplied with the native closed-ball density limit, not a pointwise zero value.
The proof derives the threshold (κ/C)^(n/2), invokes the proved density threshold bridge, and
uses the relative-volume estimate. No infinite-order or dyadic endpoint is assumed. A selected
non-origin point still needs actual translated weak/domain/form transport; no original global
regularity or boundary trace is added. This is not full Proposition 2.1 or UCP/nonvanishing.
-/
lemma exists_arbitrarily_small_mass_doubling_of_density {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) {q : ℝ≥0} (hq : 0 < q)
    (hn : 2 < Module.finrank ℝ E)
    (hcrit : (q:ℝ)⁻¹ = (2:ℝ)⁻¹ - (Module.finrank ℝ E:ℝ)⁻¹)
    {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0:E) 1) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0:E) 1) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0:E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0:E) 1,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      (∫ x in ball (0:E) 1, ‖V x‖*‖f x‖^2) ≤
        a*∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      tsupport (f:E→ℂ) ⊆ ball (0:E) 1 →
      (∑ i, ∫ x, G i x*conj ((∂_{b i} f : 𝓢(E,ℂ)) x))+(∫ x, V x*ψ x*conj (f x)) = 0)
    (ha : a < 1) (hc : 0 < c)
    (hmass : IntegrableOn (fun x => ‖ψ x‖^2) (ball (0:E) 1) volume)
    {Z : Set E} (hZ : MeasurableSet Z) (hz : ψ =ᵐ[volume.restrict Z] 0)
    (hd : Tendsto (fun r : ℝ => volume (Z ∩ closedBall (0:E) r) / volume (closedBall (0:E) r)) (𝓝[>] 0) (𝓝 1)) :
    ∀ κ : ℝ, 0 < κ → ∃ ρ : ℝ, 0 < ρ ∧ ρ ≤ 1/2 ∧ ∀ r : ℝ, 0 < r → r ≤ ρ →
      IntegrableOn (fun x => ‖ψ x‖^2) (ball (0:E) r) volume ∧
      (∫ x in ball (0:E) r, ‖ψ x‖^2) ≤ κ*(∫ x in ball (0:E) (2*r), ‖ψ x‖^2) := by
  obtain ⟨C,hC,hrel⟩ := exists_relative_zero_set_mass_bound_of_weak_eq b hq hn hcrit hψ hG hder hV a c hform hweak ha hc hmass
  intro κ hκ
  let p : ℝ := 2/(Module.finrank ℝ E:ℝ)
  have hp : 0 < p := by dsimp [p]; exact div_pos (by norm_num) (by exact_mod_cast lt_trans (by norm_num : (0:ℕ)<2) hn)
  let ε : ℝ := (κ/C)^(p⁻¹)
  have hε : 0 < ε := Real.rpow_pos_of_pos (div_pos hκ hC) _
  have heq : C*ε^p = κ := by
    dsimp only [ε]
    rw [← Real.rpow_mul (div_pos hκ hC).le,inv_mul_cancel₀ hp.ne',Real.rpow_one]
    field_simp
  obtain ⟨ρ,hρ,hρ2,hsmall⟩ := ProjectKoios.MeasureTheory.exists_radius_measure_closedBall_sdiff_le volume hZ hd ε hε
  refine ⟨ρ,hρ,hρ2,?_⟩
  intro r hr hrρ
  obtain ⟨hm,hb⟩ := hrel Z hZ hz ε hε.le r hr (hrρ.trans hρ2) (hsmall r hr hrρ)
  change (∫ x in ball (0:E) r, ‖ψ x‖^2) ≤ (C*ε^p)*(∫ x in ball (0:E) (2*r), ‖ψ x‖^2) at hb
  rw [heq] at hb
  exact ⟨hm,hb⟩

/-!
## N. Variable form window without changing coordinates

These new supporting declarations preserve the established unit-ball interfaces. The radius
belongs to the origin-centered form window; the actual cutoff center below is independent.
Original functions and ordinary weak derivatives remain in their original coordinates.
-/

section CenteredPositiveMeasure
open scoped Laplacian

omit [Nontrivial E] in
/--
A compact-smooth form bound on an arbitrary origin ball extends to actual H¹ states.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-020`.

The indicator weight is genuinely integrable against compact tests before guarded closure.
No sign premise on a or c, original global L², or continuation conclusion is introduced.
-/
lemma potential_form_bound_on_sobolev_one_on_ball {ι : Type*} [Fintype ι] (R : ℝ)
    (b : OrthonormalBasis ι ℝ E) {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball (0 : E) R, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (u : H^{1}(E,ℂ)) :
    IntegrableOn (fun x => ‖V x‖ * ‖ProjectKoios.BesselPotentialSpace.toL2CLM u x‖ ^ 2)
      (ball (0 : E) R) volume ∧
      (∫ x in ball (0 : E) R, ‖V x‖ * ‖ProjectKoios.BesselPotentialSpace.toL2CLM u x‖ ^ 2) ≤
        a * ∑ i, ‖ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM (b i) u‖ ^ 2 +
        c * ‖ProjectKoios.BesselPotentialSpace.toL2CLM u‖ ^ 2 := by
  let w : E → ℝ := (ball (0 : E) R).indicator (fun x => ‖V x‖)
  have hw : AEStronglyMeasurable w volume := hV.aestronglyMeasurable.norm.indicator measurableSet_ball
  have hmul (f : E → ℂ) : (fun x => w x * ‖f x‖ ^ 2) =
      (ball (0 : E) R).indicator (fun x => ‖V x‖ * ‖f x‖ ^ 2) := by
    ext x
    by_cases hx : x ∈ ball (0 : E) R <;> simp [w, hx]
  have ht : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      Integrable (fun x => w x * ‖f x‖ ^ 2) volume ∧
      (∫ x, w x * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2 := by
    intro f hf
    rw [hmul f]
    refine ⟨?_, ?_⟩
    · apply (integrable_indicator_iff measurableSet_ball).mpr
      exact (_root_.MeasureTheory.IntegrableOn.mul_continuousOn
        (hV.integrableOn_isCompact (isCompact_closedBall (0 : E) R)).norm
        (f.continuous.norm.pow 2).continuousOn (isCompact_closedBall (0 : E) R)).mono_set
        ball_subset_closedBall
    · simpa only [integral_indicator measurableSet_ball] using hform f hf
  have h := ProjectKoios.BesselPotentialSpace.integral_weight_mul_sq_norm_le_of_compactlySupported_bound
    b hw (Eventually.of_forall fun x => by
      by_cases hx : x ∈ ball (0 : E) R
      · simpa only [w, indicator_of_mem hx] using norm_nonneg (V x)
      · simp [w, hx]) a c ht u
  rw [hmul (ProjectKoios.BesselPotentialSpace.toL2CLM u), integrable_indicator_iff measurableSet_ball,
    integral_indicator measurableSet_ball] at h
  exact h

omit [Nontrivial E] in
/--
The actual η²ψ test is admissible in any positive origin-ball form window.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-021`.

Native cutoff realization, compact-smooth density and genuine complex-pairing continuity prove
admissibility. Localized coefficients are not identified with a homogeneous global cutoff PDE.
Complex potentials occur only under the supporting norm-form hypothesis. No original global
regularity, boundary trace, classical derivative or pointwise representative is assumed.
-/
lemma exists_admissible_cutoff_test_on_ball_of_weak_eq {ι : Type*} [Fintype ι] (R : ℝ) (hR : 0 < R)
    (b : OrthonormalBasis ι ℝ E) {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0 : E) R) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0 : E) R) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0 : E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0 : E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball (0 : E) R, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      tsupport (f : E → ℂ) ⊆ ball (0 : E) R →
      (∑ i, ∫ x, G i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x)) +
        (∫ x, V x * ψ x * conj (f x)) = 0)
    (η : 𝓢(E,ℝ)) (hηc : HasCompactSupport (η : E → ℝ))
    (hηΩ : tsupport (η : E → ℝ) ⊆ ball (0 : E) R) :
    ∃ t : H^{1}(E,ℂ),
      P t =ᵐ[volume] (fun x => (η x)^2 • ψ x) ∧
      (∀ i, D (b i) t =ᵐ[volume] (fun x => (η x)^2 • G i x +
        (2 * η x * (∂_{b i} η : 𝓢(E,ℝ)) x) • ψ x)) ∧
      (∀ i, Integrable (fun x => G i x * conj (D (b i) t x)) volume) ∧
      Integrable (fun x => V x * ψ x * conj (P t x)) volume ∧
      (∑ i, ∫ x, G i x * conj (D (b i) t x)) + (∫ x, V x * ψ x * conj (P t x)) = 0 := by
  classical
  let Ω : TopologicalSpace.Opens E := ⟨ball (0 : E) R,isOpen_ball⟩
  obtain ⟨χ,hχc,hχΩ,_,hχnear⟩ := ProjectKoios.SchwartzMap.exists_schwartz_cutoff_one_near_compact_in_ball
    (0 : E) hR hηc hηΩ
  have hχ1 x (hx : x ∈ tsupport (η : E → ℝ)) : χ x = 1 := (hχnear x hx).self_of_nhds
  obtain ⟨u,hu,_⟩ := ProjectKoios.Distribution.exists_bessel_one_cutoff_of_locallyL2_basis_weak_derivatives
    Ω b hψ hG hder χ hχc hχΩ
  obtain ⟨v,hv,hDv⟩ := ProjectKoios.Distribution.exists_bessel_one_cutoff_of_locallyL2_basis_weak_derivatives
    Ω b hψ hG hder η hηc hηΩ
  have hL i := (hG i).memLp_schwartz_smul_of_hasCompactSupport (Ω := Ω) χ hχc hχΩ
  let L (i : ι) : Lp ℂ 2 (volume : Measure E) := (hL i).toLp _
  have hLae i : L i =ᵐ[volume] (fun x => χ x • G i x) := (hL i).coeFn_toLp
  let W : E → ℂ := (ball (0 : E) R).indicator V
  have hW : AEStronglyMeasurable W volume := hV.aestronglyMeasurable.indicator measurableSet_ball
  have hWmass (f : E → ℂ) : (fun x => ‖W x‖ * ‖f x‖ ^ 2) =
      (ball (0 : E) R).indicator (fun x => ‖V x‖ * ‖f x‖ ^ 2) := by
    ext x
    by_cases hx : x ∈ ball (0 : E) R <;> simp [W,hx]
  have hWt : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      Integrable (fun x => ‖W x‖ * ‖f x‖ ^ 2) volume ∧
      (∫ x, ‖W x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2 := by
    intro f hf
    rw [hWmass f]
    refine ⟨?_,?_⟩
    · apply (integrable_indicator_iff measurableSet_ball).mpr
      exact (_root_.MeasureTheory.IntegrableOn.mul_continuousOn
        (hV.integrableOn_isCompact (isCompact_closedBall (0 : E) R)).norm
        (f.continuous.norm.pow 2).continuousOn (isCompact_closedBall (0 : E) R)).mono_set
        ball_subset_closedBall
    · simpa only [integral_indicator measurableSet_ball] using hform f hf
  let g : 𝓢(E,ℂ) := η.postcompCLM Complex.ofRealCLM
  have hgval x : g x = (η x : ℂ) := rfl
  have hgc : HasCompactSupport (g : E → ℂ) := hηc.comp_left (map_zero Complex.ofRealCLM)
  have hgK : tsupport (g : E → ℂ) ⊆ tsupport (η : E → ℝ) :=
    tsupport_comp_subset (map_zero Complex.ofRealCLM) η
  have hgd (m : E) (x : E) : (∂_{m} g : 𝓢(E,ℂ)) x = ((∂_{m} η : 𝓢(E,ℝ)) x : ℂ) := by
    simp only [SchwartzMap.lineDerivOp_apply_eq_fderiv]
    change fderiv ℝ (Complex.ofRealCLM ∘ η) x m = ((fderiv ℝ (η : E → ℝ) x m : ℝ) : ℂ)
    rw [Complex.ofRealCLM.fderiv_comp_left η.differentiableAt]
    rfl
  let t : H^{1}(E,ℂ) := ProjectKoios.BesselPotentialSpace.schwartzMulCLM g v
  have ht : P t =ᵐ[volume] (fun x => (η x)^2 • ψ x) := by
    filter_upwards [ProjectKoios.BesselPotentialSpace.toL2CLM_schwartzMul_ae g v,hv] with x hx hy
    simp only [t,hx,hy,hgval,Complex.real_smul,smul_eq_mul,Complex.ofReal_pow]
    ring
  have hDt i : D (b i) t =ᵐ[volume] (fun x => (η x)^2 • G i x +
      (2 * η x * (∂_{b i} η : 𝓢(E,ℝ)) x) • ψ x) := by
    filter_upwards [ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM_schwartzMul_ae g v (b i),
      hv,hDv i] with x hx hy hz
    simp only [t,hx,hy,hz,hgval,hgd,Complex.real_smul,smul_eq_mul,Complex.ofReal_pow,
      Complex.ofReal_mul,Complex.ofReal_ofNat]
    ring
  have hDi0 i x (hx : x ∉ tsupport (η : E → ℝ)) : (∂_{b i} η : 𝓢(E,ℝ)) x = 0 :=
    image_eq_zero_of_notMem_tsupport (fun h => hx (SchwartzMap.tsupport_lineDerivOp_subset (b i) η h))
  have hweakL : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      tsupport (f : E → ℂ) ⊆ tsupport (η : E → ℝ) →
      (∑ i, ∫ x, L i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x)) +
        (∫ x, W x * P u x * conj (f x)) = 0 := by
    intro f hf hs
    have hkin : (∑ i, ∫ x, L i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x)) =
        ∑ i, ∫ x, G i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x) := by
      apply Finset.sum_congr rfl
      intro i _
      apply integral_congr_ae
      filter_upwards [hLae i] with x hx
      by_cases hxK : x ∈ tsupport (η : E → ℝ)
      · simp only [hx,hχ1 x hxK,one_smul]
      · have hdf : (∂_{b i} f : 𝓢(E,ℂ)) x = 0 :=
          image_eq_zero_of_notMem_tsupport (fun h => hxK (hs (SchwartzMap.tsupport_lineDerivOp_subset (b i) f h)))
        simp [hdf]
    have hpot : (∫ x, W x * P u x * conj (f x)) = ∫ x, V x * ψ x * conj (f x) := by
      apply integral_congr_ae
      filter_upwards [hu] with x hx
      by_cases hxK : x ∈ tsupport (η : E → ℝ)
      · simp only [W,indicator_of_mem (hηΩ hxK),hx,hχ1 x hxK,one_smul]
      · have hf0 : f x = 0 := image_eq_zero_of_notMem_tsupport (fun h => hxK (hs h))
        simp [hf0]
    rw [hkin,hpot]
    exact hweak f hf (hs.trans hηΩ)
  have heq := ProjectKoios.BesselPotentialSpace.weak_eq_schwartzMul_of_smooth_tests b L hW a c hWt u
    g hgc hgK hweakL v
  have hi := ProjectKoios.BesselPotentialSpace.weak_form_continuous_of_compactlySupported_bound b L hW a c hWt u
  have hkin i : (fun x => L i x * conj (D (b i) t x)) =ᵐ[volume]
      (fun x => G i x * conj (D (b i) t x)) := by
    filter_upwards [hLae i,hDt i] with x hx hd
    by_cases hxK : x ∈ tsupport (η : E → ℝ)
    · simp only [hx,hχ1 x hxK,one_smul]
    · have hη0 : η x = 0 := image_eq_zero_of_notMem_tsupport hxK
      simp only [hd,hη0,hDi0 i x hxK,zero_pow (by norm_num : (2 : ℕ) ≠ 0),zero_smul,add_zero,
        map_zero,mul_zero]
  have hpot : (fun x => W x * P u x * conj (P t x)) =ᵐ[volume]
      (fun x => V x * ψ x * conj (P t x)) := by
    filter_upwards [hu,ht] with x hx ht'
    by_cases hxK : x ∈ tsupport (η : E → ℝ)
    · simp only [W,indicator_of_mem (hηΩ hxK),hx,hχ1 x hxK,one_smul]
    · have hη0 : η x = 0 := image_eq_zero_of_notMem_tsupport hxK
      simp [ht',hη0]
  refine ⟨t,ht,hDt,fun i => (hi.1 t i).congr (hkin i),(hi.2.1 t).congr hpot,?_⟩
  calc
    _ = (∑ i, ∫ x, L i x * conj (D (b i) t x)) + (∫ x, W x * P u x * conj (P t x)) := by
      congr 1
      · exact Finset.sum_congr rfl fun i _ => (integral_congr_ae (hkin i)).symm
      · exact (integral_congr_ae hpot).symm
    _ = 0 := heq

omit [Nontrivial E] in
/--
Exact cutoff energy and signed Green correction hold in every positive origin-ball form window.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-022`.

Garrigue's local gradient-energy estimate (a Caccioppoli estimate), corrected v7 Lemma 2.2(i),
proof p. 6, supplies the mechanism. The actual η²ψ test is proved admissible; all terms are
integrable. Exact energy/form rearrangement is sign-free in a,c. T(v)=A-L and the signed L
are retained. The supporting complex norm bound does not extend the source UCP theorem.
-/
lemma exists_cutoff_energy_identity_on_ball_of_weak_eq {ι : Type*} [Fintype ι] (R : ℝ) (hR : 0 < R)
    (b : OrthonormalBasis ι ℝ E) {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0 : E) R) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0 : E) R) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0 : E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0 : E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball (0 : E) R, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      tsupport (f : E → ℂ) ⊆ ball (0 : E) R →
      (∑ i, ∫ x, G i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x)) +
        (∫ x, V x * ψ x * conj (f x)) = 0)
    (η : 𝓢(E,ℝ)) (hηc : HasCompactSupport (η : E → ℝ))
    (hηΩ : tsupport (η : E → ℝ) ⊆ ball (0 : E) R) :
    ∃ v : H^{1}(E,ℂ),
      P v =ᵐ[volume] (fun x => η x • ψ x) ∧
      (∀ i, Integrable (fun x => ‖η x • G i x‖ ^ 2) volume ∧
        Integrable (fun x => ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) volume ∧
        Integrable (fun x => η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2) volume) ∧
      Integrable (fun x => V x * (η x • ψ x) * conj (η x • ψ x)) volume ∧
      (∑ i, ∫ x, ‖η x • G i x‖ ^ 2) +
        RCLike.re (∫ x, V x * (η x • ψ x) * conj (η x • ψ x)) =
          (∑ i, ∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) +
          ∑ i, ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2 ∧
      Integrable (fun x => (1/2 : ℝ) * (Δ (fun y : E => (η y)^2)) x * ‖ψ x‖ ^ 2) volume ∧
      (∑ i, ∫ x, ‖η x • G i x‖ ^ 2) +
        RCLike.re (∫ x, V x * (η x • ψ x) * conj (η x • ψ x)) =
          ∫ x, (1/2 : ℝ) * (Δ (fun y : E => (η y)^2)) x * ‖ψ x‖ ^ 2 ∧
      (∑ i, ‖D (b i) v‖ ^ 2) = (∑ i, ∫ x, ‖η x • G i x‖ ^ 2) -
          ∑ i, ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2 ∧
      (1-a) * (∑ i, ∫ x, ‖η x • G i x‖ ^ 2) ≤
        (∑ i, ∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) +
        (1-a) * (∑ i, ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2) +
        c * ‖P v‖ ^ 2 := by
  classical
  let Ω : TopologicalSpace.Opens E := ⟨ball (0 : E) R,isOpen_ball⟩
  obtain ⟨v,hv,hDv,hd⟩ := ProjectKoios.Distribution.exists_bessel_one_cutoff_with_green_identity
    Ω b hψ hG hder η hηc hηΩ
  obtain ⟨t,ht,hDt,hKI,hPI,heq⟩ := exists_admissible_cutoff_test_on_ball_of_weak_eq R hR b hψ hG hder hV a c hform hweak η hηc hηΩ
  have hpoteq : (fun x => V x * ψ x * conj (P t x)) =ᵐ[volume]
      (fun x => V x * (η x • ψ x) * conj (η x • ψ x)) := by
    filter_upwards [ht] with x hx
    rw [hx]
    simp only [Complex.real_smul,Complex.ofReal_pow,map_mul,map_pow,Complex.conj_ofReal]
    ring
  have hpot := hPI.congr hpoteq
  let A i := ∫ x, ‖η x • G i x‖ ^ 2
  let J i := ∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2
  let L i := ∫ x, η x * (∂_{b i} (∂_{b i} η : 𝓢(E,ℝ)) : 𝓢(E,ℝ)) x * ‖ψ x‖ ^ 2
  let C i := ∫ x, RCLike.re (inner ℂ (η x • G i x) ((∂_{b i} η : 𝓢(E,ℝ)) x • ψ x))
  have hpoint (i : ι) (x : E) : RCLike.re (G i x * conj ((η x)^2 • G i x +
      (2 * η x * (∂_{b i} η : 𝓢(E,ℝ)) x) • ψ x)) =
      ‖η x • G i x‖ ^ 2 + 2 * RCLike.re (inner ℂ (η x • G i x) ((∂_{b i} η : 𝓢(E,ℝ)) x • ψ x)) := by
    simp only [RCLike.inner_apply,Complex.real_smul,RCLike.re_eq_complex_re,
      norm_mul,Complex.norm_real,Real.norm_eq_abs,mul_pow,sq_abs,
      Complex.mul_re,Complex.mul_im,Complex.conj_re,Complex.conj_im,Complex.ofReal_re,
      Complex.ofReal_im,Complex.add_re,Complex.add_im,← Complex.normSq_eq_norm_sq,Complex.normSq_apply]
    ring
  have hk i : RCLike.re (∫ x, G i x * conj (D (b i) t x)) = A i - J i - L i := by
    rw [← integral_re (hKI i)]
    have hchange : (∫ x, RCLike.re (G i x * conj (D (b i) t x))) = A i + 2 * C i := by
      calc
        _ = ∫ x, ‖η x • G i x‖ ^ 2 + 2 * RCLike.re
            (inner ℂ (η x • G i x) ((∂_{b i} η : 𝓢(E,ℝ)) x • ψ x)) := by
          apply integral_congr_ae
          filter_upwards [hDt i] with x hx
          rw [hx,hpoint]
        _ = _ := by rw [integral_add (hd i).1 ((hd i).2.2.2.1.const_mul 2),integral_const_mul]
    rw [hchange]
    have hg := (hd i).2.2.2.2.1
    change 2 * C i + J i + L i = 0 at hg
    linarith
  have henergy : (∑ i, A i) + RCLike.re (∫ x, V x * (η x • ψ x) * conj (η x • ψ x)) =
      (∑ i, J i) + ∑ i, L i := by
    have hh := congrArg (RCLike.re : ℂ →+ ℝ) heq
    simp only [map_add,map_sum,map_zero] at hh
    rw [integral_congr_ae hpoteq] at hh
    simp_rw [hk,Finset.sum_sub_distrib] at hh
    linarith
  have hnorm : (∑ i, ‖D (b i) v‖ ^ 2) = (∑ i, A i) - ∑ i, L i := by
    rw [← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    have hn := (hd i).2.2.2.2.2
    have hg := (hd i).2.2.2.2.1
    change ‖D (b i) v‖ ^ 2 = A i + 2 * C i + J i at hn
    change 2 * C i + J i + L i = 0 at hg
    linarith
  have hfv := potential_form_bound_on_sobolev_one_on_ball R b hV a c hform v
  have hwae : (fun x => ‖V x‖ * ‖P v x‖ ^ 2) =ᵐ[volume.restrict (ball (0 : E) R)]
      (fun x => ‖V x‖ * ‖η x • ψ x‖ ^ 2) := by
    filter_upwards [ae_restrict_of_ae hv] with x hx
    rw [hx]
  have hwint := hfv.1.congr hwae
  have hwbound : (∫ x in ball (0 : E) R, ‖V x‖ * ‖η x • ψ x‖ ^ 2) ≤
      a * (∑ i, ‖D (b i) v‖ ^ 2) + c * ‖P v‖ ^ 2 := by
    rw [← integral_congr_ae hwae]
    exact hfv.2
  have hzero x (hx : x ∉ ball (0 : E) R) : V x * (η x • ψ x) * conj (η x • ψ x) = 0 := by
    have he : η x = 0 := image_eq_zero_of_notMem_tsupport (fun h => hx (hηΩ h))
    simp [he]
  have hneg : -RCLike.re (∫ x, V x * (η x • ψ x) * conj (η x • ψ x)) ≤
      ∫ x in ball (0 : E) R, ‖V x‖ * ‖η x • ψ x‖ ^ 2 := by
    calc
      _ = ∫ x in ball (0 : E) R, -RCLike.re (V x * (η x • ψ x) * conj (η x • ψ x)) := by
        rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hzero,← integral_re hpot.integrableOn,integral_neg]
      _ ≤ _ := integral_mono hpot.re.neg.integrableOn hwint fun x => by
        calc
          _ ≤ ‖V x * (η x • ψ x) * conj (η x • ψ x)‖ :=
            (neg_le_abs _).trans (RCLike.abs_re_le_norm _)
          _ = _ := by simp only [norm_mul,Complex.norm_conj]; ring
  obtain ⟨hLapInt,hLapValue⟩ := ProjectKoios.SchwartzMap.integrable_laplacian_sq_mul_norm_sq
    b η ψ (fun i => (hd i).2.1) (fun i => (hd i).2.2.1)
  refine ⟨v,hv,fun i => ⟨(hd i).1,(hd i).2.1,(hd i).2.2.1⟩,hpot,henergy,hLapInt,
    henergy.trans hLapValue.symm,hnorm,?_⟩
  rw [hnorm] at hwbound
  linarith

/-!
## O. Fixed-center kinetic, critical-volume and density estimates
-/

omit [Nontrivial E] in
/--
One centered cutoff has uniform actual kinetic control in an enclosing origin form window.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-023`.

The coefficient precedes r. The same actual energy state is retained; (1-a)(A-L) ≤ J+c‖Pv‖²
cancels the signed correction, without a ≥ 0 or L ≥ 0. Actual centered unit-ball mass is explicit,
including r=1/2. Only the compact cutoff, not the original state, has global H¹ regularity.
-/
lemma exists_centered_cutoff_kinetic_bound_of_weak_eq {ι : Type*} [Fintype ι] (R : ℝ) (hR : 0 < R) (x₀ : E)
    (hcenter : ball x₀ 1 ⊆ ball (0:E) R)
    (b : OrthonormalBasis ι ℝ E) {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0 : E) R) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0 : E) R) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0 : E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0 : E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball (0 : E) R, ‖V x‖ * ‖f x‖ ^ 2) ≤
        a * ∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖ ^ 2 + c * ‖f.toLp 2‖ ^ 2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      tsupport (f : E → ℂ) ⊆ ball (0 : E) R →
      (∑ i, ∫ x, G i x * conj ((∂_{b i} f : 𝓢(E,ℂ)) x)) +
        (∫ x, V x * ψ x * conj (f x)) = 0)
    (ha : a < 1) (hc : 0 < c)
    (hmass : IntegrableOn (fun x => ‖ψ x‖ ^ 2) (ball x₀ 1) volume) :
    ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1/2 →
      ∃ η : 𝓢(E,ℝ), ∃ v : H^{1}(E,ℂ),
        HasCompactSupport (η:E→ℝ) ∧ (∀ x, 0 ≤ η x ∧ η x ≤ 1) ∧
        (∀ x ∈ closedBall x₀ r, η x = 1) ∧
        tsupport (η:E→ℝ) ⊆ ball x₀ (2*r) ∧ tsupport (η:E→ℝ) ⊆ ball (0:E) R ∧
        P v =ᵐ[volume] (fun x => η x • ψ x) ∧
        ‖P v‖^2 ≤ ∫ x in ball x₀ (2*r), ‖ψ x‖^2 ∧
        (∑ i, ‖D (b i) v‖^2) ≤ C*(r⁻¹)^2*∫ x in ball x₀ (2*r), ‖ψ x‖^2 := by
  classical
  have integral_bound_centered {f : E → ℝ} {s q : ℝ}
      (hf : Integrable f volume) (hm : IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ s) volume)
      (hz : ∀ x, x ∉ ball x₀ s → f x = 0) (hb : ∀ x ∈ ball x₀ s, f x ≤ q*‖ψ x‖^2) :
      (∫ x, f x) ≤ q*∫ x in ball x₀ s, ‖ψ x‖^2 := by
    calc
      _ = ∫ x in ball x₀ s, f x := (setIntegral_eq_integral_of_forall_compl_eq_zero hz).symm
      _ ≤ ∫ x in ball x₀ s, q*‖ψ x‖^2 := setIntegral_mono_on hf.integrableOn (hm.const_mul q) measurableSet_ball hb
      _ = _ := integral_const_mul q _
  obtain ⟨K,hK,hcut⟩ := ProjectKoios.SchwartzMap.exists_scaled_schwartz_cutoff x₀
  let n : ℝ := Fintype.card ι
  let α : ℝ := 1-a
  have hα : 0 < α := by dsimp [α]; linarith
  have hn : 0 ≤ n := Nat.cast_nonneg _
  let C : ℝ := (n*K^2+c+1)/α
  have hC : 0 < C := by dsimp [C]; positivity
  refine ⟨C,hC,?_⟩
  intro r hr hr2
  obtain ⟨η,hηc,hηb,hη1,hηs,hηd⟩ := hcut r hr
  have hηΩ : tsupport (η:E→ℝ) ⊆ ball (0:E) R := hηs.trans ((ball_subset_ball (by linarith : 2*r ≤ 1)).trans hcenter)
  obtain ⟨v,hv,hint,hpot,henergy,_,_,hnorm,habs⟩ :=
    exists_cutoff_energy_identity_on_ball_of_weak_eq R hR b hψ hG hder hV a c hform hweak η hηc hηΩ
  have hm := hmass.mono_set (ball_subset_ball (by linarith : 2*r ≤ 1))
  let M : ℝ := ∫ x in ball x₀ (2*r), ‖ψ x‖ ^ 2
  have hM : 0 ≤ M := integral_nonneg fun x => sq_nonneg _
  have hs : 0 ≤ (r⁻¹)^2 := sq_nonneg _
  have hs1 : 1 ≤ (r⁻¹)^2 := by
    have hh := mul_le_mul_of_nonneg_right (show r ≤ 1 by linarith) (inv_nonneg.mpr hr.le)
    simp only [mul_inv_cancel₀ hr.ne',one_mul] at hh
    nlinarith [sq_nonneg (r⁻¹-1)]
  have hd (j : ℕ) (hj : j ≤ 2) (i : ι) (x : E) :
      ‖(∂^{fun _ : Fin j => b i} η : 𝓢(E,ℝ)) x‖ ≤ K * (r⁻¹)^j := by
    rw [SchwartzMap.iteratedLineDerivOp_eq_iteratedFDeriv]
    calc
      _ ≤ ‖iteratedFDeriv ℝ j (η : E → ℝ) x‖ := by
        simpa only [b.norm_eq_one,Finset.prod_const_one,mul_one] using
          (iteratedFDeriv ℝ j (η : E → ℝ) x).le_opNorm (fun _ => b i)
      _ ≤ _ := hηd j hj x
  have hd1 (i : ι) (x : E) : ‖(∂_{b i} η : 𝓢(E,ℝ)) x‖ ≤ K * r⁻¹ := by
    simpa only [LineDeriv.iteratedLineDerivOp_one,pow_one] using hd 1 (by norm_num) i x
  have hη0 x (hx : x ∉ ball x₀ (2*r)) : η x = 0 :=
    image_eq_zero_of_notMem_tsupport (fun h => hx (hηs h))
  have hd0 (i : ι) (x : E) (hx : x ∉ ball x₀ (2*r)) : (∂_{b i} η : 𝓢(E,ℝ)) x = 0 :=
    image_eq_zero_of_notMem_tsupport (fun h => hx (hηs (SchwartzMap.tsupport_lineDerivOp_subset (b i) η h)))
  have hJ (i : ι) : (∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) ≤ K^2 * (r⁻¹)^2 * M := by
    refine integral_bound_centered (s := 2*r) (q := K^2*(r⁻¹)^2) (hint i).2.1 hm ?_ ?_
    · intro x hx; simp [hd0 i x hx]
    · intro x _
      rw [norm_smul,mul_pow]
      have hh : ‖(∂_{b i} η : 𝓢(E,ℝ)) x‖ ^ 2 ≤ (K*r⁻¹)^2 := by
        nlinarith [hd1 i x,norm_nonneg ((∂_{b i} η : 𝓢(E,ℝ)) x),mul_nonneg hK.le (inv_nonneg.mpr hr.le)]
      calc
        _ ≤ (K*r⁻¹)^2 * ‖ψ x‖ ^ 2 := mul_le_mul_of_nonneg_right hh (sq_nonneg _)
        _ = _ := by ring
  have hPnorm : ‖P v‖ ^ 2 = ∫ x, ‖η x • ψ x‖ ^ 2 := by
    rw [norm_sq_eq_re_inner (𝕜 := ℂ) (P v),L2.inner_def]
    rw [← integral_re (L2.integrable_inner (𝕜 := ℂ) (P v) (P v))]
    apply integral_congr_ae
    filter_upwards [hv] with x hx
    rw [hx]
    exact (norm_sq_eq_re_inner (𝕜 := ℂ) _).symm
  have hPint : Integrable (fun x => ‖η x • ψ x‖ ^ 2) volume := by
    have hp := hψ.memLp_schwartz_smul_of_hasCompactSupport
      (Ω := (⟨ball (0:E) R,isOpen_ball⟩ : TopologicalSpace.Opens E)) η hηc hηΩ
    exact (memLp_two_iff_integrable_sq_norm hp.aestronglyMeasurable).mp hp
  have hPvM : ‖P v‖ ^ 2 ≤ M := by
    rw [hPnorm]
    suffices h : (∫ x, ‖η x • ψ x‖ ^ 2) ≤ 1*M by simpa only [one_mul] using h
    refine integral_bound_centered (s := 2*r) (q := 1) hPint hm ?_ ?_
    · intro x hx; simp [hη0 x hx]
    · intro x _
      rw [norm_smul,mul_pow,Real.norm_eq_abs,abs_of_nonneg (hηb x).1]
      have hh : (η x)^2 ≤ 1 := by nlinarith [(hηb x).1,(hηb x).2]
      simpa only [one_mul] using mul_le_mul_of_nonneg_right hh (sq_nonneg ‖ψ x‖)
  have hJsum : (∑ i, ∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖ ^ 2) ≤ n*K^2*(r⁻¹)^2*M := by
    simpa only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_assoc] using
      Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => hJ i)
  have hkin : α * (∑ i, ‖D (b i) v‖^2) ≤
      (∑ i, ∫ x, ‖(∂_{b i} η : 𝓢(E,ℝ)) x • ψ x‖^2) + c*‖P v‖^2 := by
    rw [hnorm]
    dsimp only [α]
    nlinarith [habs]
  have hupper : α * (∑ i, ‖D (b i) v‖^2) ≤ (n*K^2+c+1)*(r⁻¹)^2*M := by
    have hp := mul_le_mul_of_nonneg_left (hPvM.trans (by nlinarith : M ≤ (r⁻¹)^2*M)) hc.le
    nlinarith [mul_nonneg hs hM]
  have hbound : (∑ i, ‖D (b i) v‖^2) ≤ C*(r⁻¹)^2*M := by
    apply (mul_le_mul_iff_right₀ hα).mp
    calc
      _ ≤ _ := hupper
      _ = _ := by dsimp [C]; field_simp [hα.ne']
  exact ⟨η,v,hηc,hηb,hη1,hηs,hηΩ,hv,hPvM,hbound⟩

omit [Nontrivial E] in
/--
The same centered actual cutoff yields critical a.e. zero-set mass control.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-024`.

For n > 2 and a positive finite critical q, the positive constant precedes Z and r. Sobolev is
applied to the energy-produced state, not a separately chosen witness. Actual Lq/power
integrability and finite-set Hölder precede the mass inequality; the zero set is only a.e.
-/
lemma exists_centered_zero_set_mass_bound_of_weak_eq {ι : Type*} [Fintype ι] (R : ℝ) (hR : 0 < R) (x₀ : E)
    (hcenter : ball x₀ 1 ⊆ ball (0:E) R)
    (b : OrthonormalBasis ι ℝ E) {q : ℝ≥0} (hq : 0 < q)
    (hn : 2 < Module.finrank ℝ E)
    (hcrit : (q:ℝ)⁻¹ = (2:ℝ)⁻¹ - (Module.finrank ℝ E:ℝ)⁻¹)
    {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0:E) R) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0:E) R) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0:E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0:E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      (∫ x in ball (0:E) R, ‖V x‖*‖f x‖^2) ≤
        a*∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      tsupport (f:E→ℂ) ⊆ ball (0:E) R →
      (∑ i, ∫ x, G i x*conj ((∂_{b i} f : 𝓢(E,ℂ)) x))+(∫ x, V x*ψ x*conj (f x)) = 0)
    (ha : a < 1) (hc : 0 < c)
    (hmass : IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ 1) volume) :
    ∃ C : ℝ, 0 < C ∧ ∀ Z : Set E, MeasurableSet Z → ψ =ᵐ[volume.restrict Z] 0 →
      ∀ r : ℝ, 0 < r → r ≤ 1/2 →
        IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ r) volume ∧
        (∫ x in ball x₀ r, ‖ψ x‖^2) ≤
          C*(volume (ball x₀ r \ Z)).toReal^(2/(Module.finrank ℝ E:ℝ)) *
            (r⁻¹)^2 * ∫ x in ball x₀ (2*r), ‖ψ x‖^2 := by
  obtain ⟨K,hK,hcut⟩ := exists_centered_cutoff_kinetic_bound_of_weak_eq R hR x₀ hcenter b hψ hG hder hV a c hform hweak ha hc hmass
  obtain ⟨S,hS,hSob⟩ := ProjectKoios.BesselPotentialSpace.exists_critical_sobolev_bound (F := ℂ) b hq hn hcrit
  refine ⟨S^2*K,mul_pos (sq_pos_of_pos hS) hK,?_⟩
  intro Z hZ hzero r hr hr2
  obtain ⟨η,v,_,_,hη1,_,_,hv,_,hkin⟩ := hcut r hr hr2
  obtain ⟨hmq,hqInt,hqBound⟩ := hSob v
  have hqpos : 0 < (q:ℝ) := by exact_mod_cast hq
  have hdpos : 0 < (Module.finrank ℝ E:ℝ) := by exact_mod_cast (lt_trans (by norm_num : (0:ℕ)<2) hn)
  have hq2 : (2:ℝ≥0) ≤ q := by
    have hlt : (q:ℝ)⁻¹ < (2:ℝ)⁻¹ := by linarith [inv_pos.mpr hdpos]
    have hh := (inv_lt_inv₀ hqpos (by norm_num : (0:ℝ)<2)).mp hlt
    exact_mod_cast hh.le
  have htheta : 1-2/(q:ℝ) = 2/(Module.finrank ℝ E:ℝ) := by
    rw [div_eq_mul_inv,hcrit,div_eq_mul_inv]
    ring
  have hlp : lpNorm (P v) (q:ℝ≥0∞) volume ≤ S*Real.sqrt (∑ i, ‖D (b i) v‖^2) := by
    rw [lpNorm_nnreal_eq_integral_norm_rpow hq.ne' hmq.aestronglyMeasurable]
    calc
      _ ≤ ((S*Real.sqrt (∑ i, ‖D (b i) v‖^2))^(q:ℝ))^((q:ℝ)⁻¹) :=
        Real.rpow_le_rpow (integral_nonneg fun x => Real.rpow_nonneg (norm_nonneg _) _) hqBound (inv_nonneg.mpr hqpos.le)
      _ = _ := by
        rw [← Real.rpow_mul (mul_nonneg hS.le (Real.sqrt_nonneg _)),mul_inv_cancel₀ hqpos.ne',Real.rpow_one]
  have hKnonneg : 0 ≤ ∑ i, ‖D (b i) v‖^2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hlpsq : (lpNorm (P v) (q:ℝ≥0∞) volume)^2 ≤ S^2*(∑ i, ‖D (b i) v‖^2) := by
    calc
      _ ≤ (S*Real.sqrt (∑ i, ‖D (b i) v‖^2))^2 :=
        (sq_le_sq₀ lpNorm_nonneg (mul_nonneg hS.le (Real.sqrt_nonneg _))).mpr hlp
      _ = _ := by rw [mul_pow,Real.sq_sqrt hKnonneg]
  have hvzero : (P v : E→ℂ) =ᵐ[volume.restrict Z] 0 := by
    filter_upwards [ae_restrict_of_ae hv,hzero] with x hx hz
    simp only [hx,hz,Pi.zero_apply,smul_zero]
  have hfin : volume (ball x₀ r) ≠ ⊤ := ne_top_of_le_ne_top
    (isCompact_closedBall x₀ r).measure_ne_top (measure_mono ball_subset_closedBall)
  obtain ⟨_,hHolder⟩ := ProjectKoios.MeasureTheory.integral_sq_norm_le_measure_sdiff_rpow_mul_lpNorm_sq
    hq2 hmq hfin hZ hvzero
  have hmassEq : (∫ x in ball x₀ r, ‖ψ x‖^2) = ∫ x in ball x₀ r, ‖P v x‖^2 := by
    apply integral_congr_ae
    filter_upwards [ae_restrict_of_ae hv,ae_restrict_mem measurableSet_ball] with x hx hxr
    rw [hx,hη1 x (ball_subset_closedBall hxr),one_smul]
  refine ⟨hmass.mono_set (ball_subset_ball (by linarith : r ≤ 1)),?_⟩
  rw [hmassEq]
  rw [htheta] at hHolder
  calc
    _ ≤ _ := hHolder
    _ ≤ (volume (ball x₀ r \ Z)).toReal^(2/(Module.finrank ℝ E:ℝ)) *
        (S^2*(K*(r⁻¹)^2*∫ x in ball x₀ (2*r), ‖ψ x‖^2)) :=
      mul_le_mul_of_nonneg_left
        (hlpsq.trans (mul_le_mul_of_nonneg_left hkin (sq_nonneg _)))
        (Real.rpow_nonneg ENNReal.toReal_nonneg _)
    _ = _ := by ring

omit [Nontrivial E] in
/--
Centered Haar scaling converts critical complement volume to a relative density threshold.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-025`.

The positive constant precedes Z, ε and r. Only open-complement inclusion in the closed
complement is used, not an open/closed-ball boundary identity. Finite measures and positive
unit-ball volume precede real conversion. The same actual centered cutoff state is used.
-/
lemma exists_centered_relative_zero_set_mass_bound_of_weak_eq {ι : Type*} [Fintype ι] (R : ℝ) (hR : 0 < R) (x₀ : E)
    (hcenter : ball x₀ 1 ⊆ ball (0:E) R)
    (b : OrthonormalBasis ι ℝ E) {q : ℝ≥0} (hq : 0 < q)
    (hn : 2 < Module.finrank ℝ E)
    (hcrit : (q:ℝ)⁻¹ = (2:ℝ)⁻¹ - (Module.finrank ℝ E:ℝ)⁻¹)
    {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0:E) R) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0:E) R) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0:E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0:E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      (∫ x in ball (0:E) R, ‖V x‖*‖f x‖^2) ≤
        a*∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      tsupport (f:E→ℂ) ⊆ ball (0:E) R →
      (∑ i, ∫ x, G i x*conj ((∂_{b i} f : 𝓢(E,ℂ)) x))+(∫ x, V x*ψ x*conj (f x)) = 0)
    (ha : a < 1) (hc : 0 < c)
    (hmass : IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ 1) volume) :
    ∃ C : ℝ, 0 < C ∧ ∀ Z : Set E, MeasurableSet Z → ψ =ᵐ[volume.restrict Z] 0 →
      ∀ ε : ℝ, 0 ≤ ε → ∀ r : ℝ, 0 < r → r ≤ 1/2 →
        (volume (closedBall x₀ r \ Z)).toReal ≤ ε*(volume (closedBall x₀ r)).toReal →
        IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ r) volume ∧
        (∫ x in ball x₀ r, ‖ψ x‖^2) ≤ C*ε^(2/(Module.finrank ℝ E:ℝ)) * ∫ x in ball x₀ (2*r), ‖ψ x‖^2 := by
  obtain ⟨K,hK,hbound⟩ := exists_centered_zero_set_mass_bound_of_weak_eq R hR x₀ hcenter b hq hn hcrit hψ hG hder hV a c hform hweak ha hc hmass
  have hν : 0 < (volume (closedBall (0:E) 1)).toReal :=
    ENNReal.toReal_pos (Metric.measure_closedBall_pos volume (0:E) zero_lt_one).ne' measure_closedBall_lt_top.ne
  refine ⟨K*(volume (closedBall (0:E) 1)).toReal^(2/(Module.finrank ℝ E:ℝ)),
    mul_pos hK (Real.rpow_pos_of_pos hν _),?_⟩
  intro Z hZ hz ε hε r hr hr2 hsmall
  obtain ⟨hm,hb⟩ := hbound Z hZ hz r hr hr2
  have hf := ProjectKoios.MeasureTheory.critical_measure_factor_le_of_closedBall_sdiff_le
    volume (lt_trans (by norm_num : (0:ℕ) < 2) hn) x₀ hr hε hsmall
  have hM : 0 ≤ ∫ x in ball x₀ (2*r), ‖ψ x‖^2 := integral_nonneg fun _ => sq_nonneg _
  refine ⟨hm,hb.trans ?_⟩
  calc
    _ = K*((volume (ball x₀ r \ Z)).toReal^(2/(Module.finrank ℝ E:ℝ))*(r⁻¹)^2) *
        (∫ x in ball x₀ (2*r), ‖ψ x‖^2) := by ring
    _ ≤ K*((volume (closedBall (0:E) 1)).toReal^(2/(Module.finrank ℝ E:ℝ))*ε^(2/(Module.finrank ℝ E:ℝ))) *
        (∫ x in ball x₀ (2*r), ‖ψ x‖^2) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hf hK.le) hM
    _ = _ := by ring

omit [Nontrivial E] in
/--
At one supplied fixed density point, every positive centered mass contraction holds uniformly below a positive radius.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-026`.

For p=2/n>0, ε=(κ/C)^(1/p)>0 gives C ε^p=κ. Geometric density is distinct from the fixed
energy coefficient a<1. The point precedes κ and all tested radii; no pointwise zero is asserted.
-/
lemma exists_centered_arbitrarily_small_mass_doubling_of_density {ι : Type*} [Fintype ι] (R : ℝ) (hR : 0 < R) (x₀ : E)
    (hcenter : ball x₀ 1 ⊆ ball (0:E) R)
    (b : OrthonormalBasis ι ℝ E) {q : ℝ≥0} (hq : 0 < q)
    (hn : 2 < Module.finrank ℝ E)
    (hcrit : (q:ℝ)⁻¹ = (2:ℝ)⁻¹ - (Module.finrank ℝ E:ℝ)⁻¹)
    {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0:E) R) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0:E) R) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0:E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0:E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      (∫ x in ball (0:E) R, ‖V x‖*‖f x‖^2) ≤
        a*∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      tsupport (f:E→ℂ) ⊆ ball (0:E) R →
      (∑ i, ∫ x, G i x*conj ((∂_{b i} f : 𝓢(E,ℂ)) x))+(∫ x, V x*ψ x*conj (f x)) = 0)
    (ha : a < 1) (hc : 0 < c)
    (hmass : IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ 1) volume)
    {Z : Set E} (hZ : MeasurableSet Z) (hz : ψ =ᵐ[volume.restrict Z] 0)
    (hd : Tendsto (fun r : ℝ => volume (Z ∩ closedBall x₀ r) / volume (closedBall x₀ r)) (𝓝[>] 0) (𝓝 1)) :
    ∀ κ : ℝ, 0 < κ → ∃ ρ : ℝ, 0 < ρ ∧ ρ ≤ 1/2 ∧ ∀ r : ℝ, 0 < r → r ≤ ρ →
      IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ r) volume ∧
      (∫ x in ball x₀ r, ‖ψ x‖^2) ≤ κ*(∫ x in ball x₀ (2*r), ‖ψ x‖^2) := by
  obtain ⟨C,hC,hrel⟩ := exists_centered_relative_zero_set_mass_bound_of_weak_eq R hR x₀ hcenter b hq hn hcrit hψ hG hder hV a c hform hweak ha hc hmass
  intro κ hκ
  let p : ℝ := 2/(Module.finrank ℝ E:ℝ)
  have hp : 0 < p := by dsimp [p]; exact div_pos (by norm_num) (by exact_mod_cast lt_trans (by norm_num : (0:ℕ)<2) hn)
  let ε : ℝ := (κ/C)^(p⁻¹)
  have hε : 0 < ε := Real.rpow_pos_of_pos (div_pos hκ hC) _
  have heq : C*ε^p = κ := by
    dsimp only [ε]
    rw [← Real.rpow_mul (div_pos hκ hC).le,inv_mul_cancel₀ hp.ne',Real.rpow_one]
    field_simp
  obtain ⟨ρ,hρ,hρ2,hsmall⟩ := ProjectKoios.MeasureTheory.exists_radius_measure_closedBall_sdiff_le volume hZ hd ε hε
  refine ⟨ρ,hρ,hρ2,?_⟩
  intro r hr hrρ
  obtain ⟨hm,hb⟩ := hrel Z hZ hz ε hε.le r hr (hrρ.trans hρ2) (hsmall r hr hrρ)
  change (∫ x in ball x₀ r, ‖ψ x‖^2) ≤ (C*ε^p)*(∫ x in ball x₀ (2*r), ‖ψ x‖^2) at hb
  rw [heq] at hb
  exact ⟨hm,hb⟩

/-!
## P. Centered finite iteration and selected real-potential scalar reduction
-/

omit [Nontrivial E] in
/--
A supplied fixed density point has every real nonnegative centered mass order under the explicit weak interface.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-027`.

The proved norm-valued mass/dyadic core is applied to the actual scalar mass profile. The
contraction radius precedes tested radii and the decay constant is positive, even for zero
mass or order zero. This supporting norm-controlled statement does not impose global L² on
ψ or identify its ordinary representative with a global-L² infinite-order-zero carrier.
-/
lemma exists_centered_mass_decay_of_density {ι : Type*} [Fintype ι] (R : ℝ) (hR : 0 < R) (x₀ : E)
    (hcenter : ball x₀ 1 ⊆ ball (0:E) R)
    (b : OrthonormalBasis ι ℝ E) {q : ℝ≥0} (hq : 0 < q)
    (hn : 2 < Module.finrank ℝ E)
    (hcrit : (q:ℝ)⁻¹ = (2:ℝ)⁻¹ - (Module.finrank ℝ E:ℝ)⁻¹)
    {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0:E) R) volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0:E) R) volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun
        (⟨ball (0:E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0:E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℂ} (hV : LocallyIntegrable V volume) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      (∫ x in ball (0:E) R, ‖V x‖*‖f x‖^2) ≤
        a*∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      tsupport (f:E→ℂ) ⊆ ball (0:E) R →
      (∑ i, ∫ x, G i x*conj ((∂_{b i} f : 𝓢(E,ℂ)) x))+(∫ x, V x*ψ x*conj (f x)) = 0)
    (ha : a < 1) (hc : 0 < c)
    (hmass : IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ 1) volume)
    {Z : Set E} (hZ : MeasurableSet Z) (hz : ψ =ᵐ[volume.restrict Z] 0)
    (hd : Tendsto (fun r : ℝ => volume (Z ∩ closedBall x₀ r) / volume (closedBall x₀ r)) (𝓝[>] 0) (𝓝 1)) :
    ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1 →
      IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ r) volume ∧
      (∫ x in ball x₀ r, ‖ψ x‖^2) ≤ C*r^k := by
  have hs := exists_centered_arbitrarily_small_mass_doubling_of_density R hR x₀ hcenter b hq hn hcrit hψ hG hder hV a c hform hweak ha hc hmass hZ hz hd
  apply ProjectKoios.MeasureTheory.exists_ball_sq_norm_rpow_bound_of_doubling x₀ hmass
  intro κ hκ
  obtain ⟨ρ,hρ,hρ2,hstep⟩ := hs κ hκ
  exact ⟨ρ,hρ,hρ2,fun r hr hrρ => (hstep r hr hrρ).2⟩

omit [Nontrivial E] in
/--
A positive-measure a.e. zero set supplies one fixed point of all-order scalar mass decay in dimension n > 2.

Project Koios declaration ID: `GARRIGUE2018-UCP-THM-001`.

This is the selected higher-dimensional positive-measure reduction along corrected Garrigue v7
Proposition 2.1 and its cited de Figueiredo–Gossez proof, under the displayed first-order complex
compact-smooth weak equation and actual ordinary weak derivative representatives. The potential
is real and genuinely locally L¹; each origin form window has its fixed a<1,c>0. The positive
finite critical q is constructed. One native density point is selected before every order,
threshold and tested radius; membership in Z is not a pointwise representative-zero assertion.

The proof keeps B(x₀,r) centered at that point. R=‖x₀‖+2 encloses the centered unit ball; ordinary
weak derivatives restrict by proved native test inclusion. Compact-local L² on the whole space
supplies actual centered unit-ball mass via the compact closed ball. No PDE/state translation,
original global L²/H¹/H², boundary trace, a≥0, alternate weak-encoding equivalence, all-dimensional
Proposition 2.1, Carleman/UCP/nonvanishing or electronic HK theorem is asserted. The shared mass
core is norm-valued; coupled spin/Pauli/SOC estimates and matrix-potential recovery are not proved
by this scalar result. The established global-L² HasInfiniteOrderZero definition is unchanged.
-/
theorem exists_infinite_order_mass_point_of_positive_measure_zero_set {ι : Type*} [Fintype ι]
    (b : OrthonormalBasis ι ℝ E) (hn : 2 < Module.finrank ℝ E)
    {ψ : E → ℂ} {G : ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ univ volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) univ volume)
    (hder : ∀ i, ∂_{b i} (_root_.Distribution.ofFun (⊤ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⊤ : TopologicalSpace.Opens E) (G i) volume ⊤)
    {V : E → ℝ} (hV : LocallyIntegrable V volume)
    (hforms : ∀ R : ℝ, 0 < R → ∃ a : ℝ, a < 1 ∧ ∃ c : ℝ, 0 < c ∧
      ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
        (∫ x in ball (0:E) R, ‖V x‖*‖f x‖^2) ≤ a*∑ i, ‖(∂_{b i} f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (hweak : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f:E→ℂ) →
      (∑ i, ∫ x, G i x*conj ((∂_{b i} f : 𝓢(E,ℂ)) x))+(∫ x, (V x:ℂ)*ψ x*conj (f x)) = 0)
    {Z : Set E} (hZ : MeasurableSet Z) (hpos : volume Z ≠ 0) (hz : ψ =ᵐ[volume.restrict Z] 0) :
    ∃ x₀ ∈ Z, ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1 →
      IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ r) volume ∧
      (∫ x in ball x₀ r, ‖ψ x‖^2) ≤ C*r^k := by
  have hVc : LocallyIntegrable (fun x => (V x:ℂ)) volume := fun x =>
    Complex.ofRealCLM.integrableAtFilter_comp (hV x)
  obtain ⟨q,hq,hcrit⟩ := ProjectKoios.MeasureTheory.exists_positive_critical_exponent hn
  obtain ⟨x₀,hx₀,hd⟩ := ProjectKoios.MeasureTheory.exists_fixed_closedBall_density_point volume hZ hpos
  let R : ℝ := ‖x₀‖+2
  have hR : 0 < R := by dsimp [R]; positivity
  have hcenter : ball x₀ 1 ⊆ ball (0:E) R := by
    intro x hx
    rw [mem_ball_zero_iff]
    have hh : ‖x-x₀‖ < 1 := by simpa only [mem_ball,dist_eq_norm] using hx
    calc
      ‖x‖ = ‖(x-x₀)+x₀‖ := by rw [sub_add_cancel]
      _ ≤ ‖x-x₀‖+‖x₀‖ := norm_add_le _ _
      _ < R := by dsimp only [R]; linarith
  have hψR : ProjectKoios.MeasureTheory.LocallyMemL2On ψ (ball (0:E) R) volume :=
    fun K _ hK => hψ K (subset_univ _) hK
  have hGR : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) (ball (0:E) R) volume :=
    fun i K _ hK => hG i K (subset_univ _) hK
  have hderR i : ∂_{b i} (_root_.Distribution.ofFun (⟨ball (0:E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) ψ volume ⊤) =
      _root_.Distribution.ofFun (⟨ball (0:E) R,isOpen_ball⟩ : TopologicalSpace.Opens E) (G i) volume ⊤ := by
    exact ProjectKoios.Distribution.lineDerivOp_ofFun_eq_on_open_of_eq_on_top _
      (hψ.locallyIntegrableOn (Ω := ⊤)) ((hG i).locallyIntegrableOn (Ω := ⊤)) (b i) (hder i)
  have hm := hψ (closedBall x₀ 1) (subset_univ _) (isCompact_closedBall _ _)
  have hmc : IntegrableOn (fun x => ‖ψ x‖^2) (closedBall x₀ 1) volume :=
    (memLp_two_iff_integrable_sq_norm hm.aestronglyMeasurable).mp hm
  have hmass : IntegrableOn (fun x => ‖ψ x‖^2) (ball x₀ 1) volume := hmc.mono_set ball_subset_closedBall
  obtain ⟨a,ha,c,hc,hform⟩ := hforms R hR
  refine ⟨x₀,hx₀,?_⟩
  exact exists_centered_mass_decay_of_density R hR x₀ hcenter b hq hn hcrit hψR hGR hderR hVc a c
    (fun f hf => by simpa only [Complex.norm_real,Real.norm_eq_abs] using hform f hf)
    (fun f hf _ => hweak f hf) ha hc hmass hZ hz hd

end CenteredPositiveMeasure

/-!
## Q. Proof schematic

```mermaid
flowchart TD
    state["Actual complex L2 class<br/>unweighted squared norm integrable"]
    weights["Supplied integrability of inverse-power<br/>weighted squared norms; every real k >= 0"]
    center["Nontrivial real domain<br/>Lebesgue singleton at zero is null"]
    generic["ANALYSIS-WEIGHTED-LEM-001<br/>generic inverse-moment ball-mass bound"]
    quantitative["GARRIGUE2018-UCP-LEM-001<br/>mass B_r <= r^k times weighted mass B_1"]
    coefficient["Choose positive C_k = weighted mass + 1<br/>independent of radius"]
    flatness["GARRIGUE2018-UCP-LEM-002<br/>integral-mass infinite-order zero"]
    state --> quantitative
    weights --> quantitative
    center --> quantitative
    generic --> quantitative
    quantitative --> coefficient
    coefficient --> flatness
    decay["Supplied infinite-order mass decay<br/>choose order k+1 for positive k"]
    moments["ANALYSIS-WEIGHTED-LEM-002/003<br/>Tonelli layer cake in reciprocal radius<br/>finite density-measure transport"]
    reverse["GARRIGUE2018-UCP-LEM-003<br/>actual weighted integrability<br/>order zero from L2"]
    equivalence["GARRIGUE2018-UCP-LEM-004<br/>opening weighted-finiteness equivalence"]
    decay --> moments
    moments --> reverse
    state --> reverse
    reverse --> equivalence
    flatness --> equivalence
    cutoff["ANALYSIS-CUTOFF-LEM-001<br/>fixed bump rescaled with derivative bounds"]
    sourceCutoff["GARRIGUE2018-UCP-LEM-005<br/>strict outer and unit-ball support"]
    density["Actual H1 approximation<br/>function and first derivatives converge in L2"]
    form["ANALYSIS-FORM-LEM-001/002<br/>guarded Fatou closure of a nonnegative form"]
    sourceForm["GARRIGUE2018-UCP-LEM-006/007<br/>potential form extends to H1<br/>weighted squared differences tend to zero"]
    cutoff --> sourceCutoff
    density --> form
    potentialHyp["Local L1 complex potential<br/>supplied compact-smooth-test form bound"]
    potentialHyp --> form
    form --> sourceForm
    localFirst["Actual local L2 first weak derivatives on B1<br/>ordinary-to-tempered cutoff bridge"]
    cutoffH1["GARRIGUE2018-UCP-LEM-008<br/>actual cutoff state in global Bessel H1"]
    localFirst --> cutoffH1
    sourceCutoff --> cutoffH1
    weightedPair["ANALYSIS-PAIRING-LEM-001/002<br/>actual complex integrability and weighted Holder<br/>difference-mass pairing convergence"]
    sourcePair["GARRIGUE2018-UCP-LEM-009/010<br/>actual H1 complex pairing on B1<br/>explicit original-function representative transport"]
    sourceForm --> sourcePair
    actualH1["Actual global H1 u and v_n to v in H1<br/>original-function L2 realizations"]
    actualH1 --> sourcePair
    weightedPair --> sourcePair
    localRealized["ANALYSIS-LOCAL-LEM-024<br/>actual local first weak basis derivatives<br/>cutoff H1 function and derivative realizations"]
    auxiliary["ANALYSIS-CUTOFF-LEM-002<br/>auxiliary cutoff equals one near test support"]
    continuity["ANALYSIS-FORM-LEM-004/005/006<br/>actual integrability and continuous residual<br/>proved Bessel-norm density extends smooth equations"]
    initialWeak["Supplied first-order weak equation<br/>complex compact smooth tests only"]
    admissible["GARRIGUE2018-UCP-LEM-011<br/>actual eta squared psi H1 test<br/>a.e. weak gradient and integrable zero residual"]
    localizedCoefficients["Cutoff original function is global H1<br/>cutoff weak coefficient fields are actual L2<br/>no global homogeneous equation asserted"]
    form --> continuity
    weightedPair --> continuity
    localRealized --> localizedCoefficients
    auxiliary --> localizedCoefficients
    sourceCutoff --> auxiliary
    localizedCoefficients --> admissible
    potentialHyp --> admissible
    continuity --> admissible
    initialWeak --> admissible
    green["ANALYSIS-DENSITY-LEM-015 and LOCAL-LEM-025<br/>actual H1 Green identity<br/>integrable local correction and norm expansion"]
    square["ANALYSIS-SCHWARTZ-LEM-001/002<br/>ordinary square-Laplacian identity<br/>guarded correction integral"]
    energy["GARRIGUE2018-UCP-LEM-012<br/>exact real energy and form absorption<br/>no signs on a,c needed"]
    small["Supplied a below 1 and c positive<br/>actual B1 squared-mass integrability"]
    bound["GARRIGUE2018-UCP-LEM-013<br/>Caccioppoli local gradient-energy bound<br/>one positive constant for all 0 < r <= 1/2"]
    admissible --> energy
    green --> energy
    square --> energy
    sourceForm --> energy
    energy --> bound
    sourceCutoff --> bound
    small --> bound
    inputDecay["Supplied infinite-order original mass decay<br/>choose order k+2 for each real k >= 0"]
    gradientDecay["GARRIGUE2018-UCP-LEM-014<br/>actual first weak derivative mass decay<br/>constant A B_(k+2) 2^(k+2) before radius"]
    bound --> gradientDecay
    inputDecay --> gradientDecay
    critical["ANALYSIS-GNS-LEM-001/002/003<br/>native smooth GNS to actual H1<br/>critical n above 2 and positive q"]
    localSobolev["GARRIGUE2018-UCP-LEM-015<br/>actual local cutoff Lq and power integrability<br/>nonnegative kinetic correction A minus L"]
    critical --> localSobolev
    green --> localSobolev
    localRealized --> localSobolev
    kinetic["GARRIGUE2018-UCP-LEM-016<br/>exact cancellation controls actual cutoff kinetic norm<br/>one positive constant before radius"]
    holder["ANALYSIS-HOLDER-LEM-001/002<br/>actual finite-set square mass<br/>measurable a.e. zero-set removal"]
    zeroMass["GARRIGUE2018-UCP-LEM-017<br/>critical complement-measure mass bound<br/>same radii r and 2r; n above 2"]
    energy --> kinetic
    sourceCutoff --> kinetic
    small --> kinetic
    kinetic --> zeroMass
    critical --> zeroMass
    holder --> zeroMass
    volumeFactor["ANALYSIS-VOLUME-LEM-001<br/>finite closed-ball scaling cancels critical radius<br/>open complement bounded by closed complement"]
    relative["GARRIGUE2018-UCP-LEM-018<br/>relative-volume mass factor<br/>positive constant before zero set, threshold, radius"]
    densityPoint["ANALYSIS-DENSITYPOINT-LEM-001/002<br/>one fixed native density point<br/>uniform complement threshold below a chosen radius"]
    originDensity["Supplied origin density-one limit<br/>established origin interface preserved"]
    contraction["GARRIGUE2018-UCP-LEM-019<br/>each positive origin contraction has a uniform radius<br/>centered assembly is separate below"]
    zeroMass --> relative
    volumeFactor --> relative
    relative --> contraction
    densityPoint --> contraction
    originDensity --> contraction
    domainRestriction["ANALYSIS-LOCAL-LEM-026<br/>guarded native compact-test inclusion<br/>original functions and coordinates unchanged"]
    window["GARRIGUE2018-UCP-LEM-020/021/022<br/>R-window form closure, admissibility and exact energy<br/>R encloses the centered unit ball"]
    centered["GARRIGUE2018-UCP-LEM-023/024/025/026<br/>same centered actual energy state<br/>kinetic, critical Holder, Haar and small contraction"]
    normMass["ANALYSIS-MASS-LEM-001/002 and DYADIC-LEM-001<br/>actual norm-valued bounded-radius mass<br/>proved finite natural induction for every real order"]
    fixedDecay["GARRIGUE2018-UCP-LEM-027<br/>all-order actual scalar mass at the fixed center<br/>no global original regularity or state translation"]
    criticalQ["ANALYSIS-GNS-LEM-004<br/>construct positive finite critical q from n above 2"]
    selected["GARRIGUE2018-UCP-THM-001<br/>real V; selected scalar first-order weak interface<br/>one density point before all orders and radii"]
    boundary["Not all printed dimensions or weak encodings<br/>not Carleman, UCP, nonvanishing, spin/SOC operators<br/>not matrix-potential recovery or electronic HK"]
    domainRestriction --> window
    green --> window
    window --> centered
    critical --> centered
    holder --> centered
    volumeFactor --> centered
    densityPoint --> centered
    centered --> fixedDecay
    normMass --> fixedDecay
    fixedDecay --> selected
    densityPoint --> selected
    criticalQ --> selected
    selected --> boundary
```
-/

end ProjectKoios.Analysis.UniqueContinuation.Garrigue

/-!
## R. Centered weak-local H² derivative mass decay

This supporting assembly implements the selected real-potential ordinary weak-H² interface
of corrected v7, Lemma 2.2(ii), statement pp. 5–6 and proof p. 6. The supplied open window
contains the compact closed unit ball at one fixed center. All original functions, derivative
coordinates and the ordinary equation stay unchanged. Actual terminal masses come from that
compact guard, not merely from local regularity on an open unit ball.

Two source deltas are explicit. The printed appeal to part (i) does not supply a proved
unbounded square-root/form-order bridge here. Instead actual H² Green and weighted
Cauchy–Schwarz prove the needed gradient flatness directly. Laplacian localization and
absorption retain the source mechanism, with the proved looser cross-error coefficient eight;
the displayed coefficient four is not certified as a general Young estimate. The exact scalar
diagnostic is not a counterexample to the PDE or lemma. No source bytes are altered.

The original coefficient a is signed: only a < 1 is assumed, and max(a,0) < 1 is derived.
The first-order positive-measure theorem, its n > 2 restriction, alternate weak encodings,
unbounded operator-order bridge, corrected Carleman, UCP, physical HK and coupled Pauli/SOC
obligations remain separate. In particular there is no pointwise-zero conclusion or automatic
global-L² `HasInfiniteOrderZero` instance for an original weak-local function.
Complete nine-proof companion: `GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex`;
three-library candidates and qualified source delta: `AUD-SRC-054`.
-/

namespace ProjectKoios.Analysis.UniqueContinuation.Garrigue
open TopologicalSpace
open scoped Laplacian
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
local notation "P₂" => ProjectKoios.BesselPotentialSpace.toL2OfNonnegCLM 2 (by norm_num)
local notation "P₁" => ProjectKoios.BesselPotentialSpace.toL2CLM
local notation "D" => ProjectKoios.BesselPotentialSpace.lineDerivToL2CLM

/--
One actual centered H² cutoff carries its exact Laplacian product and uniform error bounds.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-028`.

Actual ordinary first and mixed second weak representatives on the supplied window suffice.
The same H¹ cutoff is upgraded to H² and identified through native distribution identities,
not equality of independently chosen witnesses. The L² coefficients and outer masses are
actual; original functions are not forced into global carriers. Complete proof:
`GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex`; `AUD-SRC-054`.
-/
lemma exists_centered_cutoff_two_localization_data {ι : Type*} [Fintype ι]
    (Ω : Opens E) (x₀ : E) (b : OrthonormalBasis ι ℝ E)
    {ψ : E → ℂ} {G : ι → E → ℂ} {H : ι → ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ Ω volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) Ω volume)
    (hH : ∀ i j, ProjectKoios.MeasureTheory.LocallyMemL2On (H i j) Ω volume)
    (hder : ∀ i, ∂_{b i} (Distribution.ofFun Ω ψ volume ⊤) = Distribution.ofFun Ω (G i) volume ⊤)
    (hderG : ∀ i j, ∂_{b j} (Distribution.ofFun Ω (G i) volume ⊤) = Distribution.ofFun Ω (H i j) volume ⊤)
    (hroom : closedBall x₀ 1 ⊆ Ω) :
    ∃ K : ℝ, 0 < K ∧ ∀ r : ℝ, 0 < r → r ≤ 1/2 →
      ∃ η : 𝓢(E,ℝ), HasCompactSupport (η : E → ℝ) ∧ (∀ x, 0 ≤ η x ∧ η x ≤ 1) ∧
        (∀ x ∈ closedBall x₀ r, η x = 1) ∧ tsupport (η : E → ℝ) ⊆ ball x₀ 1 ∧
      ∃ v : H^{2}(E,ℂ), ∃ p q t : Lp ℂ 2 (volume : Measure E),
        P₂ v =ᵐ[volume] (fun x => η x • ψ x) ∧
        p =ᵐ[volume] (fun x => η x • ∑ i, H i i x) ∧
        q =ᵐ[volume] (fun x => ∑ i, (∂_{b i} η : 𝓢(E,ℝ)) x • G i x) ∧
        t =ᵐ[volume] (fun x => (Δ η : 𝓢(E,ℝ)) x • ψ x) ∧
        ProjectKoios.BesselPotentialSpace.laplacianToL2CLM v = p+t+(2:ℝ) • q ∧
        ‖P₂ v‖^2 ≤ ∫ x in ball x₀ (2*r), ‖ψ x‖^2 ∧
        ‖p‖^2 ≤ ∫ x in ball x₀ (2*r), ‖∑ i, H i i x‖^2 ∧
        ‖q‖^2 ≤ (Fintype.card ι:ℝ)*K^2*(r⁻¹)^2*
          (∑ i, ∫ x in ball x₀ (2*r), ‖G i x‖^2) ∧
        ‖t‖^2 ≤ (Fintype.card ι:ℝ)^2*K^2*(r⁻¹)^4*
          (∫ x in ball x₀ (2*r), ‖ψ x‖^2) ∧
        (∑ i, ∫ x in ball x₀ r, ‖G i x‖^2) ≤
          2*(∑ i, ‖D (b i) (ProjectKoios.BesselPotentialSpace.orderInclusionCLM 2 1 (by norm_num) v)‖^2)+
          2*(Fintype.card ι:ℝ)*K^2*(r⁻¹)^2*(∫ x in ball x₀ (2*r), ‖ψ x‖^2) := by
  classical
  obtain ⟨K,hK,hcut⟩ := ProjectKoios.SchwartzMap.exists_scaled_schwartz_cutoff x₀
  refine ⟨K,hK,?_⟩
  intro r hr hr2
  obtain ⟨η,hηc,hηb,hη1,hηs,hηd⟩ := hcut r hr
  have hηs1 : tsupport (η : E → ℝ) ⊆ ball x₀ 1 :=
    hηs.trans (ball_subset_ball (by linarith : 2*r ≤ 1))
  have hηΩ : tsupport (η : E → ℝ) ⊆ Ω := hηs1.trans (ball_subset_closedBall.trans hroom)
  obtain ⟨v₁,hv₁,hDv₁⟩ := ProjectKoios.Distribution.exists_bessel_one_cutoff_of_locallyL2_basis_weak_derivatives
    Ω b hψ hG hder η hηc hηΩ
  obtain ⟨L,hLae,hL,hvH2⟩ := ProjectKoios.Distribution.exists_laplacian_L2_of_weak_hessian_cutoff
    Ω b hψ hG hH hder hderG η hηc hηΩ v₁ hDv₁
  let v : H^{2}(E,ℂ) := hvH2.toBesselPotentialSpace
  have hv : (v : 𝓢'(E,ℂ)) = (v₁ : 𝓢'(E,ℂ)) :=
    TemperedDistribution.MemSobolev.toBesselPotentialSpace_toDistr _
  have hIv : ProjectKoios.BesselPotentialSpace.orderInclusionCLM 2 1 (by norm_num) v = v₁ := by
    apply _root_.BesselPotentialSpace.ext
    exact (ProjectKoios.BesselPotentialSpace.orderInclusionCLM_toDistr 2 1 (by norm_num) v).trans hv
  have hPv : P₂ v = P₁ v₁ := by
    apply (LinearMap.ker_eq_bot.mp Lp.ker_toTemperedDistributionCLM_eq_bot :
      Function.Injective (Lp.toTemperedDistributionCLM ℂ volume 2))
    simp only [ContinuousLinearMap.coe_coe,Lp.toTemperedDistributionCLM_apply,
      ProjectKoios.BesselPotentialSpace.toL2OfNonnegCLM_toDistr,
      ProjectKoios.BesselPotentialSpace.toL2CLM_toDistr,hv]
  have hΔv : ProjectKoios.BesselPotentialSpace.laplacianToL2CLM v = L := by
    apply (LinearMap.ker_eq_bot.mp Lp.ker_toTemperedDistributionCLM_eq_bot :
      Function.Injective (Lp.toTemperedDistributionCLM ℂ volume 2))
    simp only [ContinuousLinearMap.coe_coe,Lp.toTemperedDistributionCLM_apply,
      ProjectKoios.BesselPotentialSpace.laplacianToL2CLM_toDistr,hv,hL]
  have hvψ : P₂ v =ᵐ[volume] (fun x => η x • ψ x) := by rw [hPv]; exact hv₁
  have htrace := (ProjectKoios.Distribution.trace_of_basis_weak_hessian_representatives
    Ω b hH hder hderG).1
  have hmψ := (ProjectKoios.MeasureTheory.LocallyMemL2On.integrableOn_sq_norm_ball_of_closedBall_subset
    Ω hψ x₀ 1 hroom).mono_set (ball_subset_ball (by linarith : 2*r ≤ 1))
  have hmG i := (ProjectKoios.MeasureTheory.LocallyMemL2On.integrableOn_sq_norm_ball_of_closedBall_subset
    Ω (hG i) x₀ 1 hroom).mono_set (ball_subset_ball (by linarith : 2*r ≤ 1))
  have hmL := (ProjectKoios.MeasureTheory.LocallyMemL2On.integrableOn_sq_norm_ball_of_closedBall_subset
    Ω htrace x₀ 1 hroom).mono_set (ball_subset_ball (by linarith : 2*r ≤ 1))
  have hd (j : ℕ) (hj : j ≤ 2) (i : ι) (x : E) :
      ‖(∂^{fun _ : Fin j => b i} η : 𝓢(E,ℝ)) x‖ ≤ K*(r⁻¹)^j := by
    rw [SchwartzMap.iteratedLineDerivOp_eq_iteratedFDeriv]
    calc
      _ ≤ ‖iteratedFDeriv ℝ j (η : E → ℝ) x‖ := by
        simpa only [b.norm_eq_one,Finset.prod_const_one,mul_one] using
          (iteratedFDeriv ℝ j (η : E → ℝ) x).le_opNorm (fun _ => b i)
      _ ≤ _ := hηd j hj x
  let dη (i : ι) : 𝓢(E,ℝ) := ∂_{b i} η
  let ddη (i : ι) : 𝓢(E,ℝ) := ∂_{b i} (dη i)
  have hd1 (i : ι) (x : E) : |dη i x| ≤ K*r⁻¹ := by
    simpa only [dη,← Real.norm_eq_abs,LineDeriv.iteratedLineDerivOp_one,pow_one]
      using hd 1 (by norm_num) i x
  have hd2 (i : ι) (x : E) : |ddη i x| ≤ K*(r⁻¹)^2 := by
    simpa only [dη,ddη,← Real.norm_eq_abs,LineDeriv.iteratedLineDerivOp_succ_left,
      LineDeriv.iteratedLineDerivOp_fin_zero,Fin.tail] using hd 2 (by norm_num) i x
  have hds i : tsupport (dη i : E → ℝ) ⊆ tsupport (η : E → ℝ) :=
    SchwartzMap.tsupport_lineDerivOp_subset (b i) η
  have hdds i : tsupport (ddη i : E → ℝ) ⊆ tsupport (η : E → ℝ) :=
    (SchwartzMap.tsupport_lineDerivOp_subset (b i) (dη i)).trans (hds i)
  have hdc i : HasCompactSupport (dη i : E → ℝ) :=
    hηc.of_isClosed_subset (isClosed_tsupport _) (hds i)
  have hddc i : HasCompactSupport (ddη i : E → ℝ) :=
    hηc.of_isClosed_subset (isClosed_tsupport _) (hdds i)
  have hη0 x (hx : x ∉ ball x₀ (2*r)) : η x = 0 :=
    image_eq_zero_of_notMem_tsupport (fun h => hx (hηs h))
  have hd0 i x (hx : x ∉ ball x₀ (2*r)) : dη i x = 0 :=
    image_eq_zero_of_notMem_tsupport (fun h => hx (hηs (hds i h)))
  have hdd0 i x (hx : x ∉ ball x₀ (2*r)) : ddη i x = 0 :=
    image_eq_zero_of_notMem_tsupport (fun h => hx (hηs (hdds i h)))
  have hp := htrace.memLp_schwartz_smul_of_hasCompactSupport (Ω := Ω) η hηc hηΩ
  have hQ i := (hG i).memLp_schwartz_smul_of_hasCompactSupport
    (Ω := Ω) (dη i) (hdc i) ((hds i).trans hηΩ)
  have hT i := hψ.memLp_schwartz_smul_of_hasCompactSupport
    (Ω := Ω) (ddη i) (hddc i) ((hdds i).trans hηΩ)
  have hJ i := hψ.memLp_schwartz_smul_of_hasCompactSupport
    (Ω := Ω) (dη i) (hdc i) ((hds i).trans hηΩ)
  have hA i := (hG i).memLp_schwartz_smul_of_hasCompactSupport (Ω := Ω) η hηc hηΩ
  let p : Lp ℂ 2 (volume : Measure E) := hp.toLp _
  let Q i : Lp ℂ 2 (volume : Measure E) := (hQ i).toLp _
  let T i : Lp ℂ 2 (volume : Measure E) := (hT i).toLp _
  let J i : Lp ℂ 2 (volume : Measure E) := (hJ i).toLp _
  let A i : Lp ℂ 2 (volume : Measure E) := (hA i).toLp _
  let q := ∑ i, Q i
  let t := ∑ i, T i
  have hpae : p =ᵐ[volume] (fun x => η x • ∑ i, H i i x) := hp.coeFn_toLp
  have hQae i : Q i =ᵐ[volume] (fun x => dη i x • G i x) := (hQ i).coeFn_toLp
  have hTae i : T i =ᵐ[volume] (fun x => ddη i x • ψ x) := (hT i).coeFn_toLp
  have hJae i : J i =ᵐ[volume] (fun x => dη i x • ψ x) := (hJ i).coeFn_toLp
  have hAae i : A i =ᵐ[volume] (fun x => η x • G i x) := (hA i).coeFn_toLp
  have hqae : q =ᵐ[volume] (fun x => ∑ i, (∂_{b i} η : 𝓢(E,ℝ)) x • G i x) := by
    filter_upwards [Lp.coeFn_fun_finsetSum Finset.univ Q,ae_all_iff.mpr hQae] with x hx ha
    exact hx.trans (Finset.sum_congr rfl (fun i _ => ha i))
  have htae : t =ᵐ[volume] (fun x => (Δ η : 𝓢(E,ℝ)) x • ψ x) := by
    filter_upwards [Lp.coeFn_fun_finsetSum Finset.univ T,ae_all_iff.mpr hTae] with x hx ha
    rw [hx]
    simp_rw [ha]
    rw [SchwartzMap.laplacian_eq_sum b η]
    simp only [sum_apply,Finset.sum_smul,dη,ddη]
  have hΔeq : ProjectKoios.BesselPotentialSpace.laplacianToL2CLM v = p+t+(2:ℝ) • q := by
    rw [hΔv]
    apply Lp.ext
    filter_upwards [hLae,hpae,hqae,htae,Lp.coeFn_add p t,
      Lp.coeFn_add (p+t) ((2:ℝ) • q),Lp.coeFn_smul (2:ℝ) q] with x hx hp' hq' ht' ha hb hs
    rw [hx,hb,Pi.add_apply,ha,Pi.add_apply,hs,Pi.smul_apply,hp',ht',hq']
    abel
  let N : ℝ := Fintype.card ι
  let M : ℝ := ∫ x in ball x₀ (2*r), ‖ψ x‖^2
  have hN : 0 ≤ N := Nat.cast_nonneg _
  have hM : 0 ≤ M := integral_nonneg fun x => sq_nonneg _
  have hPvbound : ‖P₂ v‖^2 ≤ M := by
    simpa only [one_pow,one_mul] using
      ProjectKoios.MeasureTheory.L2.norm_sq_le_mul_setIntegral_of_ae_smul (P₂ v)
        measurableSet_ball hvψ hmψ (B := 1) zero_le_one hη0
        (fun x _ => by rw [abs_of_nonneg (hηb x).1]; exact (hηb x).2)
  have hpbound : ‖p‖^2 ≤ ∫ x in ball x₀ (2*r), ‖∑ i, H i i x‖^2 := by
    simpa only [one_pow,one_mul] using
      ProjectKoios.MeasureTheory.L2.norm_sq_le_mul_setIntegral_of_ae_smul p
        measurableSet_ball hpae hmL (B := 1) zero_le_one hη0
        (fun x _ => by rw [abs_of_nonneg (hηb x).1]; exact (hηb x).2)
  have hQbound i : ‖Q i‖^2 ≤ K^2*(r⁻¹)^2*(∫ x in ball x₀ (2*r), ‖G i x‖^2) := by
    simpa only [mul_pow] using
      ProjectKoios.MeasureTheory.L2.norm_sq_le_mul_setIntegral_of_ae_smul (Q i)
        measurableSet_ball (hQae i) (hmG i) (B := K*r⁻¹) (by positivity)
        (hd0 i) (fun x _ => hd1 i x)
  have hTbound i : ‖T i‖^2 ≤ K^2*(r⁻¹)^4*M := by
    have hh := ProjectKoios.MeasureTheory.L2.norm_sq_le_mul_setIntegral_of_ae_smul (T i)
      measurableSet_ball (hTae i) hmψ (B := K*(r⁻¹)^2) (by positivity)
      (hdd0 i) (fun x _ => hd2 i x)
    convert hh using 1
    ring
  have hJbound i : ‖J i‖^2 ≤ K^2*(r⁻¹)^2*M := by
    simpa only [mul_pow] using
      ProjectKoios.MeasureTheory.L2.norm_sq_le_mul_setIntegral_of_ae_smul (J i)
        measurableSet_ball (hJae i) hmψ (B := K*r⁻¹) (by positivity)
        (hd0 i) (fun x _ => hd1 i x)
  have hqbound : ‖q‖^2 ≤ N*K^2*(r⁻¹)^2*
      (∑ i, ∫ x in ball x₀ (2*r), ‖G i x‖^2) := by
    calc
      _ ≤ N*∑ i, ‖Q i‖^2 := ProjectKoios.norm_sum_sq_le_card_mul_sum_sq Q
      _ ≤ N*∑ i, K^2*(r⁻¹)^2*(∫ x in ball x₀ (2*r), ‖G i x‖^2) :=
        mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ => hQbound i) hN
      _ = _ := by rw [← Finset.mul_sum]; ring
  have htbound : ‖t‖^2 ≤ N^2*K^2*(r⁻¹)^4*M := by
    calc
      _ ≤ N*∑ i, ‖T i‖^2 := ProjectKoios.norm_sum_sq_le_card_mul_sum_sq T
      _ ≤ N*∑ i : ι, K^2*(r⁻¹)^4*M :=
        mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ => hTbound i) hN
      _ = _ := by
        simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
        dsimp [N]
        ring
  have hgradient : (∑ i, ∫ x in ball x₀ r, ‖G i x‖^2) ≤
      2*(∑ i, ‖D (b i) (ProjectKoios.BesselPotentialSpace.orderInclusionCLM 2 1 (by norm_num) v)‖^2)+
      2*N*K^2*(r⁻¹)^2*M := by
    have hi i : (∫ x in ball x₀ r, ‖G i x‖^2) ≤
        2*‖D (b i) v₁‖^2+2*K^2*(r⁻¹)^2*M := by
      have heq : D (b i) v₁ = A i+J i := by
        apply Lp.ext
        filter_upwards [hDv₁ i,hAae i,hJae i,Lp.coeFn_add (A i) (J i)] with x hx ha hj hh
        rw [hh,Pi.add_apply,ha,hj]
        exact hx
      have hAi : A i = D (b i) v₁+(-J i) := by rw [heq]; abel
      have hy := ProjectKoios.norm_add_sq_le_of_pos (D (b i) v₁) (-J i) (α := 1) zero_lt_one
      rw [← hAi,norm_neg] at hy
      norm_num at hy
      have hinner : (∫ x in ball x₀ r, ‖G i x‖^2) ≤ ‖A i‖^2 := by
        have he : (fun x => ‖η x • G i x‖^2) =ᵐ[volume.restrict (ball x₀ r)]
            (fun x => ‖G i x‖^2) := by
          filter_upwards [ae_restrict_mem measurableSet_ball] with x hx
          rw [hη1 x (ball_subset_closedBall hx),one_smul]
        calc
          _ = ∫ x in ball x₀ r, ‖η x • G i x‖^2 := (integral_congr_ae he).symm
          _ ≤ ∫ x, ‖η x • G i x‖^2 := setIntegral_le_integral
            ((memLp_two_iff_integrable_sq_norm (hA i).aestronglyMeasurable).mp (hA i))
            (Eventually.of_forall fun x => sq_nonneg _)
          _ = _ := by
            rw [ProjectKoios.MeasureTheory.L2.norm_sq_eq_integral_sq_norm]
            exact integral_congr_ae ((hAae i).mono fun x hx =>
              (congrArg (fun z : ℂ => ‖z‖^2) hx).symm)
      nlinarith [hJbound i]
    calc
      _ ≤ ∑ i, (2*‖D (b i) v₁‖^2+2*K^2*(r⁻¹)^2*M) :=
        Finset.sum_le_sum fun i _ => hi i
      _ = _ := by
        rw [hIv]
        simp only [Finset.sum_add_distrib,← Finset.mul_sum,Finset.sum_const,
          Finset.card_univ,nsmul_eq_mul]
        dsimp [N]
        ring
  exact ⟨η,hηc,hηb,hη1,hηs1,v,p,q,t,hvψ,hpae,hqae,htae,hΔeq,
    hPvbound,hpbound,hqbound,htbound,hgradient⟩

/--
Finite actual compact-local H² masses give a uniform cutoff Laplacian bound with r^-4 loss.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-029`.

The cutoff is the actual state constructed above. All outer unit masses are derived through
compact closed-ball containment. This estimate supplies an interpolation prerequisite, not a
PDE or UCP endpoint. Complete proof:
`GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex`; `AUD-SRC-054`.
-/
lemma exists_centered_cutoff_two_apriori_bound {ι : Type*} [Fintype ι] (Ω : Opens E) (x₀ : E)
    (b : OrthonormalBasis ι ℝ E) {ψ : E → ℂ} {G : ι → E → ℂ} {H : ι → ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ Ω volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) Ω volume)
    (hH : ∀ i j, ProjectKoios.MeasureTheory.LocallyMemL2On (H i j) Ω volume)
    (hder : ∀ i, ∂_{b i} (Distribution.ofFun Ω ψ volume ⊤) = Distribution.ofFun Ω (G i) volume ⊤)
    (hderG : ∀ i j, ∂_{b j} (Distribution.ofFun Ω (G i) volume ⊤) = Distribution.ofFun Ω (H i j) volume ⊤)
    (hroom : closedBall x₀ 1 ⊆ Ω) :
    ∃ A : ℝ, 0 < A ∧ ∃ B : ℝ, 0 ≤ B ∧ ∀ r : ℝ, 0 < r → r ≤ 1/2 →
      ∃ η : 𝓢(E,ℝ), HasCompactSupport (η : E → ℝ) ∧ ∃ v : H^{2}(E,ℂ),
        P₂ v =ᵐ[volume] (fun x => η x • ψ x) ∧
        ‖P₂ v‖^2 ≤ ∫ x in ball x₀ (2*r), ‖ψ x‖^2 ∧
        ‖ProjectKoios.BesselPotentialSpace.laplacianToL2CLM v‖^2 ≤ A*(r⁻¹)^4 ∧
        (∑ i, ∫ x in ball x₀ r, ‖G i x‖^2) ≤
          2*(∑ i, ‖D (b i) (ProjectKoios.BesselPotentialSpace.orderInclusionCLM 2 1 (by norm_num) v)‖^2)+
          B*(r⁻¹)^2*(∫ x in ball x₀ (2*r), ‖ψ x‖^2) := by
  classical
  have htrace := (ProjectKoios.Distribution.trace_of_basis_weak_hessian_representatives
    Ω b hH hder hderG).1
  have hmψ := ProjectKoios.MeasureTheory.LocallyMemL2On.integrableOn_sq_norm_ball_of_closedBall_subset
    Ω hψ x₀ 1 hroom
  have hmG i := ProjectKoios.MeasureTheory.LocallyMemL2On.integrableOn_sq_norm_ball_of_closedBall_subset
    Ω (hG i) x₀ 1 hroom
  have hmL := ProjectKoios.MeasureTheory.LocallyMemL2On.integrableOn_sq_norm_ball_of_closedBall_subset
    Ω htrace x₀ 1 hroom
  let N : ℝ := Fintype.card ι
  let Mψ : ℝ := ∫ x in ball x₀ 1, ‖ψ x‖^2
  let MG : ℝ := ∑ i, ∫ x in ball x₀ 1, ‖G i x‖^2
  let ML : ℝ := ∫ x in ball x₀ 1, ‖∑ i, H i i x‖^2
  have hN : 0 ≤ N := Nat.cast_nonneg _
  have hMψ : 0 ≤ Mψ := integral_nonneg fun x => sq_nonneg _
  have hMG : 0 ≤ MG := Finset.sum_nonneg fun _ _ => integral_nonneg fun x => sq_nonneg _
  have hML : 0 ≤ ML := integral_nonneg fun x => sq_nonneg _
  obtain ⟨K,hK,hcut⟩ := exists_centered_cutoff_two_localization_data
    Ω x₀ b hψ hG hH hder hderG hroom
  let A : ℝ := 2*ML+4*N^2*K^2*Mψ+16*N*K^2*MG+1
  refine ⟨A,by dsimp [A]; positivity,2*N*K^2,by positivity,?_⟩
  intro r hr hr2
  obtain ⟨η,hηc,_,_,_,v,p,q,t,hv,_,_,_,hΔeq,hPv,hp,hq,ht,hgrad⟩ := hcut r hr hr2
  refine ⟨η,hηc,v,hv,hPv,?_,hgrad⟩
  have hs1 : 1 ≤ (r⁻¹)^2 := by
    have hh := mul_le_mul_of_nonneg_right (show r ≤ 1 by linarith) (inv_nonneg.mpr hr.le)
    simp only [mul_inv_cancel₀ hr.ne',one_mul] at hh
    nlinarith only [hh,sq_nonneg (r⁻¹-1)]
  have hs24 : (r⁻¹)^2 ≤ (r⁻¹)^4 := by nlinarith only [hs1,sq_nonneg ((r⁻¹)^2-1)]
  have hs4 : 1 ≤ (r⁻¹)^4 := hs1.trans hs24
  have hψr : (∫ x in ball x₀ (2*r), ‖ψ x‖^2) ≤ Mψ :=
    ProjectKoios.MeasureTheory.monotoneOn_integral_ball_sq_norm x₀ hmψ
      (show 2*r ≤ 1 by linarith) (show (1:ℝ) ≤ 1 from le_rfl) (by linarith)
  have hLr : (∫ x in ball x₀ (2*r), ‖∑ i, H i i x‖^2) ≤ ML :=
    ProjectKoios.MeasureTheory.monotoneOn_integral_ball_sq_norm x₀ hmL
      (show 2*r ≤ 1 by linarith) (show (1:ℝ) ≤ 1 from le_rfl) (by linarith)
  have hGr : (∑ i, ∫ x in ball x₀ (2*r), ‖G i x‖^2) ≤ MG := by
    apply Finset.sum_le_sum
    intro i _
    exact ProjectKoios.MeasureTheory.monotoneOn_integral_ball_sq_norm x₀ (hmG i)
      (show 2*r ≤ 1 by linarith) (show (1:ℝ) ≤ 1 from le_rfl) (by linarith)
  have hpr : ‖p‖^2 ≤ ML*(r⁻¹)^4 := (hp.trans hLr).trans (le_mul_of_one_le_right hML hs4)
  have htr : ‖t‖^2 ≤ (N^2*K^2*Mψ)*(r⁻¹)^4 := by
    calc
      _ ≤ N^2*K^2*(r⁻¹)^4*Mψ := ht.trans (mul_le_mul_of_nonneg_left hψr (by positivity))
      _ = _ := by ring
  have hqr : ‖q‖^2 ≤ (N*K^2*MG)*(r⁻¹)^4 := by
    calc
      _ ≤ N*K^2*(r⁻¹)^2*MG := hq.trans (mul_le_mul_of_nonneg_left hGr (by positivity))
      _ = (N*K^2*MG)*(r⁻¹)^2 := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hs24 (by positivity)
  have hh := ProjectKoios.norm_add_three_sq_le_of_pos p t q (α := 1) zero_lt_one
  rw [← hΔeq] at hh
  norm_num at hh
  calc
    _ ≤ 2*(ML*(r⁻¹)^4)+4*((N^2*K^2*Mψ)*(r⁻¹)^4)+
        16*((N*K^2*MG)*(r⁻¹)^4) := by linarith only [hh,hpr,htr,hqr]
    _ ≤ _ := by dsimp [A]; nlinarith only [pow_nonneg (inv_nonneg.mpr hr.le) 4]

/--
Actual H² Green and weighted Cauchy–Schwarz give a free-parameter local gradient mass estimate.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-030`.

No potential bound is used. The fixed constants precede all radii and positive Young
parameters. This proves the interpolation prerequisite rather than assuming it or an
unbounded form-order bridge. Complete proof:
`GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex`; `AUD-SRC-054`.
-/
lemma exists_centered_gradient_interpolation_bound {ι : Type*} [Fintype ι] (Ω : Opens E) (x₀ : E)
    (b : OrthonormalBasis ι ℝ E) {ψ : E → ℂ} {G : ι → E → ℂ} {H : ι → ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ Ω volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) Ω volume)
    (hH : ∀ i j, ProjectKoios.MeasureTheory.LocallyMemL2On (H i j) Ω volume)
    (hder : ∀ i, ∂_{b i} (Distribution.ofFun Ω ψ volume ⊤) = Distribution.ofFun Ω (G i) volume ⊤)
    (hderG : ∀ i j, ∂_{b j} (Distribution.ofFun Ω (G i) volume ⊤) = Distribution.ofFun Ω (H i j) volume ⊤)
    (hroom : closedBall x₀ 1 ⊆ Ω) :
    ∃ A : ℝ, 0 < A ∧ ∃ B : ℝ, 0 ≤ B ∧ ∀ r : ℝ, 0 < r → r ≤ 1/2 → ∀ α : ℝ, 0 < α →
      (∑ i, ∫ x in ball x₀ r, ‖G i x‖^2) ≤
        α*(∫ x in ball x₀ (2*r), ‖ψ x‖^2)+A*α⁻¹*(r⁻¹)^4+
        B*(r⁻¹)^2*(∫ x in ball x₀ (2*r), ‖ψ x‖^2) := by
  obtain ⟨A,hA,B,hB,hcut⟩ := exists_centered_cutoff_two_apriori_bound
    Ω x₀ b hψ hG hH hder hderG hroom
  refine ⟨A,hA,B,hB,?_⟩
  intro r hr hr2 α hα
  obtain ⟨η,_,v,_,hPv,hΔr,hgrad⟩ := hcut r hr hr2
  have hh := ProjectKoios.norm_add_sq_le_of_pos (‖P₂ v‖ : ℝ)
    (‖ProjectKoios.BesselPotentialSpace.laplacianToL2CLM v‖ : ℝ) hα
  simp only [Real.norm_eq_abs,sq_abs] at hh
  have hy : 2*‖P₂ v‖*‖ProjectKoios.BesselPotentialSpace.laplacianToL2CLM v‖ ≤
      α*‖P₂ v‖^2+α⁻¹*‖ProjectKoios.BesselPotentialSpace.laplacianToL2CLM v‖^2 := by
    nlinarith only [hh]
  have hT := mul_le_mul_of_nonneg_left
    (ProjectKoios.BesselPotentialSpace.sum_sq_lineDeriv_le_norm_mul_norm_laplacian b v)
    (by norm_num : (0:ℝ) ≤ 2)
  have hT' : 2*(∑ i, ‖D (b i) (ProjectKoios.BesselPotentialSpace.orderInclusionCLM 2 1 (by norm_num) v)‖^2) ≤
      2*‖P₂ v‖*‖ProjectKoios.BesselPotentialSpace.laplacianToL2CLM v‖ := by
    simpa only [mul_assoc] using hT
  calc
    _ ≤ (α*‖P₂ v‖^2+α⁻¹*‖ProjectKoios.BesselPotentialSpace.laplacianToL2CLM v‖^2)+
        B*(r⁻¹)^2*(∫ x in ball x₀ (2*r), ‖ψ x‖^2) :=
      hgrad.trans (add_le_add (hT'.trans hy) le_rfl)
    _ ≤ α*(∫ x in ball x₀ (2*r), ‖ψ x‖^2)+α⁻¹*(A*(r⁻¹)^4)+
        B*(r⁻¹)^2*(∫ x in ball x₀ (2*r), ‖ψ x‖^2) :=
      add_le_add (add_le_add (mul_le_mul_of_nonneg_left hPv hα.le)
        (mul_le_mul_of_nonneg_left hΔr (inv_nonneg.mpr hα.le))) le_rfl
    _ = _ := by ring

/--
Actual weak-local H² and original all-real-order mass flatness imply centered gradient mass flatness.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-031`.

Input order 2k+4 offsets the proved H² interpolation losses. Actual unit mass extends the
half-radius bound to every tested 0 < r ≤ 1. No potential or unbounded square-root bridge is
assumed. Complete proof: `GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex`;
`AUD-SRC-054`.
-/
lemma exists_centered_gradient_mass_decay_of_weak_hessian {ι : Type*} [Fintype ι]
    (Ω : Opens E) (x₀ : E) (b : OrthonormalBasis ι ℝ E)
    {ψ : E → ℂ} {G : ι → E → ℂ} {H : ι → ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ Ω volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) Ω volume)
    (hH : ∀ i j, ProjectKoios.MeasureTheory.LocallyMemL2On (H i j) Ω volume)
    (hder : ∀ i, ∂_{b i} (Distribution.ofFun Ω ψ volume ⊤) = Distribution.ofFun Ω (G i) volume ⊤)
    (hderG : ∀ i j, ∂_{b j} (Distribution.ofFun Ω (G i) volume ⊤) = Distribution.ofFun Ω (H i j) volume ⊤)
    (hroom : closedBall x₀ 1 ⊆ Ω)
    (hflat : ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1 →
      (∫ x in ball x₀ r, ‖ψ x‖^2) ≤ C*r^k) :
    ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1 →
      (∀ i, IntegrableOn (fun x => ‖G i x‖^2) (ball x₀ r) volume) ∧
      (∑ i, ∫ x in ball x₀ r, ‖G i x‖^2) ≤ C*r^k := by
  classical
  obtain ⟨A,hA,B,hB,hb⟩ := exists_centered_gradient_interpolation_bound
    Ω x₀ b hψ hG hH hder hderG hroom
  have hhalf := ProjectKoios.Asymptotics.exists_rpow_bound_of_young_interpolation hA.le hB hflat hb
  let MG : ℝ := ∑ i, ∫ x in ball x₀ 1, ‖G i x‖^2
  have hMG : 0 ≤ MG := Finset.sum_nonneg fun _ _ => integral_nonneg fun x => sq_nonneg _
  have hmG i := ProjectKoios.MeasureTheory.LocallyMemL2On.integrableOn_sq_norm_ball_of_closedBall_subset
    Ω (hG i) x₀ 1 hroom
  have hb1 (r : ℝ) (_ : 0 < r) (hr1 : r ≤ 1) :
      (∑ i, ∫ x in ball x₀ r, ‖G i x‖^2) ≤ MG := by
    apply Finset.sum_le_sum
    intro i _
    exact ProjectKoios.MeasureTheory.monotoneOn_integral_ball_sq_norm x₀ (hmG i)
      hr1 (show (1:ℝ) ≤ 1 from le_rfl) hr1
  have hall := ProjectKoios.Asymptotics.exists_rpow_bound_on_unit_of_on_half hMG hb1 hhalf
  intro k hk
  obtain ⟨C,hC,h⟩ := hall k hk
  exact ⟨C,hC,fun r hr hr1 => ⟨fun i => (hmG i).mono_set (ball_subset_ball hr1),h r hr hr1⟩⟩

/--
The centered squared-potential form closes on actual H² with signed a,c and local potential L².

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-032`.

The compact closed-ball guard gives a genuine indicator-potential L² function. No original
potential measurability outside the window is needed. Actual H² approximation and guarded
Fatou prove the weighted integral before the form estimate is used. Complete proof:
`GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex`; `AUD-SRC-054`.
-/
lemma squared_potential_form_bound_on_sobolev_two (Ω : Opens E) (x₀ : E) {V : E → ℝ}
    (hV : ProjectKoios.MeasureTheory.LocallyMemL2On V Ω volume)
    (hroom : closedBall x₀ 1 ⊆ Ω) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball x₀ 1, ‖V x‖^2*‖f x‖^2) ≤
        a*‖(Δ f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (u : H^{2}(E,ℂ)) :
    IntegrableOn (fun x => ‖V x‖^2*‖P₂ u x‖^2) (ball x₀ 1) volume ∧
    (∫ x in ball x₀ 1, ‖V x‖^2*‖P₂ u x‖^2) ≤
      a*‖ProjectKoios.BesselPotentialSpace.laplacianToL2CLM u‖^2+c*‖P₂ u‖^2 := by
  have hVb : MemLp V 2 (volume.restrict (ball x₀ 1)) :=
    (hV (closedBall x₀ 1) hroom (isCompact_closedBall x₀ 1)).mono_measure
      (Measure.restrict_mono ball_subset_closedBall le_rfl)
  have hVind : MemLp ((ball x₀ 1).indicator V) 2 volume :=
    (memLp_indicator_iff_restrict measurableSet_ball.nullMeasurableSet).mpr hVb
  let w : E → ℝ := fun x => ‖(ball x₀ 1).indicator V x‖^2
  have hw : AEStronglyMeasurable w volume := hVind.aestronglyMeasurable.norm.pow 2
  have hw0 : ∀ᵐ x ∂volume, 0 ≤ w x := Eventually.of_forall fun x => sq_nonneg _
  have hEq (f : E → ℂ) : (fun x => w x*‖f x‖^2) =
      (ball x₀ 1).indicator (fun x => ‖V x‖^2*‖f x‖^2) := by
    funext x
    by_cases hx : x ∈ ball x₀ 1 <;> simp [w,hx]
  have hint (f : E → ℂ) : (∫ x, w x*‖f x‖^2) =
      ∫ x in ball x₀ 1, ‖V x‖^2*‖f x‖^2 := by
    rw [hEq,integral_indicator measurableSet_ball]
  have hSmooth (f : 𝓢(E,ℂ)) (hf : HasCompactSupport (f : E → ℂ)) :
      Integrable (fun x => w x*‖f x‖^2) volume ∧
      (∫ x, w x*‖f x‖^2) ≤ a*‖(Δ f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2 := by
    have hp : MemLp (fun x => ((ball x₀ 1).indicator V x) • f x) 2 volume :=
      hVind.smul (f.memLp_top volume)
    have hi := (memLp_two_iff_integrable_sq_norm hp.aestronglyMeasurable).mp hp
    refine ⟨hi.congr (Eventually.of_forall fun x => ?_),?_⟩
    · change ‖((ball x₀ 1).indicator V x) • f x‖^2 = w x*‖f x‖^2
      rw [norm_smul,mul_pow]
    · rw [hint]
      exact hform f hf
  have h := ProjectKoios.BesselPotentialSpace.integral_weight_mul_sq_norm_le_of_compactlySupported_laplacian_bound
    hw hw0 a c hSmooth u
  refine ⟨?_,?_⟩
  · exact (integrable_indicator_iff measurableSet_ball).mp (by rw [← hEq]; exact h.1)
  · rw [← hint]
    exact h.2

/--
The guarded ordinary equation identifies the same actual cutoff trace with the squared-potential form.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-033`.

Both functions are genuinely locally integrable before `ofFun` injectivity is used. Its
conclusion is a.e. on the window; support then identifies the global cutoff mass. The real
a,c remain signed. Complete proof:
`GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex`; `AUD-SRC-054`.
-/
lemma squared_potential_controls_centered_cutoff_trace {ι : Type*} [Fintype ι]
    (Ω : Opens E) (x₀ : E) (b : OrthonormalBasis ι ℝ E)
    {ψ : E → ℂ} {G : ι → E → ℂ} {H : ι → ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ Ω volume)
    (hH : ∀ i j, ProjectKoios.MeasureTheory.LocallyMemL2On (H i j) Ω volume)
    (hder : ∀ i, ∂_{b i} (Distribution.ofFun Ω ψ volume ⊤) = Distribution.ofFun Ω (G i) volume ⊤)
    (hderG : ∀ i j, ∂_{b j} (Distribution.ofFun Ω (G i) volume ⊤) = Distribution.ofFun Ω (H i j) volume ⊤)
    (hroom : closedBall x₀ 1 ⊆ Ω) {V : E → ℝ}
    (hV : ProjectKoios.MeasureTheory.LocallyMemL2On V Ω volume)
    (hweak : (∑ i, ∂_{b i} (∂_{b i} (Distribution.ofFun Ω ψ volume ⊤))) =
      Distribution.ofFun Ω (fun x => V x • ψ x) volume ⊤) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball x₀ 1, ‖V x‖^2*‖f x‖^2) ≤
        a*‖(Δ f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (η : 𝓢(E,ℝ)) (hηs : tsupport (η : E → ℝ) ⊆ ball x₀ 1)
    (v : H^{2}(E,ℂ)) (p : Lp ℂ 2 (volume : Measure E))
    (hv : P₂ v =ᵐ[volume] (fun x => η x • ψ x))
    (hp : p =ᵐ[volume] (fun x => η x • ∑ i, H i i x)) :
    ‖p‖^2 ≤ a*‖ProjectKoios.BesselPotentialSpace.laplacianToL2CLM v‖^2+c*‖P₂ v‖^2 := by
  have htrace := ProjectKoios.Distribution.trace_of_basis_weak_hessian_representatives
    Ω b hH hder hderG
  have heq := Distribution.ofFun_injective htrace.1.locallyIntegrableOn
    (hV.locallyIntegrableOn_smul hψ) (htrace.2.trans hweak)
  have hOn : ∀ᵐ x ∂volume, x ∈ (Ω : Set E) → (∑ i, H i i x) = V x • ψ x :=
    (ae_restrict_iff' Ω.isOpen.measurableSet).mp heq
  have hpi : (fun x => ‖p x‖^2) =ᵐ[volume]
      (ball x₀ 1).indicator (fun x => ‖V x‖^2*‖P₂ v x‖^2) := by
    filter_upwards [hp,hv,hOn] with x hp' hv' he'
    by_cases hx : x ∈ ball x₀ 1
    · rw [indicator_of_mem hx,hp',hv',he' (hroom (ball_subset_closedBall hx))]
      simp only [norm_smul,mul_pow]
      ring
    · have hη0 : η x = 0 := image_eq_zero_of_notMem_tsupport (fun h => hx (hηs h))
      rw [indicator_of_notMem hx,hp',hη0,zero_smul,norm_zero,zero_pow (by norm_num : (2:ℕ) ≠ 0)]
  have hpiEq : ‖p‖^2 = ∫ x in ball x₀ 1, ‖V x‖^2*‖P₂ v x‖^2 := by
    rw [ProjectKoios.MeasureTheory.L2.norm_sq_eq_integral_sq_norm,
      integral_congr_ae hpi,integral_indicator measurableSet_ball]
  rw [hpiEq]
  exact (squared_potential_form_bound_on_sobolev_two Ω x₀ hV hroom a c hform v).2

/--
Derived max(a,0) control and the valid product-error estimate give Laplacian Caccioppoli with r^-4 loss.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-034`.

Only the original a < 1 and c > 0 are assumed. The usable nonnegative coefficient, positive
Young parameter and strictly positive absorption denominator are proved before all radii.
The actual same-state product uses error coefficient eight, not the uncertified printed four.
Complete proof: `GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex`; `AUD-SRC-054`.
-/
lemma exists_centered_laplacian_caccioppoli_of_squared_form {ι : Type*} [Fintype ι]
    (Ω : Opens E) (x₀ : E) (b : OrthonormalBasis ι ℝ E)
    {ψ : E → ℂ} {G : ι → E → ℂ} {H : ι → ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ Ω volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) Ω volume)
    (hH : ∀ i j, ProjectKoios.MeasureTheory.LocallyMemL2On (H i j) Ω volume)
    (hder : ∀ i, ∂_{b i} (Distribution.ofFun Ω ψ volume ⊤) = Distribution.ofFun Ω (G i) volume ⊤)
    (hderG : ∀ i j, ∂_{b j} (Distribution.ofFun Ω (G i) volume ⊤) = Distribution.ofFun Ω (H i j) volume ⊤)
    (hroom : closedBall x₀ 1 ⊆ Ω) {V : E → ℝ}
    (hV : ProjectKoios.MeasureTheory.LocallyMemL2On V Ω volume)
    (hweak : (∑ i, ∂_{b i} (∂_{b i} (Distribution.ofFun Ω ψ volume ⊤))) =
      Distribution.ofFun Ω (fun x => V x • ψ x) volume ⊤) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball x₀ 1, ‖V x‖^2*‖f x‖^2) ≤
        a*‖(Δ f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (ha : a < 1) (hc : 0 < c) :
    ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1/2 →
      IntegrableOn (fun x => ‖∑ i, H i i x‖^2) (ball x₀ r) volume ∧
      (∫ x in ball x₀ r, ‖∑ i, H i i x‖^2) ≤ C*(r⁻¹)^4*
        ((∫ x in ball x₀ (2*r), ‖ψ x‖^2)+(∑ i, ∫ x in ball x₀ (2*r), ‖G i x‖^2)) := by
  classical
  obtain ⟨K,hK,hcut⟩ := exists_centered_cutoff_two_localization_data
    Ω x₀ b hψ hG hH hder hderG hroom
  let N : ℝ := Fintype.card ι
  let A : ℝ := max a 0
  have hN : 0 ≤ N := Nat.cast_nonneg _
  have hA0 : 0 ≤ A := le_max_right _ _
  have hA1 : A < 1 := max_lt ha zero_lt_one
  let δ : ℝ := (1-A)/2
  have hδ : 0 < δ := by dsimp [δ]; linarith only [hA1]
  have hδeq : 2*δ = 1-A := by dsimp [δ]; ring
  let γ : ℝ := 1-A*(1+δ)
  have hγ : 0 < γ := by
    have hh := mul_nonneg (show 0 ≤ 1-A by linarith only [hA1]) hδ.le
    dsimp [γ]
    nlinarith only [hh,hδ,hδeq]
  let Dψ : ℝ := 2*(1+δ⁻¹)*N^2*K^2+c
  let DG : ℝ := 8*(1+δ⁻¹)*N*K^2
  have hDψ : 0 ≤ Dψ := by dsimp [Dψ]; positivity
  have hDG : 0 ≤ DG := by dsimp [DG]; positivity
  let Num : ℝ := Dψ+DG+1
  have hNum : 0 < Num := by dsimp [Num]; positivity
  let C : ℝ := Num/γ
  refine ⟨C,by dsimp [C]; positivity,?_⟩
  intro r hr hr2
  obtain ⟨η,_,_,hη1,hηs,v,p,q,t,hv,hp,_,_,hΔeq,hPv,_,hq,ht,_⟩ := hcut r hr hr2
  have hrel := squared_potential_controls_centered_cutoff_trace
    Ω x₀ b hψ hH hder hderG hroom hV hweak a c hform η hηs v p hv hp
  have hrelA : ‖p‖^2 ≤ A*‖ProjectKoios.BesselPotentialSpace.laplacianToL2CLM v‖^2+c*‖P₂ v‖^2 :=
    hrel.trans (add_le_add (mul_le_mul_of_nonneg_right (le_max_left a 0) (sq_nonneg _)) le_rfl)
  have herr := ProjectKoios.norm_sq_le_error_of_relative_bound p t q hA0 hA1.le hδ
    (by rw [← hΔeq]; exact hrelA)
  let U : ℝ := ∫ x in ball x₀ (2*r), ‖ψ x‖^2
  let W : ℝ := ∑ i, ∫ x in ball x₀ (2*r), ‖G i x‖^2
  have hU : 0 ≤ U := integral_nonneg fun x => sq_nonneg _
  have hW : 0 ≤ W := Finset.sum_nonneg fun _ _ => integral_nonneg fun x => sq_nonneg _
  have hs1 : 1 ≤ (r⁻¹)^2 := by
    have hh := mul_le_mul_of_nonneg_right (show r ≤ 1 by linarith only [hr2])
      (inv_nonneg.mpr hr.le)
    simp only [mul_inv_cancel₀ hr.ne',one_mul] at hh
    nlinarith only [hh,sq_nonneg (r⁻¹-1)]
  have hs24 : (r⁻¹)^2 ≤ (r⁻¹)^4 := by nlinarith only [hs1,sq_nonneg ((r⁻¹)^2-1)]
  have hs4 : 1 ≤ (r⁻¹)^4 := hs1.trans hs24
  have hPv4 : ‖P₂ v‖^2 ≤ (r⁻¹)^4*U :=
    hPv.trans (by simpa only [one_mul] using mul_le_mul_of_nonneg_right hs4 hU)
  have hq4 : ‖q‖^2 ≤ N*K^2*(r⁻¹)^4*W := by
    calc
      _ ≤ N*K^2*(r⁻¹)^2*W := hq
      _ = (N*K^2*W)*(r⁻¹)^2 := by ring
      _ ≤ (N*K^2*W)*(r⁻¹)^4 := mul_le_mul_of_nonneg_left hs24 (by positivity)
      _ = _ := by ring
  have hDψNum : Dψ ≤ Num := by dsimp [Num]; linarith only [hDG]
  have hDGNum : DG ≤ Num := by dsimp [Num]; linarith only [hDψ]
  have hbound : γ*‖p‖^2 ≤ Num*(r⁻¹)^4*(U+W) := by
    calc
      _ ≤ 2*(1+δ⁻¹)*‖t‖^2+8*(1+δ⁻¹)*‖q‖^2+c*‖P₂ v‖^2 := herr
      _ ≤ 2*(1+δ⁻¹)*(N^2*K^2*(r⁻¹)^4*U)+8*(1+δ⁻¹)*(N*K^2*(r⁻¹)^4*W)+
          c*((r⁻¹)^4*U) :=
        add_le_add (add_le_add (mul_le_mul_of_nonneg_left ht (by positivity))
          (mul_le_mul_of_nonneg_left hq4 (by positivity))) (mul_le_mul_of_nonneg_left hPv4 hc.le)
      _ = Dψ*(r⁻¹)^4*U+DG*(r⁻¹)^4*W := by dsimp [Dψ,DG]; ring
      _ ≤ Num*(r⁻¹)^4*U+Num*(r⁻¹)^4*W :=
        add_le_add
          (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hDψNum (by positivity)) hU)
          (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hDGNum (by positivity)) hW)
      _ = _ := by ring
  have hpbound : ‖p‖^2 ≤ C*(r⁻¹)^4*(U+W) := by
    apply (mul_le_mul_iff_right₀ hγ).mp
    calc
      _ ≤ _ := hbound
      _ = _ := by dsimp [C]; field_simp [hγ.ne']
  have hpr : p =ᵐ[volume.restrict (ball x₀ r)] (fun x => ∑ i, H i i x) := by
    filter_upwards [ae_restrict_of_ae hp,ae_restrict_mem measurableSet_ball] with x hx hrx
    rw [hx,hη1 x (ball_subset_closedBall hrx),one_smul]
  have hi := ProjectKoios.MeasureTheory.L2.integrableOn_sq_norm_and_integral_le_norm_sq_of_ae p hpr
  exact ⟨hi.1,hi.2.trans hpbound⟩

/--
Proved Laplacian localization and absorption transfer original and gradient flatness using input order k+4.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-035`.

The actual unit trace mass extends the half-radius estimate to all tested radii up to one.
This is derivative-mass transfer, not UCP or pointwise vanishing. Complete proof:
`GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex`; `AUD-SRC-054`.
-/
lemma exists_centered_laplacian_mass_decay_of_squared_form {ι : Type*} [Fintype ι]
    (Ω : Opens E) (x₀ : E) (b : OrthonormalBasis ι ℝ E)
    {ψ : E → ℂ} {G : ι → E → ℂ} {H : ι → ι → E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ Ω volume)
    (hG : ∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) Ω volume)
    (hH : ∀ i j, ProjectKoios.MeasureTheory.LocallyMemL2On (H i j) Ω volume)
    (hder : ∀ i, ∂_{b i} (Distribution.ofFun Ω ψ volume ⊤) = Distribution.ofFun Ω (G i) volume ⊤)
    (hderG : ∀ i j, ∂_{b j} (Distribution.ofFun Ω (G i) volume ⊤) = Distribution.ofFun Ω (H i j) volume ⊤)
    (hroom : closedBall x₀ 1 ⊆ Ω) {V : E → ℝ}
    (hV : ProjectKoios.MeasureTheory.LocallyMemL2On V Ω volume)
    (hweak : (∑ i, ∂_{b i} (∂_{b i} (Distribution.ofFun Ω ψ volume ⊤))) =
      Distribution.ofFun Ω (fun x => V x • ψ x) volume ⊤) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball x₀ 1, ‖V x‖^2*‖f x‖^2) ≤
        a*‖(Δ f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (ha : a < 1) (hc : 0 < c)
    (hflat : ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1 →
      (∫ x in ball x₀ r, ‖ψ x‖^2) ≤ C*r^k) :
    ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1 →
      IntegrableOn (fun x => ‖∑ i, H i i x‖^2) (ball x₀ r) volume ∧
      (∫ x in ball x₀ r, ‖∑ i, H i i x‖^2) ≤ C*r^k := by
  classical
  obtain ⟨A,hA,hestimate⟩ := exists_centered_laplacian_caccioppoli_of_squared_form
    Ω x₀ b hψ hG hH hder hderG hroom hV hweak a c hform ha hc
  have hgrad := exists_centered_gradient_mass_decay_of_weak_hessian
    Ω x₀ b hψ hG hH hder hderG hroom hflat
  have htrace := (ProjectKoios.Distribution.trace_of_basis_weak_hessian_representatives
    Ω b hH hder hderG).1
  have hmL := ProjectKoios.MeasureTheory.LocallyMemL2On.integrableOn_sq_norm_ball_of_closedBall_subset
    Ω htrace x₀ 1 hroom
  have hhalf : ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1/2 →
      (∫ x in ball x₀ r, ‖∑ i, H i i x‖^2) ≤ C*r^k := by
    intro k hk
    obtain ⟨B,hB,hψdec⟩ := hflat (k+4) (by linarith)
    obtain ⟨C,hC,hGdec⟩ := hgrad (k+4) (by linarith)
    refine ⟨A*(B+C)*(2:ℝ)^(k+4),by positivity,?_⟩
    intro r hr hr2
    have h := (hestimate r hr hr2).2
    calc
      _ ≤ A*(r⁻¹)^4*((B*(2*r)^(k+4))+(C*(2*r)^(k+4))) := by
        apply h.trans
        apply mul_le_mul_of_nonneg_left _ (by positivity : 0 ≤ A*(r⁻¹)^4)
        exact add_le_add (hψdec (2*r) (by positivity) (by linarith))
          ((hGdec (2*r) (by positivity) (by linarith)).2)
      _ = A*(B+C)*(2:ℝ)^(k+4)*r^k := by
        rw [Real.mul_rpow (by norm_num : (0:ℝ) ≤ 2) hr.le,Real.rpow_add hr,Real.rpow_ofNat]
        field_simp [hr.ne']
  let ML : ℝ := ∫ x in ball x₀ 1, ‖∑ i, H i i x‖^2
  have hML : 0 ≤ ML := integral_nonneg fun x => sq_nonneg _
  have hb (r : ℝ) (_ : 0 < r) (hr1 : r ≤ 1) :
      (∫ x in ball x₀ r, ‖∑ i, H i i x‖^2) ≤ ML :=
    ProjectKoios.MeasureTheory.monotoneOn_integral_ball_sq_norm x₀ hmL
      hr1 (show (1:ℝ) ≤ 1 from le_rfl) hr1
  have hall := ProjectKoios.Asymptotics.exists_rpow_bound_on_unit_of_on_half hML hb hhalf
  intro k hk
  obtain ⟨C,hC,h⟩ := hall k hk
  exact ⟨C,hC,fun r hr hr1 => ⟨hmL.mono_set (ball_subset_ball hr1),h r hr hr1⟩⟩

/--
The selected real-potential weak-H² interface gives gradient and Laplacian mass flatness at the same fixed center.

Project Koios declaration ID: `GARRIGUE2018-UCP-LEM-036`.

Genuine compact-local L² of ψ guards its native local-H² distribution predicate. The ordinary
trace equation identifies Vψ as the actual locally-L² Laplacian representative. One collection
of first weak representatives is selected before all real orders and radii; positive constants
precede every tested 0 < r ≤ 1, with actual square integrability returned. There is no original
global L²/H¹/H², pointwise-zero, alternate-encoding, unbounded operator-order, UCP, physical HK
or coupled Pauli/SOC assertion. The source's Laplacian localization/absorption mechanism is
retained with the disclosed valid error coefficient eight; gradient transfer uses proved H²
interpolation. Complete proof: `GARRIGUE2018-UCP-LEM-036-centered-derivative-decay.tex`;
`AUD-SRC-054`.
-/
lemma exists_centered_derivative_mass_decay_of_squared_form {ι : Type*} [Fintype ι]
    (Ω : Opens E) (x₀ : E) (b : OrthonormalBasis ι ℝ E) {ψ : E → ℂ}
    (hψ : ProjectKoios.MeasureTheory.LocallyMemL2On ψ Ω volume)
    (hH2 : ProjectKoios.Distribution.MemLocalSobolevTwo (Distribution.ofFun Ω ψ volume ⊤))
    (hroom : closedBall x₀ 1 ⊆ Ω) {V : E → ℝ}
    (hV : ProjectKoios.MeasureTheory.LocallyMemL2On V Ω volume)
    (hweak : (∑ i, ∂_{b i} (∂_{b i} (Distribution.ofFun Ω ψ volume ⊤))) =
      Distribution.ofFun Ω (fun x => V x • ψ x) volume ⊤) (a c : ℝ)
    (hform : ∀ f : 𝓢(E,ℂ), HasCompactSupport (f : E → ℂ) →
      (∫ x in ball x₀ 1, ‖V x‖^2*‖f x‖^2) ≤
        a*‖(Δ f : 𝓢(E,ℂ)).toLp 2‖^2+c*‖f.toLp 2‖^2)
    (ha : a < 1) (hc : 0 < c)
    (hflat : ∀ k : ℝ, 0 ≤ k → ∃ C : ℝ, 0 < C ∧ ∀ r : ℝ, 0 < r → r ≤ 1 →
      (∫ x in ball x₀ r, ‖ψ x‖^2) ≤ C*r^k) :
    ∃ G : ι → E → ℂ,
      (∀ i, ProjectKoios.MeasureTheory.LocallyMemL2On (G i) Ω volume) ∧
      (∀ i, ∂_{b i} (Distribution.ofFun Ω ψ volume ⊤) = Distribution.ofFun Ω (G i) volume ⊤) ∧
      ProjectKoios.MeasureTheory.LocallyMemL2On (fun x => V x • ψ x) Ω volume ∧
      ∀ k : ℝ, 0 ≤ k → ∃ Cg : ℝ, 0 < Cg ∧ ∃ Cl : ℝ, 0 < Cl ∧ ∀ r : ℝ, 0 < r → r ≤ 1 →
        (∀ i, IntegrableOn (fun x => ‖G i x‖^2) (ball x₀ r) volume) ∧
        IntegrableOn (fun x => ‖V x • ψ x‖^2) (ball x₀ r) volume ∧
        (∑ i, ∫ x in ball x₀ r, ‖G i x‖^2) ≤ Cg*r^k ∧
        (∫ x in ball x₀ r, ‖V x • ψ x‖^2) ≤ Cl*r^k := by
  classical
  obtain ⟨G,H,hG,hH,hder,hderG⟩ :=
    ProjectKoios.Distribution.exists_basis_weak_hessian_representatives Ω b hH2
  have hgrad := exists_centered_gradient_mass_decay_of_weak_hessian
    Ω x₀ b hψ hG hH hder hderG hroom hflat
  have hlap := exists_centered_laplacian_mass_decay_of_squared_form
    Ω x₀ b hψ hG hH hder hderG hroom hV hweak a c hform ha hc hflat
  have htrace := ProjectKoios.Distribution.trace_of_basis_weak_hessian_representatives
    Ω b hH hder hderG
  have heq := Distribution.ofFun_injective htrace.1.locallyIntegrableOn
    (hV.locallyIntegrableOn_smul hψ) (htrace.2.trans hweak)
  refine ⟨G,hG,hder,
    ProjectKoios.Distribution.potential_smul_locallyMemL2_of_weak_eq b hV hψ hH2 hweak,?_⟩
  intro k hk
  obtain ⟨Cg,hCg,hg⟩ := hgrad k hk
  obtain ⟨Cl,hCl,hl⟩ := hlap k hk
  refine ⟨Cg,hCg,Cl,hCl,?_⟩
  intro r hr hr1
  obtain ⟨hGint,hGbound⟩ := hg r hr hr1
  obtain ⟨hLint,hLbound⟩ := hl r hr hr1
  have hsub : ball x₀ r ⊆ Ω := (ball_subset_ball hr1).trans (ball_subset_closedBall.trans hroom)
  have heqr := (ae_restrict_of_ae_restrict_of_subset hsub heq).mono fun x hx =>
    congrArg (fun z : ℂ => ‖z‖^2) hx
  exact ⟨hGint,hLint.congr heqr,hGbound,(integral_congr_ae heqr).symm.le.trans hLbound⟩

end ProjectKoios.Analysis.UniqueContinuation.Garrigue

/-!
## S. Second-order proof schematic

```mermaid
flowchart TD
    weak["Actual weak-local H2 and closed centered unit ball inside the window"]
    cutoff["LEM028: same actual cutoff H2 state and exact Laplacian product"]
    interpolation["LEM029..031: proved H2 Green/interpolation and gradient flatness"]
    form["Supplied real local L2 V and squared smooth form<br/>FORM007 and LEM032: genuine H2 closure"]
    flatness["Supplied original mass flatness<br/>every nonnegative real order"]
    equation["LEM033: guarded ordinary weak equation identifies the actual cutoff trace"]
    absorb["LEM034: derive max a zero, positive denominator and valid error coefficient eight"]
    lap["LEM035: original and gradient orders k+4 absorb the r^-4 loss"]
    result["LEM036: same fixed center; actual gradient and Laplacian masses; every real order"]
    boundary["No pointwise zero, operator-order bridge, Carleman, UCP or coupled-system claim"]
    weak --> cutoff --> interpolation
    form --> equation --> absorb --> lap --> result --> boundary
    cutoff --> equation
    cutoff --> absorb
    interpolation --> lap
    flatness --> interpolation
    flatness --> lap
```
-/
