/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
Formal proof completed: 2026-10-20
-/
module

public import Mathlib.Analysis.Calculus.Deriv.Polynomial
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Tactic.LinearCombination
public import Physlib.Mathematics.SpecialFunctions.PhysHermite
public import Physlib.QuantumMechanics.HarmonicOscillator.Eigenstates
public import Physlib.Units.WithDim.Energy

/-!
# Hermite eigenfunctions and explicit physical oscillator scales

Preserved dimensionless Hermite functions are linked to Physlib eigenfunctions and unit-aware energy ratios.

## i. Overview

The historical real-polynomial construction is retained exactly: `H₀ = 1` and
`Hₙ₊₁ = 2 X Hₙ - Hₙ'`. The coefficient-map bridge identifies it with Physlib's **physicists'**
`Polynomial.physHermite : ℕ → Polynomial ℤ`, mapped along `Int.castRingHom ℝ`. Eligible lowering
and three-term recurrence proofs reuse that upstream API; no second polynomial convention is
introduced. Mathlib's separate `Polynomial.hermite` uses the probabilists' convention.

The residual equation and real calculus give the eigenvalue `n + 1/2` for the pointwise function
`Hₙ(x) exp (-x²/2)`. Coordinates and the differential expression are dimensionless, and the function
is unnormalized. The polynomial bridge alone does not identify it with Physlib's normalized physical
`Q.eigenstate`, a continuum `L²` class, or a vector in a Hamiltonian domain. Such a bridge additionally
requires scale, normalization, scalar, and representative conventions. Section E supplies an explicit
pointwise formula for the adopted complex Schwartz eigenfunction using `Q.ξ` and `Q.eigenCoeff`.
It does not equate the unscaled legacy function with a normalized vector. The separately proved
continuum oscillator basis and closure results remain separate.

Physical energy is represented using Physlib's `DimEnergy`, `Dimensionful`, and unit choices, not a
new units framework. The native real-valued oscillator uses Physlib's fixed Planck-constant
convention; the boundary construction records its energy in that native SI reference and permits
reading it in any working unit choice. Ratios to a supplied positive reference energy are invariant
under the unit choice. For a Hartree reference this gives `Eₙ/Eₕ = Ω(n+1/2)`, not `n+1/2` unless
`Ω = 1`. No Hartree constant, electron mass, CODATA decimal, or numerical physical enclosure is
defined here. Reference mass/length/energy magnitudes must be supplied with an explicit compatibility
relation before the atomic-form coefficient and length identities apply.

## ii. Key results

- `physicistsHermitePolynomial_eq_map_physHermite`: exact integer-to-real polynomial identification.
- `derivative_physicistsHermitePolynomial`: Physlib-backed lowering identity.
- `physicistsHermitePolynomial_succ_eq_three_term`: Physlib-backed three-term recurrence.
- `physicistsHermiteDifferentialResidual_eq_zero`: polynomial Hermite equation.
- `dimensionlessHarmonicOscillator_hermiteGaussianFunction`: unnormalized pointwise eigenfunction.
- `eigenfunction_eq_scaled_hermiteGaussianFunction`: actual Physlib Schwartz-function formula with explicit scale, amplitude, and complexification.
- `oneDimensionalEigenEnergyQuantity_ratio`: physical eigenenergy relative to a supplied energy, in any working units.
- `referenceKineticCoefficient_eq`, `referencePotentialCoefficient_eq`, and `referenceLengthRatio_sq`: calibrated reference-scale conversion identities.

## iii. Table of contents

- A. Preserved construction and upstream polynomial bridge
- B. Polynomial differential equation
- C. Hermite--Gaussian calculus
- D. Pointwise dimensionless eigenfunction
- E. Physical eigenfunctions and reference-unit conversion
- F. Proof schematic

## iv. References

- Physlib commit `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`,
  `Physlib/Mathematics/SpecialFunctions/PhysHermite.lean`, section A:
  `Polynomial.physHermite`, `physHermite_succ`, `derivative_physHermite`, and `physHermite_succ'`.
  Adaptation is coefficient mapping from `ℤ[X]` to `ℝ[X]`, not eigenstate normalization.
