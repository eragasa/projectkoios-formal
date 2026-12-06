/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import PhyslibAlpha.CondensedMatter.Bloch.PointSymmetry
public import PhyslibAlpha.CondensedMatter.Crystal.BrillouinCoordinates
public import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
public import Mathlib.Analysis.Complex.RealDeriv

/-!
# Scalar dispersion and curvature of an adopted Bloch symbol

Finite one-orbital hopping gives an analytic scalar dispersion with explicit momentum moments.

## i. Overview

This extends the existing PhyslibAlpha carrier `CondensedMatter.Bloch.hoppingSymbol` and
`CondensedMatter.Crystal.brillouinPoint`, with one lattice coordinate and one orbital per cell.
No state, Hamiltonian, character, matrix or hopping representation is replaced. The intended
upstream home is `PhyslibAlpha/CondensedMatter/Bloch/ScalarDispersion.lean`, namespace
`CondensedMatter.Bloch`; the present declarations mirror it under `ProjectKoios`.

A displacement is an element of `Fin 1 → ℤ`; its actual integer representative is its value at
coordinate zero. The Brillouin character is the existing positive phase `exp (2π i κ m)`.
Finite support makes all differentiation finite. Complex hopping coefficients are allowed: the
symbol is not asserted real unless exact opposite-displacement adjoint pairing is supplied.
Taking the real part is a different, explicitly proved projection. The supplied reciprocal scale
uses `κ = k/G`; its derivative factor is `G⁻²`, not a change of energy units. The total Lean
identity includes the constant-function case `G=0`; a physical reciprocal scale must be nonzero.

This is the exact-model bridge for KSD's monograph equation
`eq:training-isolated-reduced-curvature`, not a binding of its JSON/Float data. A coefficient
list, finite cyclic labels and a chosen integer lift are not silently identified: different
lifts can agree on a finite mesh and differ off-grid. The finite-crystal Fourier convention in
`FiniteBloch` uses a negative character; this module intentionally uses the positive convention
of `hoppingSymbol`. It does not assert a general sign-free or quotient-free identification.
The genuine non-Audit consumer is `CondensedMatter/TightBindingChain/Dispersion.lean`.

## ii. Key results

- `scalarDispersion_eq_sum`: the adopted Bloch symbol is the explicit scalar Fourier sum.
- `hasDerivAt_scalarDispersion`, `hasDerivAt_scalarSlope`: its first and second derivatives.
- `scalarDispersion_curvature_zero`: the principal displacement-squared curvature identity.
- `re_scalarDispersion_curvature_zero`: the distinct real-projected diagnostic identity.
- `im_scalarDispersion_eq_zero`: reality follows from exact Hermitian pairing, when supplied.
- `deriv_deriv_physicalScalarDispersion`: the explicit reciprocal-coordinate scaling.
- `norm_curvature_zero_filter_sub_le`: the finite omitted-hopping curvature bound.
- `abs_re_curvature_zero_filter_sub_le`: the corresponding real-projected bound.

The truncation result compares the same coefficients on nested finite displacement sets.
It is a local corollary of the finite derivative formula and the triangle inequality, not a
quoted monograph error theorem or an estimate of coefficients outside the supplied finite
model. No Hermitian pairing is required. The KSD ordered-inventory/range-mask consumer is
`ProjectKoios/BandGauge/Bloch/ScalarHopping.lean`; byte and execution binding remain separate.

## iii. Table of contents

- A. Scalar symbol and moments
- B. Derivatives and zone center
- C. Real projection and exact reality
- D. Reciprocal-coordinate scaling
- E. Proof schematic

## iv. References

- Physlib/PhyslibAlpha `101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`,
  `CondensedMatter/Bloch/PointSymmetry.lean`, `hoppingSymbol_apply` and
  `isHermitian_hoppingSymbol`; `Crystal/BrillouinCoordinates.lean`, `brillouinPoint_apply`.
- KSD `4835e7bf9161729cc8f0537bcc13db083896a6ae`, monograph
  `chapters/isolated-band-fourier-reduction.tex:581–599`, reduced/physical curvature equations;
  inspected source SHA-256 `14b65a4f60910db278ec5ac2fb95d4e1033ee3e72bc956fca2615cc578296583`.
