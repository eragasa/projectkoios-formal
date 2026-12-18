/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.Matrix.Hermitian
public import Mathlib.Analysis.InnerProductSpace.Spectrum
public import ProjectKoios.Mathematics.Analysis.SpecialFunctions.Trigonometric.Complex
public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.Spectrum
public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.Units

/-!
# Normalized finite Dirichlet sine basis

Admissible source sine modes form a complete orthonormal basis with unit-aware energy levels.

## i. Overview

This finite box binding owns the explicit normalized coefficient vectors in
`EuclideanSpace ℂ (Fin N)` and their existing Dirichlet-matrix eigen-equations. Its semantic home
is `ProjectKoios.QuantumMechanics.Piab1d`. Native Mathlib `OrthonormalBasis`, Hermitian matrix
operators, eigenspaces and finite-dimensional spanning are reused; there is no new state, frame,
normalization or spectral carrier. The generic squared-sine sum is imported from the Mathlib-shaped
local `Mathematics/Analysis/SpecialFunctions/Trigonometric/Complex.lean` leaf.

A finite label `k : Fin N` denotes physical mode number `k.val + 1`, excluding the zero and endpoint
aliases allowed by the unchanged natural-index phase API. Coordinates use the source factor
`sqrt (2/(N+1))`, not just division of exponentials by `2i`. The real-valued source columns are
embedded explicitly in the complex coefficient space used by the box contract. Their complex
orthonormality and spanning are proved, not inferred from real representability.

## ii. Key results

- `normalizedDirichletExponentialModeVector_eq_sin`: the exact existing phase convention.
- `dirichletSineMode_basis_properties`: explicit source modes are orthonormal and span the space.
- `dirichletSineBasis`: the corresponding native basis, retaining the explicit ordered columns.
- `dirichletEnergyLevelWithUnits_scaleUnit`: the energy readout obeys the native unit-change law.
- `map_dirichletHamiltonianWithUnits_mulVec_dirichletSineMode`: actual unit-aware eigen-equations.

## iii. Table of contents

- A. Conventions and scope
- B. Proof schematic
- C. Admissible sine family and basis
- D. Unit-aware levels

## iv. References

- Working monograph `quantum-states-and-operators.tex`, lines 738–797, at owner commit
  `678aa63193ca3292eeba5a39c10257f1cfa29fbc`: normalized sine columns, eigen-equations and finite
  real-basis assertion. Those chapter bytes also match the earlier `AUD-SRC-066` observation.
  The complex basis and coherent-unit adaptation are identified by `AUD-SRC-068`.
- Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`,
  `Analysis/InnerProductSpace/{Spectrum,PiL2}.lean`, `Analysis/Matrix/Hermitian.lean`, and
  `LinearAlgebra/FiniteDimensional/Lemmas.lean`: native symmetry, orthogonality, basis and span APIs.
- Complete companion: `proofs/FiniteMatrix/QuantumMechanics/InfiniteSquareWell/PIAB1D-SINE-THM-001-finite-sine-basis.tex`.

## A. Conventions and scope

The standard complex inner product is conjugate-linear in its first argument and uses unweighted
finite counting coordinates. Angles are dimensionless and in radians. All mode coefficients are dimensionless and real-valued after complex
embedding. The basis is ordered by increasing physical mode number; the dimensionless eigenvalue
is `2 - 2 cos θ`, and the unit-aware energy is `E₀ (N+1)^2/2` times that value.

Unit-aware matrices and energy values are read in the same supplied context. The energy eigen-
equation is algebraic even at zero scale; strict energy ordering additionally requires positive
length, mass and action. The action parameter is still not bound to an authenticated physical
constant. The natural-index phase API and all earlier declarations remain unchanged.

The construction includes the empty basis at `N = 0`. It does not identify the ordered family with
Mathlib's decreasing eigenvalue list, construct a selected proper retained frame, authenticate
runtime columns or prove continuum sampling, Hilbert-space dilation, partial-domain transport,
self-adjointness, continuum completeness or convergence.

## B. Proof schematic

```mermaid
flowchart TD
    phase["LEM-001<br/>Existing exponential convention equals sine"]
    indices["Admissible Fin N labels<br/>physical indices 1,...,N"]
    order["LEM-002/003/004<br/>Angles in (0,π), distinct increasing eigenvalues"]
    sum["Generic squared-sine sum<br/>MATH-TRIG-FINITE-LEM-002"]
    norm["LEM-007<br/>Exact unit normalization"]
    eigen["LEM-005/006/008<br/>Scaled existing eigen-equation and eigenspace membership"]
    orth["LEM-009<br/>Hermitian distinct-eigenvalue orthogonality"]
    basis["THM-001; DEF-003<br/>Orthonormality plus cardinality gives the complete native basis"]
    hermitian["Existing real Dirichlet symmetry<br/>Native complex Hermitian operator"]
    scale["Units.boxEnergyScale<br/>Positive length, mass and action for strict energy ordering"]
    units["DEF-004; LEM-015/016/017/018<br/>Unit-aware levels, conversion, ordering and eigen-equation"]
    phase --> eigen
    indices --> order
    indices --> norm
    sum --> norm
    eigen --> orth
    order --> orth
    norm --> orth
    hermitian --> orth
    orth --> basis
    eigen --> units
    order --> units
    scale --> units