- The same Physlib revision, `QuantumMechanics/HarmonicOscillator/Eigenstates.lean`:
  `eigenfunction_apply`, `eigenCoeff`, and `eigenEnergy`; `Basic.lean`: `ξ_sq`.
  `Units/WithDim/Energy.lean` and `Units/Basic.lean` supply the energy carrier and unit covariance.
  `QuantumMechanics/PlanckConstant.lean` retains its fixed positive decimal; it is not reset to one.
- Repository computational-convention crosswalk: `HarmonicOscillator/README.md`,
  owner `ksdft2effmass` at `2229777163882c3452b950b8b21db86c7ea43511`.
  The source selects conventions, not a runtime correctness claim.
- Barton Zwiebach, *Mastering Quantum Mechanics: Essentials, Theory, and Applications*, MIT Press
  (2022), chapter 9, §9.2, equation (9.2.32) for the evaluated Hermite equation; equations
  (9.1.19), (9.2.30), and (9.2.35)--(9.2.37) fix the energy/normalization comparison.
  Located-source candidate `AUD-SRC-031` records inspected bytes and unresolved References authority.
  The book's unit-free energy is twice this module's eigenvalue, and its physical coordinate is not
  the dimensionless coordinate here; no normalized-eigenstate identity is inferred.
- Complete textbook-style mathematical proofs with actual `amsthm` environments:
  [polynomial equation dossier](../../../proofs/QuantumMechanics/HarmonicOscillator/QHO-HERMITE-THM-001-physicists-hermite-differential-equation.tex)
  and [pointwise eigenfunction dossier](../../../proofs/QuantumMechanics/HarmonicOscillator/QHO-HERMITE-THM-002-hermite-gaussian-eigenfunction.tex).
  They expand the coefficient map, lowering induction, formal/evaluated derivatives, Gaussian
  calculus, and final algebra without changing the exact Lean statements.

## F. Proof schematic

```mermaid
flowchart TD
    local["QHO-HERMITE-DEF-001; LEM-001/002<br/>preserved real raising construction"] --> bridge["QHO-HERMITE-LEM-012<br/>integer-to-real coefficient-map identity"]
    upstream["pinned Physlib physicists' Hermite API"] --> bridge
    bridge --> lower["QHO-HERMITE-LEM-004<br/>mapped upstream lowering formula"]
    bridge --> recurrence["QHO-HERMITE-LEM-005<br/>mapped upstream three-term recurrence"]
    lower --> conditional["QHO-HERMITE-LEM-003<br/>historical residual hypothesis retained<br/>but not needed by the new proof"]
    lower --> ode["QHO-HERMITE-THM-001; LEM-006<br/>differentiate preserved raising recurrence<br/>obtain polynomial and evaluated ODE"]
    local --> ode
    local --> calculus["QHO-HERMITE-DEF-003 to 006; LEM-007 to 011<br/>real Gaussian/product derivative identities"]
    ode --> eigen["QHO-HERMITE-THM-002<br/>unnormalized, dimensionless, pointwise eigenfunction<br/>no L2/domain/physical-scale identification"]
    calculus --> eigen
    bridge --> physical["QHO-HERMITE-LEM-013/014<br/>Q: positive mass/frequency<br/>upstream ξ and eigenCoeff explicit<br/>complex Schwartz eigenfunction formula"]
    eigen --> physical
    units["Physlib DimEnergy and unit covariance<br/>positive supplied reference energy"] --> ratio["QHO-HERMITE-DEF-008; LEM-015 to 017<br/>energy ratio independent of working units"]
    calibration["positive reference M,A,R<br/>R A² M = ℏ² explicitly supplied"] --> atomic["QHO-HERMITE-LEM-018 to 020<br/>reference-scale coefficients and length<br/>no physical constants catalog or enclosure"]
```

-/

@[expose] public section

open Polynomial

namespace ProjectKoios.QuantumMechanics.HarmonicOscillator

/-! ## A. Preserved construction and upstream polynomial bridge -/