- Mathlib `Analysis/Complex/RealDeriv.lean`, real/complex chain rules and real projection.
- Complete companion: `proofs/CondensedMatter/CM-BLOCH-SCALAR-THM-001-scalar-curvature.tex`.
The local source specializes one orbital; it does not promote a matrix-entry Hessian to a band
Hessian or prove numerical execution, omitted-tail convergence or physical effective mass.

## E. Proof schematic

```mermaid
flowchart TD
    alpha["Existing Alpha hoppingSymbol<br/>and positive Brillouin character"] --> sum["CM-BLOCH-SCALAR-LEM-001<br/>Exact scalar finite sum"]
    sum --> d1["CM-BLOCH-SCALAR-LEM-002/003<br/>First derivative"]
    d1 --> d2["CM-BLOCH-SCALAR-LEM-004/006<br/>Second derivative"]
    d2 --> gamma["CM-BLOCH-SCALAR-THM-001<br/>Zone-center weighted curvature"]
    gamma --> real["CM-BLOCH-SCALAR-LEM-010<br/>Real projection"]
    pairing["Supplied exact adjoint pairing"] --> reality["CM-BLOCH-SCALAR-LEM-011<br/>Genuinely real symbol"]
    alpha --> reality
    d2 --> scale["CM-BLOCH-SCALAR-LEM-014/017<br/>Reciprocal-coordinate scaling"]
    gamma --> omitted["CM-BLOCH-SCALAR-LEM-018/019<br/>Nested finite masks and omitted sum"]
    omitted --> bound["CM-BLOCH-SCALAR-THM-002<br/>Displacement-squared finite-tail bound"]
    bound --> projected["CM-BLOCH-SCALAR-LEM-020<br/>Real-projected error bound"]
```
-/

@[expose] public section

open scoped BigOperators Matrix

namespace ProjectKoios.CondensedMatter.Bloch

/-- The one-orbital Bloch symbol along the existing one-dimensional reciprocal coordinate.