```

All abbreviated IDs in the schematic have prefix `PIAB1D-SINE-`.

## C. Admissible sine family and basis
-/

@[expose] public section

namespace ProjectKoios.QuantumMechanics.Piab1d

open scoped BigOperators
open ProjectKoios.QuantumMechanics.FiniteDifference

/--
Identify the existing exponential convention with its real sine coefficient.

Project Koios declaration ID: `PIAB1D-SINE-LEM-001`.

The natural mode index is unrestricted here, so the identity includes zero and aliased modes.
Division by `2i` supplies the sine convention, not unit Euclidean normalization.
-/
lemma normalizedDirichletExponentialModeVector_eq_sin (N k : ℕ) (i : Fin N) :
    normalizedDirichletExponentialModeVector N (dirichletPhase N k) i =
      (Real.sin (((i.val : ℝ) + 1) * dirichletPhaseAngle N k) : ℂ) := by
  let θ := dirichletPhaseAngle N k
  have hphase : dirichletPhase N k = Complex.exp ((θ : ℂ) * Complex.I) := by
    simp [dirichletPhase, θ, dirichletPhaseAngle]
  simp only [normalizedDirichletExponentialModeVector,
    finiteNormalizedAntisymmetricExponentialMode, normalizedAntisymmetricExponentialMode,
    antisymmetricExponentialMode, exponentialMode, hphase, Int.ofNat_eq_natCast,
    zpow_neg, zpow_natCast]
  have hpow : Complex.exp ((θ : ℂ) * Complex.I) ^ (i.val + 1) =
      Complex.exp (((i.val + 1 : ℕ) : ℂ) * ((θ : ℂ) * Complex.I)) :=
    (Complex.exp_nat_mul _ (i.val + 1)).symm
  simp only [hpow]
  rw [← Complex.exp_neg]
  have hp : ((i.val + 1 : ℕ) : ℂ) * ((θ : ℂ) * Complex.I) =
      ((((i.val : ℝ) + 1) * θ : ℝ) : ℂ) * Complex.I := by push_cast; ring
  rw [hp, ← neg_mul, Complex.exp_mul_I, Complex.exp_mul_I, Complex.cos_neg, Complex.sin_neg,
    Complex.ofReal_sin]
  field_simp
  ring

/--
An admissible finite label gives a strictly positive source angle.

Project Koios declaration ID: `PIAB1D-SINE-LEM-002`.

The physical mode number is the label plus one, rather than the unrestricted natural label of the
earlier phase API.
-/
lemma dirichletPhaseAngle_pos (N : ℕ) (k : Fin N) : 0 < dirichletPhaseAngle N (k.val + 1) := by
  unfold dirichletPhaseAngle
  exact div_pos (mul_pos (by exact_mod_cast Nat.succ_pos k.val) Real.pi_pos) (by positivity)

/--
An admissible finite label keeps its source angle strictly below pi.

Project Koios declaration ID: `PIAB1D-SINE-LEM-003`.

The upper bound excludes the endpoint alias; no nonempty index instance is required outside the
supplied finite label.
-/
lemma dirichletPhaseAngle_lt_pi (N : ℕ) (k : Fin N) : dirichletPhaseAngle N (k.val + 1) < Real.pi := by
  unfold dirichletPhaseAngle
  rw [div_lt_iff₀ (show 0 < (N : ℝ) + 1 by positivity)]
  have hk : ((k.val + 1 : ℕ) : ℝ) < (N : ℝ) + 1 := by exact_mod_cast Nat.succ_lt_succ k.isLt
  nlinarith [Real.pi_pos]

/--
Construct the dimensionless negative-difference eigenvalue of an admissible sine mode.

Project Koios declaration ID: `PIAB1D-SINE-DEF-001`.

The value `2 - 2 cos θ` does not yet include the inverse-square grid scale or physical kinetic
coefficient. Labels are ordered by increasing physical mode number.
-/
noncomputable def dirichletSineEigenvalue (N : ℕ) (k : Fin N) : ℝ :=
  2 - 2 * Real.cos (dirichletPhaseAngle N (k.val + 1))

/--
The explicit dimensionless eigenvalues increase strictly with their finite labels.

Project Koios declaration ID: `PIAB1D-SINE-LEM-004`.

This proves distinctness of the source family; it does not identify labels with Mathlib's separate
decreasing eigenvalue list.
-/
lemma dirichletSineEigenvalue_strictMono (N : ℕ) : StrictMono (dirichletSineEigenvalue N) := by
  intro k l hkl
  have hangle : dirichletPhaseAngle N (k.val + 1) < dirichletPhaseAngle N (l.val + 1) := by
    unfold dirichletPhaseAngle
    apply div_lt_div_of_pos_right _ (by positivity)
    apply mul_lt_mul_of_pos_right _ Real.pi_pos
    exact_mod_cast Nat.succ_lt_succ hkl
  have hc := Real.strictAntiOn_cos ⟨(dirichletPhaseAngle_pos N k).le, (dirichletPhaseAngle_lt_pi N k).le⟩
    ⟨(dirichletPhaseAngle_pos N l).le, (dirichletPhaseAngle_lt_pi N l).le⟩ hangle
  dsimp [dirichletSineEigenvalue]
  linarith

/--
Construct the source sine vector with its explicit Euclidean unit-normalization factor.

Project Koios declaration ID: `PIAB1D-SINE-DEF-002`.

Coordinates have factor `sqrt (2/(N+1))` and physical indices `i.val+1`, `k.val+1`. Real
coefficients are explicitly embedded in the complex finite coefficient space. This is not a
continuum wavefunction or a weighted nodal-amplitude vector.
-/
noncomputable def dirichletSineMode (N : ℕ) (k : Fin N) : EuclideanSpace ℂ (Fin N) :=
  WithLp.toLp 2 fun i =>
    ((Real.sqrt (2 / ((N : ℝ) + 1)) *
      Real.sin (((i.val : ℝ) + 1) * dirichletPhaseAngle N (k.val + 1)) : ℝ) : ℂ)

/--
Bind the normalized sine vector to the unchanged canonical exponential vector.

Project Koios declaration ID: `PIAB1D-SINE-LEM-005`.

The additional real square-root factor is exactly the missing unit-vector normalization; no old
definition is renamed or given a stronger meaning.
-/
lemma dirichletSineMode_eq_smul_canonicalMode (N : ℕ) (k : Fin N) :
    (dirichletSineMode N k).ofLp = (Real.sqrt (2 / ((N : ℝ) + 1)) : ℂ) •
      normalizedDirichletExponentialModeVector N (dirichletPhase N (k.val + 1)) := by
  funext i
  simp only [dirichletSineMode, WithLp.ofLp_toLp, Pi.smul_apply, smul_eq_mul,
    normalizedDirichletExponentialModeVector_eq_sin, Complex.ofReal_mul]

/--
The explicitly normalized sine vector satisfies the existing negative-difference eigen-equation.

Project Koios declaration ID: `PIAB1D-SINE-LEM-006`.

This transports the old phase equation through the proved normalization identity, without assuming
a final spectral package.
-/
lemma negativeDirichletDifferenceMatrix_mulVec_dirichletSineMode (N : ℕ) (k : Fin N) :
    (negativeDirichletDifferenceMatrix N).mulVec (dirichletSineMode N k).ofLp =
      (dirichletSineEigenvalue N k : ℂ) • (dirichletSineMode N k).ofLp := by
  rw [dirichletSineMode_eq_smul_canonicalMode, Matrix.mulVec_smul,
    negativeDirichletDifferenceMatrix_mulVec_canonicalMode_cosine]
  simp only [dirichletSineEigenvalue, smul_smul]
  congr 1
  push_cast
  ring

/--
The squared norm of each explicit sine mode is exactly one.

Project Koios declaration ID: `PIAB1D-SINE-LEM-007`.

The proof uses the actual finite squared-sine sum and the explicit square-root factor in
unweighted counting coordinates, not an assumed normalization field.
-/
lemma dirichletSineMode_inner_self (N : ℕ) (k : Fin N) : inner ℂ (dirichletSineMode N k) (dirichletSineMode N k) = 1 := by
  have hsum := ProjectKoios.Real.sum_range_sin_sq_dirichlet N (k.val + 1) (Nat.succ_pos k.val) (Nat.succ_le_of_lt k.isLt)
  have hsqrt : Real.sqrt (2 / ((N : ℝ) + 1)) ^ 2 = 2 / ((N : ℝ) + 1) :=
    Real.sq_sqrt (by positivity)
  have hsum' : (∑ i : Fin N,
      Real.sin (((i.val : ℝ) + 1) * dirichletPhaseAngle N (k.val + 1)) ^ 2) =
        ((N : ℝ) + 1) / 2 := by
    rw [Fin.sum_univ_eq_sum_range (fun i : ℕ =>
      Real.sin (((i : ℝ) + 1) * dirichletPhaseAngle N (k.val + 1)) ^ 2) N]
    exact hsum
  have hreal : ∑ i : Fin N,
      (Real.sqrt (2 / ((N : ℝ) + 1)) *
        Real.sin (((i.val : ℝ) + 1) * dirichletPhaseAngle N (k.val + 1))) ^ 2 = 1 := by
    simp_rw [mul_pow]
    rw [← Finset.mul_sum, hsqrt, hsum']
    field_simp [show (N : ℝ) + 1 ≠ 0 by positivity]
  simpa only [dirichletSineMode, EuclideanSpace.inner_toLp_toLp, dotProduct, Pi.star_apply,
    RCLike.star_def, Complex.conj_ofReal, ← pow_two, Complex.ofReal_sum,
    Complex.ofReal_pow, Complex.ofReal_one] using congrArg Complex.ofReal hreal

/--
Place each explicit mode in the native finite operator's actual eigenspace.

Project Koios declaration ID: `PIAB1D-SINE-LEM-008`.

The operator is the existing matrix transported to Euclidean coefficient space. No unbounded
continuum operator or domain is introduced.
-/
lemma dirichletSineMode_mem_eigenspace (N : ℕ) (k : Fin N) : dirichletSineMode N k ∈
    Module.End.eigenspace (negativeDirichletDifferenceMatrix N).toEuclideanLin (dirichletSineEigenvalue N k : ℂ) := by
  rw [Module.End.mem_eigenspace_iff]
  change Matrix.toLpLin 2 2 (negativeDirichletDifferenceMatrix N) (dirichletSineMode N k) = _
  rw [Matrix.toLpLin_apply, negativeDirichletDifferenceMatrix_mulVec_dirichletSineMode]
  rfl

/--
The normalized complex sine family is orthonormal in the standard coefficient inner product.

Project Koios declaration ID: `PIAB1D-SINE-LEM-009`.

Distinct increasing real eigenvalues and the actual Hermitian Dirichlet matrix supply cross-mode
orthogonality; the diagonal normalization was proved separately.
-/
lemma orthonormal_dirichletSineMode (N : ℕ) : Orthonormal ℂ (dirichletSineMode N) := by
  have hmatrix : (negativeDirichletDifferenceMatrix N).IsHermitian := by
    rw [negativeDirichletDifferenceMatrix_eq_neg_map_centeredDirichletLaplacian1D]
    apply Matrix.IsHermitian.neg
    apply (Matrix.isHermitian_iff_isSymm.mpr (centeredDirichletLaplacian1D_isSymm N 1)).map
      Complex.ofReal
    intro x
    simp
  rw [orthonormal_iff_ite]
  intro i j
  split_ifs with hij
  · subst j
    exact dirichletSineMode_inner_self N i
  · have hne : (dirichletSineEigenvalue N i : ℂ) ≠ (dirichletSineEigenvalue N j : ℂ) := by
      intro h
      exact hij ((dirichletSineEigenvalue_strictMono N).injective (Complex.ofReal_injective h))
    have hs := Matrix.isSymmetric_toEuclideanLin_iff.mpr hmatrix
    exact hs.orthogonalFamily_eigenspaces hne
      ⟨dirichletSineMode N i, dirichletSineMode_mem_eigenspace N i⟩ ⟨dirichletSineMode N j, dirichletSineMode_mem_eigenspace N j⟩

/--
The explicit normalized sine family is an orthonormal basis of the full finite coefficient space.

Project Koios declaration ID: `PIAB1D-SINE-THM-001`.

Orthonormality gives linear independence, and its cardinality equals the native complex finrank,
proving that its span is top. The empty family at `N=0` is included. This is a proved
complexification of the source's real finite-basis assertion, not continuum completeness.
-/
theorem dirichletSineMode_basis_properties (N : ℕ) : Orthonormal ℂ (dirichletSineMode N) ∧
    Submodule.span ℂ (Set.range (dirichletSineMode N)) = ⊤ := by
  exact ⟨orthonormal_dirichletSineMode N,
    (orthonormal_dirichletSineMode N).linearIndependent.span_eq_top_of_card_eq_finrank' (by simp)⟩

/--
Package the proved explicit sine family as a native orthonormal basis.

Project Koios declaration ID: `PIAB1D-SINE-DEF-003`.

The actual orthonormality and spanning proofs populate the constructor; no selected-state,
isometry or completeness field is assumed as input.
-/
noncomputable def dirichletSineBasis (N : ℕ) : OrthonormalBasis (Fin N) ℂ (EuclideanSpace ℂ (Fin N)) :=
  OrthonormalBasis.mk (dirichletSineMode_basis_properties N).1 (dirichletSineMode_basis_properties N).2.ge

/--
The native basis retains each prescribed source sine column without rephasing or reordering.

Project Koios declaration ID: `PIAB1D-SINE-LEM-010`.

The identity exposes the construction for concrete retained-state consumers.
-/
lemma dirichletSineBasis_apply (N : ℕ) (k : Fin N) : dirichletSineBasis N k = dirichletSineMode N k := by
  exact congrFun (OrthonormalBasis.coe_mk _ _) k

/--
Every admissible source mode has a strictly positive negative-difference eigenvalue.

Project Koios declaration ID: `PIAB1D-SINE-LEM-011`.

The strict angle bounds exclude zero and endpoint aliases; physical energy positivity additionally
depends on the physical scale.
-/
lemma dirichletSineEigenvalue_pos (N : ℕ) (k : Fin N) : 0 < dirichletSineEigenvalue N k := by
  have hc := Real.strictAntiOn_cos ⟨le_rfl, Real.pi_pos.le⟩
    ⟨(dirichletPhaseAngle_pos N k).le, (dirichletPhaseAngle_lt_pi N k).le⟩ (dirichletPhaseAngle_pos N k)
  simp only [Real.cos_zero] at hc
  dsimp [dirichletSineEigenvalue]
  linarith

/--
Rewrite the cosine eigenvalue in the source half-angle squared-sine form.

Project Koios declaration ID: `PIAB1D-SINE-LEM-012`.

The value is `4 sin² (θ/2)` before the Hamiltonian's grid and kinetic factors are applied.
-/
lemma dirichletSineEigenvalue_eq_sin_sq (N : ℕ) (k : Fin N) : dirichletSineEigenvalue N k =
    4 * Real.sin (dirichletPhaseAngle N (k.val + 1) / 2) ^ 2 := by
  have hc := Real.cos_two_mul (dirichletPhaseAngle N (k.val + 1) / 2)
  rw [show 2 * (dirichletPhaseAngle N (k.val + 1) / 2) =
    dirichletPhaseAngle N (k.val + 1) by ring] at hc
  dsimp [dirichletSineEigenvalue]
  nlinarith [Real.sin_sq_add_cos_sq (dirichletPhaseAngle N (k.val + 1) / 2)]

/--
Expose the unit Euclidean norm of each admissible finite sine mode.

Project Koios declaration ID: `PIAB1D-SINE-LEM-013`.

This is coefficient normalization, not the normalization of a sampled physical wavefunction under
a rescaled measure.
-/
lemma dirichletSineMode_norm (N : ℕ) (k : Fin N) : ‖dirichletSineMode N k‖ = 1 :=
  (orthonormal_dirichletSineMode N).1 k

/--
Every admissible normalized source mode is nonzero.

Project Koios declaration ID: `PIAB1D-SINE-LEM-014`.

Unlike the old unrestricted natural-index equations, these finite labels cannot select the zero
mode.
-/
lemma dirichletSineMode_ne_zero (N : ℕ) (k : Fin N) : dirichletSineMode N k ≠ 0 :=
  (orthonormal_dirichletSineMode N).ne_zero k

/-! ## D. Unit-aware levels -/

open Dimension UnitDependent

/--
Construct the energy-tagged finite box level from the admissible dimensionless eigenvalue.

Project Koios declaration ID: `PIAB1D-SINE-DEF-004`.

The scale is `E₀ (N+1)^2/2` times `2-2 cos θ`, with all physical inputs read in one common unit
context. The action is supplied, not identified with a legacy SI constant; the algebraic
construction retains totalized zero cases.
-/
noncomputable def dirichletEnergyLevelWithUnits (N : ℕ)
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) (k : Fin N) :
    WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹ * T𝓭⁻¹) ℝ :=
  (((N : ℝ) + 1) ^ 2 / 2 * dirichletSineEigenvalue N k) • boxEnergyScale length mass action

/--
Expose the numerical coordinate of the energy-tagged finite level.

Project Koios declaration ID: `PIAB1D-SINE-LEM-015`.

The formula is a fixed-unit extraction; converting the unit context is a separate proved law.
-/
lemma dirichletEnergyLevelWithUnits_val (N : ℕ)
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) (k : Fin N) :
    (dirichletEnergyLevelWithUnits N length mass action k).val =
      ((N : ℝ) + 1) ^ 2 / 2 * dirichletSineEigenvalue N k * (boxEnergyScale length mass action).val := rfl

/--
Consistent input conversion gives the native energy conversion law for each finite level.

Project Koios declaration ID: `PIAB1D-SINE-LEM-016`.

The mode label and dimensionless grid convention stay fixed while length, mass and action convert
together.
-/
lemma dirichletEnergyLevelWithUnits_scaleUnit (u v : LTMCTUnitChoices) (N : ℕ)
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) (k : Fin N) :
    dirichletEnergyLevelWithUnits N (scaleUnit u v length) (scaleUnit u v mass) (scaleUnit u v action) k =
      scaleUnit u v (dirichletEnergyLevelWithUnits N length mass action k) := by
  simp only [dirichletEnergyLevelWithUnits, boxEnergyScale_scaleUnit, LinearUnitDependent.scaleUnit_smul]

/--
Finite energy levels increase strictly under positive physical scale hypotheses.

Project Koios declaration ID: `PIAB1D-SINE-LEM-017`.

Positive length, mass and action give positive `E₀`; zero action would instead collapse all energy
levels. The ordering compares numerical energy coordinates in a fixed common unit context.
-/
lemma dirichletEnergyLevelWithUnits_strictMono (N : ℕ)
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ)
    (hL : 0 < length.val) (hm : 0 < mass.val) (ha : 0 < action.val) :
    StrictMono (fun k => (dirichletEnergyLevelWithUnits N length mass action k).val) := by
  intro i j hij
  simp only [dirichletEnergyLevelWithUnits_val]
  apply mul_lt_mul_of_pos_right _ (boxEnergyScale_pos length mass action hL hm ha)
  exact mul_lt_mul_of_pos_left ((dirichletSineEigenvalue_strictMono N) hij) (by positivity)

/--
The actual unit-aware Hamiltonian acts on each explicit sine mode by its energy-tagged level.

Project Koios declaration ID: `PIAB1D-SINE-LEM-018`.

The real energy matrix is complexified only after numerical extraction in the same unit context.
The algebraic identity includes zero scales; it is not continuum intertwining, runtime eigensolver
verification or physical constant authentication.
-/
lemma map_dirichletHamiltonianWithUnits_mulVec_dirichletSineMode (N : ℕ)
    (length : WithDim L𝓭 ℝ) (mass : WithDim M𝓭 ℝ)
    (action : WithDim (M𝓭 * L𝓭 * L𝓭 * T𝓭⁻¹) ℝ) (k : Fin N) :
    ((dirichletHamiltonianWithUnits N length mass action).val.map Complex.ofReal).mulVec
        (dirichletSineMode N k).ofLp =
      ((dirichletEnergyLevelWithUnits N length mass action k).val : ℂ) • (dirichletSineMode N k).ofLp := by
  have hmap : ((dirichletHamiltonianWithUnits N length mass action).val.map Complex.ofReal) =
      ((boxEnergyScale length mass action).val : ℂ) •
        (dirichletHamiltonian N (1 / ((N : ℝ) + 1)) (-1 / 2)).map Complex.ofReal := by
    ext i j
    simp [dirichletHamiltonianWithUnits, Matrix.map_apply, Matrix.smul_apply]
  rw [hmap, Matrix.smul_mulVec,
    map_dirichletHamiltonian_eq_smul_negativeDirichletDifferenceMatrix N
      (1 / ((N : ℝ) + 1)) (-1 / 2) (by positivity),
    Matrix.smul_mulVec, negativeDirichletDifferenceMatrix_mulVec_dirichletSineMode]
  simp only [smul_smul, dirichletEnergyLevelWithUnits_val]
  congr 1
  push_cast
  field_simp

end ProjectKoios.QuantumMechanics.Piab1d