/--
Physicists' Hermite polynomial defined by `H₀ = 1` and `Hₙ₊₁ = 2 X Hₙ - Hₙ'`.

Project Koios declaration ID: `QHO-HERMITE-DEF-001`.

The established real-polynomial definition is preserved, not replaced by an abbreviation.
`physicistsHermitePolynomial_eq_map_physHermite` identifies it with the adopted integer polynomial.
-/
noncomputable def physicistsHermitePolynomial : ℕ → Polynomial ℝ
  | 0 => 1
  | n + 1 => (2 : ℝ) • (X * physicistsHermitePolynomial n) -
      derivative (physicistsHermitePolynomial n)

/--
The degree-zero physicists' Hermite polynomial is one.

Project Koios declaration ID: `QHO-HERMITE-LEM-001`.
-/
@[simp]
lemma physicistsHermitePolynomial_zero : physicistsHermitePolynomial 0 = 1 := rfl

/--
The defining raising recurrence for the preserved real Hermite construction.

Project Koios declaration ID: `QHO-HERMITE-LEM-002`.
-/
@[simp]
lemma physicistsHermitePolynomial_succ (n : ℕ) :
    physicistsHermitePolynomial (n + 1) =
      (2 : ℝ) • (X * physicistsHermitePolynomial n) -
        derivative (physicistsHermitePolynomial n) := rfl

/--
The preserved real Hermite polynomial is the coefficient map of Physlib's integer polynomial.

Project Koios declaration ID: `QHO-HERMITE-LEM-012`.

## Source

`Polynomial.physHermite` and `Polynomial.physHermite_succ` in the pinned Physlib special-functions
module, section A. Mapping uses exactly `Int.castRingHom ℝ`; both sides use the physicists' convention.

## Scope

This is a polynomial identity for every natural degree, including zero. It supplies no Gaussian
normalization, physical-coordinate rescaling, or identification of function-space representatives.
-/
lemma physicistsHermitePolynomial_eq_map_physHermite (n : ℕ) :
    physicistsHermitePolynomial n =
      (Polynomial.physHermite n).map (Int.castRingHom ℝ) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [physicistsHermitePolynomial_succ, Polynomial.physHermite_succ,
      Polynomial.map_sub, Polynomial.map_mul, ← Polynomial.derivative_map, ← ih]
    simp [two_smul, add_mul]

/--
The real physicists' Hermite derivative lowers the degree with coefficient `2 n`.

Project Koios declaration ID: `QHO-HERMITE-LEM-004`.

This maps Physlib's `Polynomial.derivative_physHermite` through the coefficient bridge.
Natural subtraction is totalized at degree zero, where the derivative and coefficient both vanish.
-/
lemma derivative_physicistsHermitePolynomial (n : ℕ) :
    derivative (physicistsHermitePolynomial n) =
      (2 * n : ℝ) • physicistsHermitePolynomial (n - 1) := by
  simpa [← physicistsHermitePolynomial_eq_map_physHermite, ← Polynomial.derivative_map,
    nsmul_eq_mul, Polynomial.smul_eq_C_mul, map_mul, map_ofNat, mul_assoc] using
    congrArg (Polynomial.map (Int.castRingHom ℝ)) (Polynomial.derivative_physHermite n)

/-! ## B. Polynomial differential equation -/

/--
The real-polynomial residual `Hₙ'' - 2 X Hₙ' + 2 n Hₙ` of the physicists' Hermite equation.

Project Koios declaration ID: `QHO-HERMITE-DEF-002`.
-/
noncomputable def physicistsHermiteDifferentialResidual (n : ℕ) : Polynomial ℝ :=
  derivative (derivative (physicistsHermitePolynomial n)) -
    (2 : ℝ) • (X * derivative (physicistsHermitePolynomial n)) +
      (2 * n : ℝ) • physicistsHermitePolynomial n

/--
The historical residual-conditioned derivative identity at the next Hermite degree.

Project Koios declaration ID: `QHO-HERMITE-LEM-003`.