Project Koios declaration ID: `CM-BLOCH-SCALAR-DEF-001`. -/
noncomputable def scalarDispersion (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (k : ℝ) : ℂ :=
  _root_.CondensedMatter.Bloch.hoppingSymbol T (_root_.CondensedMatter.Crystal.brillouinPoint fun _ => k) 0 0

/-- The adopted Alpha symbol equals the finite positive-phase scalar Fourier sum, with integer displacement taken at the unique lattice coordinate.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-001`. -/
lemma scalarDispersion_eq_sum (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (k : ℝ) :
    scalarDispersion T k = (_root_.CondensedMatter.Bloch.entry T 0 0).sum fun r c =>
      Complex.exp (((2 * Real.pi * k * (r 0 : ℝ)) : ℂ) * Complex.I) * c := by
  rw [scalarDispersion, _root_.CondensedMatter.Bloch.hoppingSymbol_apply]
  simp only [_root_.CondensedMatter.Crystal.brillouinPoint_apply, Fin.sum_univ_one, Circle.coe_exp]
  simp only [Complex.ofReal_mul, Complex.ofReal_ofNat, mul_assoc]

/-- The first momentum moment of the finite hopping coefficients, including the positive-phase factor and its complex imaginary unit.

Project Koios declaration ID: `CM-BLOCH-SCALAR-DEF-002`. -/
noncomputable def scalarSlope (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (k : ℝ) : ℂ :=
  (_root_.CondensedMatter.Bloch.entry T 0 0).sum fun r c =>
    (((2 * Real.pi * (r 0 : ℝ)) : ℂ) * Complex.I) *
      Complex.exp (((2 * Real.pi * k * (r 0 : ℝ)) : ℂ) * Complex.I) * c

/-- The second momentum moment, with the negative squared frequency multiplying the same finite hopping coefficients.

Project Koios declaration ID: `CM-BLOCH-SCALAR-DEF-003`. -/
noncomputable def scalarCurvature (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (k : ℝ) : ℂ :=
  (_root_.CondensedMatter.Bloch.entry T 0 0).sum fun r c =>
    -((((2 * Real.pi * (r 0 : ℝ))^2) : ℂ)) *
      Complex.exp (((2 * Real.pi * k * (r 0 : ℝ)) : ℂ) * Complex.I) * c

/-- The existing positive reciprocal character has the derivative prescribed by its integer displacement; the domain is real momentum and the value is complex.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-002`. -/
lemma hasDerivAt_scalarPhase (r : Fin 1 → ℤ) (k : ℝ) :
    HasDerivAt (fun x : ℝ => Complex.exp (((2 * Real.pi * x * (r 0 : ℝ)) : ℂ) * Complex.I))
      (Complex.exp (((2 * Real.pi * k * (r 0 : ℝ)) : ℂ) * Complex.I) *
        (((2 * Real.pi * (r 0 : ℝ)) : ℂ) * Complex.I)) k := by
  have ho : HasDerivAt (fun x : ℝ => (x : ℂ)) 1 k := (hasDerivAt_id k).ofReal_comp
  have hl := ((ho.const_mul ((2 * Real.pi * (r 0 : ℝ) : ℝ) : ℂ)).mul_const Complex.I).cexp
  have he : (fun x : ℝ => Complex.exp (((2 * Real.pi * x * (r 0 : ℝ)) : ℂ) * Complex.I)) =
      (fun x : ℝ => Complex.exp (((2 * Real.pi * (r 0 : ℝ) : ℝ) : ℂ) * x * Complex.I)) := by
    funext x
    congr 1
    push_cast
    ring
  rw [he]
  simpa [mul_assoc, mul_left_comm, mul_comm] using hl

/-- Finite support permits termwise first differentiation of the adopted Alpha scalar Bloch symbol, without an infinite-series convergence premise.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-003`. -/
lemma hasDerivAt_scalarDispersion (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (k : ℝ) :
    HasDerivAt (scalarDispersion T) (scalarSlope T k) k := by
  have h := HasDerivAt.sum (u := (_root_.CondensedMatter.Bloch.entry T 0 0).support) (fun r _ =>
    (hasDerivAt_scalarPhase r k).mul_const ((_root_.CondensedMatter.Bloch.entry T 0 0) r))
  have he : scalarDispersion T = fun x : ℝ => (_root_.CondensedMatter.Bloch.entry T 0 0).sum fun r c =>
      Complex.exp (((2 * Real.pi * x * (r 0 : ℝ)) : ℂ) * Complex.I) * c := funext (scalarDispersion_eq_sum T)
  rw [he]
  convert! h using 1
  · funext x
    simp only [Finsupp.sum, Finset.sum_apply]
  · unfold scalarSlope Finsupp.sum
    apply Finset.sum_congr rfl
    intro r _
    ring

/-- Differentiating the first moment gives the second moment; the minus sign comes from the square of the complex imaginary unit.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-004`. -/
lemma hasDerivAt_scalarSlope (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (k : ℝ) :
    HasDerivAt (scalarSlope T) (scalarCurvature T k) k := by
  have h := HasDerivAt.sum (u := (_root_.CondensedMatter.Bloch.entry T 0 0).support) (fun r _ =>
    ((hasDerivAt_scalarPhase r k).const_mul (((2 * Real.pi * (r 0 : ℝ)) : ℂ) * Complex.I)).mul_const
      ((_root_.CondensedMatter.Bloch.entry T 0 0) r))
  convert! h using 1
  · funext x
    simp only [scalarSlope, Finsupp.sum, Finset.sum_apply]
  · unfold scalarCurvature Finsupp.sum
    apply Finset.sum_congr rfl
    intro r _
    calc
      _ = ((2 * (Real.pi : ℂ) * (r 0 : ℂ))^2 * Complex.I^2) *
          Complex.exp (((2 * Real.pi * k * (r 0 : ℝ)) : ℂ) * Complex.I) *
          ((_root_.CondensedMatter.Bloch.entry T 0 0) r) := by rw [Complex.I_sq]; push_cast; ring
      _ = _ := by push_cast; ring

/-- The derivative function of the scalar Bloch symbol is its explicit first momentum moment.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-005`. -/
lemma deriv_scalarDispersion (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) :
    deriv (scalarDispersion T) = scalarSlope T := funext fun k => (hasDerivAt_scalarDispersion T k).deriv
/-- At every real reduced momentum the second derivative is the finite curvature moment, not an eigenvalue Hessian of a multiorbital matrix.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-006`. -/
lemma deriv_deriv_scalarDispersion (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (k : ℝ) :
    deriv (deriv (scalarDispersion T)) k = scalarCurvature T k := by
  rw [deriv_scalarDispersion]; exact (hasDerivAt_scalarSlope T k).deriv

/-- The zone-center curvature of the adopted one-orbital Bloch symbol is the negative squared two-pi factor times the displacement-squared coefficient sum.

Project Koios declaration ID: `CM-BLOCH-SCALAR-THM-001`. -/
theorem scalarDispersion_curvature_zero (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) :
    deriv (deriv (scalarDispersion T)) 0 = -((2 * Real.pi : ℝ) : ℂ)^2 *
      (_root_.CondensedMatter.Bloch.entry T 0 0).sum (fun r c => (r 0 : ℂ)^2 * c) := by
  rw [deriv_deriv_scalarDispersion]
  simp only [scalarCurvature, mul_zero, zero_mul, Complex.ofReal_zero, Complex.exp_zero, mul_one,
    Finsupp.sum, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro r _
  push_cast
  ring

/-- The reported real projection has the real part of the complex slope as its derivative; no exact Hermiticity is needed for this projection.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-007`. -/
lemma hasDerivAt_re_scalarDispersion (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (k : ℝ) :
    HasDerivAt (fun x => (scalarDispersion T x).re) (scalarSlope T k).re k := by
  exact Complex.reCLM.hasFDerivAt.comp_hasDerivAt k (hasDerivAt_scalarDispersion T k)

/-- The first derivative of the real-projected scalar symbol is the real projection of its slope.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-008`. -/
lemma deriv_re_scalarDispersion (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) :
    deriv (fun x => (scalarDispersion T x).re) = fun x => (scalarSlope T x).re :=
  funext fun k => (hasDerivAt_re_scalarDispersion T k).deriv

/-- The second derivative of the real projection is the real projection of the curvature moment.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-009`. -/
lemma deriv_deriv_re_scalarDispersion (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (k : ℝ) :
    deriv (deriv (fun x => (scalarDispersion T x).re)) k = (scalarCurvature T k).re := by
  rw [deriv_re_scalarDispersion]
  exact (Complex.reCLM.hasFDerivAt.comp_hasDerivAt k (hasDerivAt_scalarSlope T k)).deriv

/-- The real-projected zone-center curvature uses exactly the real coefficient components and the same squared integer weights.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-010`. -/
lemma re_scalarDispersion_curvature_zero (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) :
    deriv (deriv (fun x => (scalarDispersion T x).re)) 0 = -(2 * Real.pi)^2 *
      (_root_.CondensedMatter.Bloch.entry T 0 0).sum (fun r c => (r 0 : ℝ)^2 * c.re) := by
  rw [deriv_deriv_re_scalarDispersion, ← deriv_deriv_scalarDispersion]
  have h := congrArg Complex.re (scalarDispersion_curvature_zero T)
  simpa [Finsupp.sum, pow_two] using h

/-- Exact conjugate-transpose pairing of opposite displacements makes the scalar symbol genuinely real; an imaginary-residual tolerance is not this hypothesis.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-011`. -/
lemma im_scalarDispersion_eq_zero (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ)
    (hT : ∀ r, (T r)ᴴ = T (-r)) (k : ℝ) : (scalarDispersion T k).im = 0 := by
  apply Complex.conj_eq_iff_im.mp
  exact (_root_.CondensedMatter.Bloch.isHermitian_hoppingSymbol hT (_root_.CondensedMatter.Crystal.brillouinPoint fun _ => k)).apply 0 0

/-- Compose the existing scalar symbol with the declared coordinate change from physical wavenumber to reduced momentum.
A physical interpretation requires a nonzero reciprocal scale; the Lean function is total and at zero scale is constant.

Project Koios declaration ID: `CM-BLOCH-SCALAR-DEF-004`. -/
noncomputable def physicalScalarDispersion (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ)
    (G k : ℝ) : ℂ := scalarDispersion T (k / G)

/-- The declared reciprocal-coordinate change multiplies the first derivative by the reciprocal scale inverse.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-012`. -/
lemma hasDerivAt_physicalScalarDispersion (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (G k : ℝ) :
    HasDerivAt (physicalScalarDispersion T G) ((1 / G : ℝ) • scalarSlope T (k/G)) k := by
  exact (hasDerivAt_scalarDispersion T (k/G)).scomp k ((hasDerivAt_id k).div_const G)

/-- The physical-coordinate derivative function is the scaled reduced-coordinate slope.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-013`. -/
lemma deriv_physicalScalarDispersion (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (G : ℝ) :
    deriv (physicalScalarDispersion T G) = fun k => (1 / G : ℝ) • scalarSlope T (k/G) :=
  funext fun k => (hasDerivAt_physicalScalarDispersion T G k).deriv

/-- A second application of the real chain rule supplies the inverse-square coordinate factor, retaining the complex-valued symbol.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-014`. -/
lemma hasDerivAt_deriv_physicalScalarDispersion (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (G k : ℝ) :
    HasDerivAt (deriv (physicalScalarDispersion T G)) ((1 / G^2 : ℝ) • scalarCurvature T (k/G)) k := by
  rw [deriv_physicalScalarDispersion]
  have h := ((hasDerivAt_scalarSlope T (k/G)).scomp k ((hasDerivAt_id k).div_const G)).const_smul (1/G : ℝ)
  have hc : (1/G : ℝ) * (1/G) = 1/G^2 := by ring
  have he : ((1/G : ℝ) • scalarSlope T ∘ fun x : ℝ => id x / G) =
      (fun x : ℝ => (1/G : ℝ) • scalarSlope T (x/G)) := by
    funext x
    simp only [Function.comp_apply, Pi.smul_apply, id_eq]
  rw [he] at h
  simpa only [smul_smul, hc] using h

/-- The second physical-coordinate derivative equals the reduced curvature times the inverse square of the supplied reciprocal scale.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-015`. -/
lemma deriv_deriv_physicalScalarDispersion (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (G k : ℝ) :
    deriv (deriv (physicalScalarDispersion T G)) k = (1 / G^2 : ℝ) • scalarCurvature T (k/G) :=
  (hasDerivAt_deriv_physicalScalarDispersion T G k).deriv

/-- The inverse-square coordinate factor also holds for the real-projected diagnostic.
This is an identity of coordinate functions, not a unit-checking or effective-mass theorem.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-016`. -/
lemma deriv_deriv_re_physicalScalarDispersion (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (G k : ℝ) :
    deriv (deriv (fun x => (physicalScalarDispersion T G x).re)) k = (1/G^2) * (scalarCurvature T (k/G)).re := by
  have he : deriv (fun x => (physicalScalarDispersion T G x).re) =
      fun x => (deriv (physicalScalarDispersion T G) x).re := by
    funext x
    have hr : HasDerivAt (fun y => (physicalScalarDispersion T G y).re)
        (((1/G : ℝ) • scalarSlope T (x/G)).re) x :=
      Complex.reCLM.hasFDerivAt.comp_hasDerivAt x (hasDerivAt_physicalScalarDispersion T G x)
    rw [hr.deriv, (hasDerivAt_physicalScalarDispersion T G x).deriv]
  rw [he]
  have hr : HasDerivAt (fun x => (deriv (physicalScalarDispersion T G) x).re)
      (((1/G^2 : ℝ) • scalarCurvature T (k/G)).re) k :=
    Complex.reCLM.hasFDerivAt.comp_hasDerivAt k (hasDerivAt_deriv_physicalScalarDispersion T G k)
  rw [hr.deriv]
  exact map_smul Complex.reCLM (1/G^2) (scalarCurvature T (k/G))

/-- The zone-center complex curvature inherits the inverse-square reciprocal-coordinate factor.
The zero-scale case is a formal constant-function identity, not a physical momentum convention.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-017`. -/
lemma physicalScalarDispersion_curvature_zero (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (G : ℝ) :
    deriv (deriv (physicalScalarDispersion T G)) 0 = (1 / G^2 : ℝ) •
      (-((2 * Real.pi : ℝ) : ℂ)^2 *
        (_root_.CondensedMatter.Bloch.entry T 0 0).sum (fun r c => (r 0 : ℂ)^2 * c)) := by
  rw [deriv_deriv_physicalScalarDispersion, zero_div, ← deriv_deriv_scalarDispersion, scalarDispersion_curvature_zero]

/-- Restricting the adopted hopping family to a finite displacement set gives the zone-center
curvature sum over exactly that set, including any zero coefficients.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-018`. -/
lemma curvature_zero_filter (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ)
    (s : Finset (Fin 1 → ℤ)) :
    deriv (deriv (scalarDispersion (T.filter (· ∈ s)))) 0 =
      -((2 * Real.pi : ℝ) : ℂ)^2 * ∑ r ∈ s, (r 0 : ℂ)^2 * (T r) 0 0 := by
  classical
  rw [scalarDispersion_curvature_zero]
  congr 1
  have hs : (_root_.CondensedMatter.Bloch.entry (T.filter (· ∈ s)) 0 0).support ⊆ s := by
    intro r hr
    by_contra hn
    have hz : (_root_.CondensedMatter.Bloch.entry (T.filter (· ∈ s)) 0 0) r = 0 := by
      change (T.filter (· ∈ s) r) 0 0 = 0
      rw [Finsupp.filter_apply_neg _ _ hn]
      rfl
    exact (Finsupp.mem_support_iff.mp hr) hz
  rw [Finsupp.sum_of_support_subset _ hs _ (by intros; simp)]
  apply Finset.sum_congr rfl
  intro r hr
  change (r 0 : ℂ)^2 * (T.filter (· ∈ s) r) 0 0 = _
  rw [Finsupp.filter_apply_pos _ _ hr]

/-- For nested finite displacement sets, subtracting the two curvatures leaves precisely the
omitted weighted coefficients of the same supplied hopping family.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-019`. -/
lemma curvature_zero_filter_sub (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ)
    (F S : Finset (Fin 1 → ℤ)) (h : S ⊆ F) :
    deriv (deriv (scalarDispersion (T.filter (· ∈ F)))) 0 -
      deriv (deriv (scalarDispersion (T.filter (· ∈ S)))) 0 =
      -((2 * Real.pi : ℝ) : ℂ)^2 * ∑ r ∈ F \ S, (r 0 : ℂ)^2 * (T r) 0 0 := by
  rw [curvature_zero_filter, curvature_zero_filter, ← mul_sub]
  congr 1
  exact (eq_sub_iff_add_eq.mpr (Finset.sum_sdiff h)).symm

/-- The finite-model curvature error is bounded by the displacement-squared absolute omitted
coefficients. This is a local finite corollary, not an infinite-tail or continuum estimate.

Project Koios declaration ID: `CM-BLOCH-SCALAR-THM-002`. -/
theorem norm_curvature_zero_filter_sub_le
    (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ)
    (F S : Finset (Fin 1 → ℤ)) (h : S ⊆ F) :
    ‖deriv (deriv (scalarDispersion (T.filter (· ∈ F)))) 0 -
      deriv (deriv (scalarDispersion (T.filter (· ∈ S)))) 0‖ ≤
      (2 * Real.pi)^2 * ∑ r ∈ F \ S, (r 0 : ℝ)^2 * ‖(T r) 0 0‖ := by
  rw [curvature_zero_filter_sub T F S h, norm_mul]
  have hp : ‖-((2 * Real.pi : ℝ) : ℂ)^2‖ = (2 * Real.pi)^2 := by
    rw [norm_neg, norm_pow, Complex.norm_real, Real.norm_eq_abs, sq_abs]
  rw [hp]
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
  calc
    _ ≤ ∑ r ∈ F \ S, ‖(r 0 : ℂ)^2 * (T r) 0 0‖ := norm_sum_le _ _
    _ = _ := by
      apply Finset.sum_congr rfl
      intro r _
      rw [norm_mul, norm_pow, ← Complex.ofReal_intCast, Complex.norm_real,
        Real.norm_eq_abs, sq_abs]

/-- The actual real-projected diagnostic obeys the same finite omitted-hopping bound, without
asserting that the complex symbol is exactly real.

Project Koios declaration ID: `CM-BLOCH-SCALAR-LEM-020`. -/
lemma abs_re_curvature_zero_filter_sub_le
    (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ)
    (F S : Finset (Fin 1 → ℤ)) (h : S ⊆ F) :
    |deriv (deriv (fun k => (scalarDispersion (T.filter (· ∈ F)) k).re)) 0 -
      deriv (deriv (fun k => (scalarDispersion (T.filter (· ∈ S)) k).re)) 0| ≤
      (2 * Real.pi)^2 * ∑ r ∈ F \ S, (r 0 : ℝ)^2 * ‖(T r) 0 0‖ := by
  rw [deriv_deriv_re_scalarDispersion, deriv_deriv_re_scalarDispersion]
  calc
    _ ≤ ‖scalarCurvature (T.filter (· ∈ F)) 0 -
        scalarCurvature (T.filter (· ∈ S)) 0‖ := by
      simpa using Complex.abs_re_le_norm
        (scalarCurvature (T.filter (· ∈ F)) 0 - scalarCurvature (T.filter (· ∈ S)) 0)
    _ ≤ _ := by
      simpa only [deriv_deriv_scalarDispersion] using
        norm_curvature_zero_filter_sub_le T F S h

end ProjectKoios.CondensedMatter.Bloch