The original residual hypothesis `h` and proposition are retained for compatibility. The adopted
lowering identity is unconditional, so the current proof does not need `h` or the residual theorem.
-/
lemma derivative_physicistsHermitePolynomial_succ_of_residual_eq_zero
    (n : ℕ) (h : physicistsHermiteDifferentialResidual n = 0) :
    derivative (physicistsHermitePolynomial (n + 1)) =
      (2 * (n + 1) : ℝ) • physicistsHermitePolynomial n := by
  simpa using (fun _ : physicistsHermiteDifferentialResidual n = 0 =>
    derivative_physicistsHermitePolynomial (n + 1)) h

/--
Every preserved physicists' Hermite polynomial satisfies the polynomial differential equation.

Project Koios declaration ID: `QHO-HERMITE-THM-001`.

Differentiate the defining raising recurrence and use the mapped upstream lowering identity.
This is an equality in `ℝ[X]`, not a claim about an unbounded Hamiltonian domain.
-/
theorem physicistsHermiteDifferentialResidual_eq_zero (n : ℕ) :
    physicistsHermiteDifferentialResidual n = 0 := by
  have hd : derivative (physicistsHermitePolynomial (n + 1)) =
      (2 * (n + 1) : ℝ) • physicistsHermitePolynomial n := by
    simpa using derivative_physicistsHermitePolynomial (n + 1)
  rw [physicistsHermitePolynomial_succ, derivative_sub, derivative_smul,
    derivative_mul, derivative_X] at hd
  simp only [one_mul] at hd
  unfold physicistsHermiteDifferentialResidual
  simp only [Polynomial.smul_eq_C_mul, map_mul, map_add, map_one, map_ofNat] at hd ⊢
  linear_combination -hd

/--
The source-aligned three-term recurrence for the preserved physicists' Hermite polynomial.

Project Koios declaration ID: `QHO-HERMITE-LEM-005`.

This maps Physlib's `Polynomial.physHermite_succ'` through the same coefficient bridge.
-/
lemma physicistsHermitePolynomial_succ_eq_three_term (n : ℕ) :
    physicistsHermitePolynomial (n + 1) =
      (2 : ℝ) • (X * physicistsHermitePolynomial n) -
        (2 * n : ℝ) • physicistsHermitePolynomial (n - 1) := by
  simpa [← physicistsHermitePolynomial_eq_map_physHermite, nsmul_eq_mul,
    Polynomial.smul_eq_C_mul, map_mul, map_ofNat, mul_assoc] using
    congrArg (Polynomial.map (Int.castRingHom ℝ)) (Polynomial.physHermite_succ' n)

/--
Evaluation at an arbitrary real coordinate gives the pointwise physicists' Hermite equation.

Project Koios declaration ID: `QHO-HERMITE-LEM-006`.
-/
lemma physicistsHermiteDifferentialEquation (n : ℕ) (x : ℝ) :
    aeval x (derivative (derivative (physicistsHermitePolynomial n))) -
      2 * x * aeval x (derivative (physicistsHermitePolynomial n)) +
      2 * n * aeval x (physicistsHermitePolynomial n) = 0 := by
  have h := congrArg (fun p : Polynomial ℝ => aeval x p)
    (physicistsHermiteDifferentialResidual_eq_zero n)
  simp only [physicistsHermiteDifferentialResidual, map_add, map_sub, map_smul, map_zero] at h
  simpa [smul_eq_mul, mul_assoc] using h

/-! ## C. Hermite--Gaussian calculus -/

/--
The dimensionless real Gaussian `exp (-x²/2)` with no normalization factor.

Project Koios declaration ID: `QHO-HERMITE-DEF-003`.
-/
noncomputable def oscillatorGaussian (x : ℝ) : ℝ :=
  Real.exp (-(x ^ 2 / 2))

/--
The unnormalized real pointwise function `Hₙ(x) exp (-x²/2)`.

Project Koios declaration ID: `QHO-HERMITE-DEF-004`.

This is not a bundled `L²` vector or Physlib's normalized physical eigenstate.
-/
noncomputable def hermiteGaussianFunction (n : ℕ) : ℝ → ℝ :=
  (fun x => aeval x (physicistsHermitePolynomial n)) * oscillatorGaussian

/--
The explicit product-rule expression `(Hₙ' - x Hₙ) exp (-x²/2)`.

Project Koios declaration ID: `QHO-HERMITE-DEF-005`.
-/
noncomputable def hermiteGaussianFirstDerivative (n : ℕ) : ℝ → ℝ :=
  ((fun x => aeval x (derivative (physicistsHermitePolynomial n))) -
      id * (fun x => aeval x (physicistsHermitePolynomial n))) * oscillatorGaussian

/--
The explicit second derivative `(Hₙ'' - 2 x Hₙ' + (x² - 1) Hₙ) exp (-x²/2)`.

Project Koios declaration ID: `QHO-HERMITE-DEF-006`.
-/
noncomputable def hermiteGaussianSecondDerivative (n : ℕ) (x : ℝ) : ℝ :=
  (aeval x (derivative (derivative (physicistsHermitePolynomial n))) -
    2 * x * aeval x (derivative (physicistsHermitePolynomial n)) +
    (x ^ 2 - 1) * aeval x (physicistsHermitePolynomial n)) * oscillatorGaussian x

/--
The dimensionless oscillator Gaussian has derivative `-x` times itself at every real point.

Project Koios declaration ID: `QHO-HERMITE-LEM-007`.
-/
lemma hasDerivAt_oscillatorGaussian (x : ℝ) :
    HasDerivAt oscillatorGaussian (-x * oscillatorGaussian x) x := by
  change HasDerivAt (fun y : ℝ => Real.exp (-(y ^ 2 / 2)))
    (-x * Real.exp (-(x ^ 2 / 2))) x
  have hinner : HasDerivAt (fun y : ℝ => -(y ^ 2 / 2)) (-x) x := by
    convert ((hasDerivAt_pow 2 x).div_const 2).neg using 1
    ring
  convert hinner.exp using 1
  ring

/--
The Hermite--Gaussian function has the stated first derivative at every real coordinate.

Project Koios declaration ID: `QHO-HERMITE-LEM-008`.
-/
lemma hasDerivAt_hermiteGaussianFunction (n : ℕ) (x : ℝ) :
    HasDerivAt (hermiteGaussianFunction n) (hermiteGaussianFirstDerivative n x) x := by
  have hp := (Polynomial.hasDerivAt_aeval (physicistsHermitePolynomial n) x).mul
    (hasDerivAt_oscillatorGaussian x)
  change HasDerivAt
    ((fun x => aeval x (physicistsHermitePolynomial n)) * oscillatorGaussian)
    (hermiteGaussianFirstDerivative n x) x
  convert hp using 1
  simp [hermiteGaussianFirstDerivative]
  ring

/--
The explicit first-derivative function has the stated second derivative at every real coordinate.

Project Koios declaration ID: `QHO-HERMITE-LEM-009`.
-/
lemma hasDerivAt_hermiteGaussianFirstDerivative (n : ℕ) (x : ℝ) :
    HasDerivAt (hermiteGaussianFirstDerivative n)
      (hermiteGaussianSecondDerivative n x) x := by
  have hp := Polynomial.hasDerivAt_aeval (physicistsHermitePolynomial n) x
  have hdp := Polynomial.hasDerivAt_aeval
    (derivative (physicistsHermitePolynomial n)) x
  have hx := (hasDerivAt_id x).mul hp
  have hfactor := hdp.sub hx
  have hproduct := hfactor.mul (hasDerivAt_oscillatorGaussian x)
  change HasDerivAt
    (((fun x => aeval x (derivative (physicistsHermitePolynomial n))) -
      id * (fun x => aeval x (physicistsHermitePolynomial n))) * oscillatorGaussian)
    (hermiteGaussianSecondDerivative n x) x
  convert hproduct using 1
  simp [hermiteGaussianSecondDerivative]
  ring

/--
Lean's total derivative agrees with the proved first-derivative expression at every real point.

Project Koios declaration ID: `QHO-HERMITE-LEM-010`.
-/
lemma deriv_hermiteGaussianFunction (n : ℕ) (x : ℝ) :
    deriv (hermiteGaussianFunction n) x = hermiteGaussianFirstDerivative n x :=
  (hasDerivAt_hermiteGaussianFunction n x).deriv

/--
The iterated total derivative agrees with the proved second-derivative expression.

Project Koios declaration ID: `QHO-HERMITE-LEM-011`.
-/
lemma second_deriv_hermiteGaussianFunction (n : ℕ) (x : ℝ) :
    deriv (deriv (hermiteGaussianFunction n)) x = hermiteGaussianSecondDerivative n x := by
  have hfun : deriv (hermiteGaussianFunction n) = hermiteGaussianFirstDerivative n :=
    funext (deriv_hermiteGaussianFunction n)
  rw [hfun]
  exact (hasDerivAt_hermiteGaussianFirstDerivative n x).deriv

/-! ## D. Pointwise dimensionless eigenfunction -/

/--
The dimensionless pointwise oscillator expression `-f''/2 + x² f/2` on real functions.

Project Koios declaration ID: `QHO-HERMITE-DEF-007`.

This uses Lean's total `deriv`; it does not construct an unbounded operator or specify its domain.
-/
noncomputable def dimensionlessHarmonicOscillator (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  -(1 / 2 : ℝ) * deriv (deriv f) x + (x ^ 2 / 2) * f x

/--
The unnormalized Hermite--Gaussian is a pointwise eigenfunction with eigenvalue `n + 1/2`.

Project Koios declaration ID: `QHO-HERMITE-THM-002`.

The coordinate is real and dimensionless. This differential-expression identity proves neither
unit norm nor identification with a normalized physical eigenstate or a Hamiltonian-domain vector.
-/
theorem dimensionlessHarmonicOscillator_hermiteGaussianFunction
    (n : ℕ) (x : ℝ) :
    dimensionlessHarmonicOscillator (hermiteGaussianFunction n) x =
      (n + 1 / 2 : ℝ) * hermiteGaussianFunction n x := by
  rw [dimensionlessHarmonicOscillator, second_deriv_hermiteGaussianFunction]
  have hode := physicistsHermiteDifferentialEquation n x
  unfold hermiteGaussianSecondDerivative hermiteGaussianFunction
  simp only [Pi.mul_apply]
  ring_nf at hode ⊢
  linear_combination (-oscillatorGaussian x / 2) * hode

/-! ## E. Physical eigenfunctions and reference-unit conversion -/

/--
Real evaluation of the preserved polynomial agrees with the adopted integer polynomial.

Project Koios declaration ID: `QHO-HERMITE-LEM-013`.
This is coefficient transport at a real argument, not a coordinate or normalization change.
-/
lemma aeval_physicistsHermitePolynomial_eq (n : ℕ) (x : ℝ) :
    aeval x (physicistsHermitePolynomial n) = (Polynomial.physHermite n).aeval x := by
  rw [physicistsHermitePolynomial_eq_map_physHermite]
  simp [aeval_def, eval₂_map]

/--
The actual one-dimensional Physlib Schwartz eigenfunction is the complexified legacy shape,
with physical coordinate `x 0 / Q.ξ 0` and the adopted amplitude `Q.eigenCoeff`.

Project Koios declaration ID: `QHO-HERMITE-LEM-014`.
All scale and normalization factors are explicit. This is a pointwise Schwartz-function identity;
it does not change the legacy definition or introduce a second Hamiltonian or state carrier.
-/
lemma eigenfunction_eq_scaled_hermiteGaussianFunction
    (Q : _root_.QuantumMechanics.HarmonicOscillator 1) (n : ℕ) (x : Space 1) :
    Q.eigenfunction (fun _ => n) x =
      (Q.eigenCoeff (fun _ => n) 0 : ℂ) *
        (hermiteGaussianFunction n (x 0 / Q.ξ 0) : ℂ) := by
  rw [Q.eigenfunction_apply]
  simp only [Fin.prod_univ_one]
  simp [hermiteGaussianFunction, oscillatorGaussian,
    physicistsHermitePolynomial_eq_map_physHermite, aeval_def, eval₂_map,
    Complex.ofReal_exp, Complex.ofReal_pow, Complex.ofReal_neg,
    mul_assoc, mul_comm, div_eq_mul_inv]

/--
The adopted scalar oscillator eigenenergy packaged in Physlib's existing dimensionful energy type.

Project Koios declaration ID: `QHO-HERMITE-DEF-008`.
SI occurs only as the native-reference boundary for the upstream real-valued oscillator and its
fixed SI-valued Planck constant. The resulting quantity can be read in arbitrary working units.
The caller remains responsible for interpreting the upstream mass/frequency inputs consistently.
-/
noncomputable def oneDimensionalEigenEnergyQuantity
    (Q : _root_.QuantumMechanics.HarmonicOscillator 1) (n : ℕ) : DimEnergy :=
  CarriesDimension.toDimensionful LTMCTUnitChoices.SI ⟨Q.eigenEnergy (fun _ => n)⟩

/--
The ratio of two energies is independent of the working unit choice, for a positive reference.

Project Koios declaration ID: `QHO-HERMITE-LEM-015`.
Both quantities use Physlib's `DimEnergy`; their common dimension scale cancels. This supplies the
unit-covariance step for the oscillator's reference-energy representation, without defining units.
-/
lemma dimEnergy_ratio_eq (E R : DimEnergy) (u v : LTMCTUnitChoices)
    (hR : 0 < (R u).val) :
    (E v).val / (R v).val = (E u).val / (R u).val := by
  have hE := congrArg WithDim.val (E.2 u v)
  have hRef := congrArg WithDim.val (R.2 u v)
  simp only [WithDim.smul_val_units, NNReal.smul_def, smul_eq_mul,
    LTMCTUnitChoices.dimScaleUnits_coe] at hE hRef
  rw [hE, hRef]
  have hs : (u.dimScale v
      (Dimension.M𝓭 * Dimension.L𝓭 * Dimension.L𝓭 * Dimension.T𝓭⁻¹ * Dimension.T𝓭⁻¹) : ℝ) ≠ 0 :=
    ne_of_gt (by exact_mod_cast LTMCTUnitChoices.dimScale_pos u v _)
  field_simp [ne_of_gt hR, hs]

/--
The physical eigenenergy ratio is `Ω (n+1/2)` in every working unit choice,
where `Ω = ℏ ω₀ / R` and `R` is a supplied positive reference energy.

Project Koios declaration ID: `QHO-HERMITE-LEM-016`.
Taking `R` to be an independently identified Hartree energy gives the atomic-energy formula.
This lemma does not supply that physical identification, a numerical value, or an enclosure.
-/
lemma oneDimensionalEigenEnergyQuantity_ratio
    (Q : _root_.QuantumMechanics.HarmonicOscillator 1) (n : ℕ) (R : DimEnergy)
    (hR : 0 < (R LTMCTUnitChoices.SI).val) (u : LTMCTUnitChoices) :
    (oneDimensionalEigenEnergyQuantity Q n u).val / (R u).val =
      ((Constants.ℏ : ℝ) * Q.ω 0 / (R LTMCTUnitChoices.SI).val) * (n + 1 / 2 : ℝ) := by
  rw [dimEnergy_ratio_eq (oneDimensionalEigenEnergyQuantity Q n) R LTMCTUnitChoices.SI u hR]
  simp [oneDimensionalEigenEnergyQuantity, _root_.QuantumMechanics.HarmonicOscillator.eigenEnergy,
    mul_div_assoc, div_mul_eq_mul_div, mul_assoc]

/--
In a working unit choice where the supplied reference energy has value one, the oscillator
energy value is `Ω (n+1/2)`.

Project Koios declaration ID: `QHO-HERMITE-LEM-017`.
The unit-normalization equality is an explicit calibration premise, not a rewrite of an upstream
physical constant to one. No frequency-one assumption is made.
-/
lemma oneDimensionalEigenEnergyQuantity_in_reference_units
    (Q : _root_.QuantumMechanics.HarmonicOscillator 1) (n : ℕ) (R : DimEnergy)
    (hR : 0 < (R LTMCTUnitChoices.SI).val) (u : LTMCTUnitChoices)
    (hunit : (R u).val = 1) :
    (oneDimensionalEigenEnergyQuantity Q n u).val =
      ((Constants.ℏ : ℝ) * Q.ω 0 / (R LTMCTUnitChoices.SI).val) * (n + 1 / 2 : ℝ) := by
  simpa only [hunit, div_one] using oneDimensionalEigenEnergyQuantity_ratio Q n R hR u

/--
The kinetic coefficient in calibrated reference mass/length/energy coordinates is `1/(2μ)`.

Project Koios declaration ID: `QHO-HERMITE-LEM-018`.
`M`, `A`, and `R` are positive scalar magnitudes in the native convention, with compatibility
`R A² M = ℏ²`. Atomic interpretation additionally requires identifying them as electron mass,
Bohr radius, and Hartree energy; the lemma does not introduce or numerically certify constants.
-/
lemma referenceKineticCoefficient_eq
    (Q : _root_.QuantumMechanics.HarmonicOscillator 1) (M A R : ℝ)
    (hM : 0 < M) (hA : 0 < A) (hR : 0 < R)
    (hcal : R * A ^ 2 * M = (Constants.ℏ : ℝ) ^ 2) :
    ((Constants.ℏ : ℝ) ^ 2 / (2 * Q.m * A ^ 2)) / R = 1 / (2 * (Q.m / M)) := by
  rw [← hcal]
  field_simp [ne_of_gt hM, ne_of_gt hA, ne_of_gt hR, Q.m_ne_zero]

/--
The potential coefficient in calibrated reference coordinates is `μ Ω²/2`.

Project Koios declaration ID: `QHO-HERMITE-LEM-019`.
Positive reference scales and `R A² M = ℏ²` are explicit. `μ = Q.m/M` and `Ω = ℏ ω₀/R`
remain model parameters, even when the reference quantities are interpreted as atomic units.
-/
lemma referencePotentialCoefficient_eq
    (Q : _root_.QuantumMechanics.HarmonicOscillator 1) (M A R : ℝ)
    (hM : 0 < M) (hA : 0 < A) (hR : 0 < R)
    (hcal : R * A ^ 2 * M = (Constants.ℏ : ℝ) ^ 2) :
    (Q.m * Q.ω 0 ^ 2 * A ^ 2 / 2) / R =
      (Q.m / M) * (((Constants.ℏ : ℝ) * Q.ω 0 / R) ^ 2) / 2 := by
  rw [mul_div_assoc, div_pow, mul_pow, ← hcal]
  field_simp [ne_of_gt hM, ne_of_gt hA, ne_of_gt hR]

/--
The squared oscillator-length/reference-length ratio is `1/(μ Ω)` under the same calibration.

Project Koios declaration ID: `QHO-HERMITE-LEM-020`.
This connects the model-specific Hermite coordinate to reference coordinates; it does not set
`μ` or `Ω` to one and does not assert a general unbounded-operator conjugation theorem.
-/
lemma referenceLengthRatio_sq
    (Q : _root_.QuantumMechanics.HarmonicOscillator 1) (M A R : ℝ)
    (hM : 0 < M) (hA : 0 < A) (hR : 0 < R)
    (hcal : R * A ^ 2 * M = (Constants.ℏ : ℝ) ^ 2) :
    (Q.ξ 0 / A) ^ 2 = 1 / ((Q.m / M) * ((Constants.ℏ : ℝ) * Q.ω 0 / R)) := by
  have hp : 0 < (Q.m / M) * ((Constants.ℏ : ℝ) * Q.ω 0 / R) :=
    mul_pos (div_pos Q.m_pos hM) (div_pos (mul_pos Constants.ℏ_pos (Q.ω_pos 0)) hR)
  apply (eq_div_iff (ne_of_gt hp)).2
  rw [div_pow, Q.ξ_sq]
  field_simp [ne_of_gt hM, ne_of_gt hA, ne_of_gt hR, Q.m_ne_zero,
    Q.ω_ne_zero 0, Constants.ℏ_ne_zero]
  nlinarith [hcal]

end ProjectKoios.QuantumMechanics.HarmonicOscillator
