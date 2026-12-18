/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import ProjectKoios.QuantumMechanics.FiniteDifference.OddExtension1D
public import ProjectKoios.FiniteMatrix.QuantumMechanics.InfiniteSquareWell.FiniteDifference

/-!
# PIAB1D exponential modes and analysis-dependent stencil correspondences

Exact endpoint quantization and finite eigen-equations analyze an independently constructed parent.

## i. Overview

Dirichlet modes are antisymmetric combinations of counter-propagating translation characters.
This preserves their complex-exponential convention and proves the exact recurrence, endpoint
conditions and actual matrix eigen-equations. Construction is imported, never defined from desired
spectral values. The unchanged complexification bridge `PIAB1D-FD-THM-002` and periodic comparisons
`PIAB1D-BOUNDARY-THM-003/004` now live here because their native difference/periodic carriers import
legacy mode analysis. Removing that import from construction therefore cuts the entire transitive
legacy mode chain, not merely a module named Spectrum. Names, IDs, propositions and bodies remain.

Prospective physical placement is PhyslibAlpha `QuantumMechanics/InfiniteSquareWell/FiniteDifference`,
namespace `QuantumMechanics.InfiniteSquareWell`; Koios source metadata stays local. The normalized
sine basis and adopted-parent spectral decomposition are actual downstream consumers.

## ii. Key results

- `map_dirichletHamiltonian_eq_smul_negativeDirichletDifferenceMatrix`: preserved actual stencil
  complexification at nonzero spacing, now downstream of construction.
- `negativePeriodicDifferenceMatrix_eq_map_cyclicClosure`: exact declared periodic comparison,
  not identification of physical Dirichlet and periodic boundary conditions.
- `dirichletExponentialMode_specification`: endpoint and local recurrence data at a nonzero phase.
- `negativeDirichletDifferenceMatrix_mulVec_canonicalMode_cosine`: canonical finite cosine levels.
- `map_dirichletHamiltonian_mulVec_canonicalMode_cosine`: actual scaled matrix action.

## iii. Table of contents

- A. Proof schematic

## iv. References

- The same subject's `FiniteDifference.lean`: spectrum-independent signed real stencil/corners.
- Existing `FiniteDifference/{ExponentialMode1D,DirichletMatrixMode1D,TwistedCyclic1D,OddExtension1D}`:
  exact lattice modes, finite restriction and separately declared boundary carriers.
- Pinned Mathlib trigonometric APIs for the existing exponential/cosine convention.
- Existing publication/source locators and stable IDs are preserved; no new printed claim is added.

## A. Proof schematic

```mermaid
flowchart TD
    construction["Independently constructed signed stencil and corner closure"]
    carriers["Existing complex finite-difference / periodic carriers"]
    correspondence["Preserved complexification and explicit periodic comparisons"]
    phase["Nonzero translation phase and endpoint quantization"]
    recurrence["Actual antisymmetric recurrence and finite boundary restriction"]
    canonical["Canonical phase: exact cosine eigenvalues and unchanged modes"]
    actual["Actual signed parent finite eigen-equation"]
    construction --> correspondence
    carriers --> correspondence
    phase --> recurrence
    recurrence --> canonical
    correspondence --> actual
    canonical --> actual
```

No normalized completeness, native sorted inventory, continuum sampling or runtime identity is
inferred here. The complete normalized columns and same-parent full reconstruction remain later
analysis, while runtime and binary64 bindings remain separate obligations.
-/

@[expose] public section

namespace ProjectKoios.QuantumMechanics.Piab1d

open ProjectKoios.QuantumMechanics.FiniteDifference

/-- Complexification identifies the actual signed stencil with its scaled negative-difference matrix.

Project Koios declaration ID: `PIAB1D-FD-THM-002`.

The nonzero spacing permits the inverse-square scaling identity. The coefficient remains
`-kineticScale / h ^ 2`; no positive kinetic convention is silently substituted. -/
theorem map_dirichletHamiltonian_eq_smul_negativeDirichletDifferenceMatrix
    (N : ℕ) (h kineticScale : ℝ) (hh : h ≠ 0) :
    (dirichletHamiltonian N h kineticScale).map Complex.ofReal =
      (-((kineticScale / h ^ 2 : ℝ) : ℂ)) • negativeDirichletDifferenceMatrix N := by
  rw [dirichletHamiltonian, centeredDirichletLaplacian1D_eq_inv_sq_smul_unit N h hh,
    negativeDirichletDifferenceMatrix_eq_neg_map_centeredDirichletLaplacian1D]
  ext i j
  simp only [Matrix.map_apply, Matrix.smul_apply, Matrix.neg_apply, smul_eq_mul]
  norm_cast
  ring

/-- The specified periodic corner correction equals the complexified real coupling at coefficient -1.

Project Koios declaration ID: `PIAB1D-BOUNDARY-THM-003`.

Both sides use the same distinct endpoint coordinates of size N + 2. This compares explicit
corner matrices, not the physical equivalence of Dirichlet and periodic boundary conditions. -/
theorem periodicCornerCorrection_eq_map_cyclicCornerCoupling (N : ℕ) :
    periodicCornerCorrection N = (cyclicCornerCoupling N (-1)).map Complex.ofReal := by
  ext i j
  simp [periodicCornerCorrection, twistedCornerCorrection, cyclicCornerCoupling,
    Matrix.single_apply]
  split_ifs <;> norm_num

/-- The specified periodic negative-difference matrix is the complexified unit-spacing cyclic closure.

Project Koios declaration ID: `PIAB1D-BOUNDARY-THM-004`.

The parent is the negative real Dirichlet stencil and its two corner coefficients are -1.
This exact matrix comparison does not identify the unclosed Dirichlet operator with the cycle. -/
theorem negativePeriodicDifferenceMatrix_eq_map_cyclicClosure (N : ℕ) :
    negativePeriodicDifferenceMatrix N =
      (cyclicClosure N (-(centeredDirichletLaplacian1D (N + 2) 1)) (-1)).map
        Complex.ofReal := by
  rw [negativePeriodicDifferenceMatrix_eq_dirichlet_add_corner,
    negativeDirichletDifferenceMatrix_eq_neg_map_centeredDirichletLaplacian1D]
  ext i j
  simp [cyclicClosure, periodicCornerCorrection, twistedCornerCorrection, cyclicCornerCoupling,
    Matrix.single_apply]
  split_ifs <;> norm_num


/-- Record equality of forward and reciprocal phase powers at a specified integer endpoint.

Project Koios declaration ID: `PIAB1D-SPECTRUM-DEF-001`.

This is the right-wall cancellation condition for an antisymmetric mode. The definition itself
does not require a nonzero phase; recurrence lemmas state that hypothesis separately. -/
def SatisfiesDirichletPhaseCondition (z : ℂ) (endpoint : ℤ) : Prop :=
  z ^ endpoint = z ^ (-endpoint)

/-- Form the antisymmetric difference of the two counter-propagating complex phase modes.

Project Koios declaration ID: `PIAB1D-SPECTRUM-DEF-002`.

The integer-lattice expression is not divided by 2i here and carries no unit-norm assertion. -/
noncomputable def dirichletExponentialMode (z : ℂ) (n : ℤ) : ℂ :=
  antisymmetricExponentialMode z n

/-- Antisymmetry makes the phase mode vanish at the left endpoint zero.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-001`.

The two zeroth powers cancel for every supplied phase, without right-wall quantization. -/
theorem dirichletExponentialMode_zero (z : ℂ) :
    dirichletExponentialMode z 0 = 0 := by
  exact antisymmetricExponentialMode_zero z

/-- Equal forward and reciprocal powers make the antisymmetric mode vanish at the specified endpoint.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-002`.

Only the declared endpoint condition is used; the phase-nonzero recurrence hypothesis is absent. -/
theorem dirichletExponentialMode_endpoint_eq_zero
    (z : ℂ) (endpoint : ℤ) (hphase : SatisfiesDirichletPhaseCondition z endpoint) :
    dirichletExponentialMode z endpoint = 0 := by
  exact antisymmetricExponentialMode_eq_zero_of_forward_eq_backward z endpoint hphase

/-- A nonzero phase gives the exact centered-difference action on the antisymmetric lattice mode.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-003`.

The phase-nonzero hypothesis supports reciprocal integer powers. No finite right boundary or
nonzero-vector claim is needed for this local recurrence. -/
theorem negativeSecondDifferenceAt_dirichletExponentialMode
    (z : ℂ) (hz : z ≠ 0) (n : ℤ) :
    negativeSecondDifferenceAt (dirichletExponentialMode z) n =
      (2 - z⁻¹ - z) * dirichletExponentialMode z n := by
  exact negativeSecondDifferenceAt_antisymmetricExponentialMode z hz n

/-- Combine both endpoint cancellations with the local centered-difference action of one phase mode.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-004`.

The supplied nonzero phase and endpoint quantization discharge distinct obligations. These are
boundary/recurrence facts, not a completeness or normalization package. -/
theorem dirichletExponentialMode_specification
    (z : ℂ) (hz : z ≠ 0) (endpoint : ℤ)
    (hphase : SatisfiesDirichletPhaseCondition z endpoint) :
    dirichletExponentialMode z 0 = 0 ∧
      dirichletExponentialMode z endpoint = 0 ∧
      ∀ n, negativeSecondDifferenceAt (dirichletExponentialMode z) n =
        (2 - z⁻¹ - z) * dirichletExponentialMode z n := by
  exact ⟨dirichletExponentialMode_zero z,
    dirichletExponentialMode_endpoint_eq_zero z endpoint hphase,
    negativeSecondDifferenceAt_dirichletExponentialMode z hz⟩

/-- Restrict the antisymmetric phase mode to the finite interior coordinates.

Project Koios declaration ID: `PIAB1D-SPECTRUM-DEF-003`.

A finite slot i represents lattice position i.val + 1. Empty inventories and arbitrary phase
inputs retain their algebraic meaning; this vector is not unit-normalized. -/
noncomputable def dirichletExponentialModeVector (N : ℕ) (z : ℂ) : Fin N → ℂ :=
  finiteAntisymmetricExponentialMode N z

/-- Endpoint quantization transports the lattice recurrence to the actual finite Dirichlet matrix.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-005`.

The phase is nonzero and the right endpoint is N + 1. The conclusion is a matrix action equation;
it does not additionally assert that the supplied finite mode is nonzero. -/
theorem negativeDirichletDifferenceMatrix_mulVec_dirichletExponentialModeVector
    (N : ℕ) (z : ℂ) (hz : z ≠ 0)
    (hphase : SatisfiesDirichletPhaseCondition z (Int.ofNat (N + 1))) :
    Matrix.mulVec (negativeDirichletDifferenceMatrix N) (dirichletExponentialModeVector N z) =
      (2 - z⁻¹ - z) • dirichletExponentialModeVector N z := by
  apply negativeDirichletDifferenceMatrix_mulVec_finiteAntisymmetricExponentialMode N z hz
  exact antisymmetricExponentialMode_eq_zero_of_forward_eq_backward
    z (Int.ofNat (N + 1)) hphase

/-- Use the fixed division-by-2i convention for the finite antisymmetric phase vector.

Project Koios declaration ID: `PIAB1D-SPECTRUM-DEF-004`.

For the canonical unit-circle phase this gives sine samples. The historical name `normalized`
does not mean Euclidean unit norm; the later sine basis supplies that additional factor. -/
noncomputable def normalizedDirichletExponentialModeVector (N : ℕ) (z : ℂ) : Fin N → ℂ :=
  finiteNormalizedAntisymmetricExponentialMode N z

/-- Read the real-coordinate version of the finite division-by-2i phase mode.

Project Koios declaration ID: `PIAB1D-SPECTRUM-DEF-005`.

Equality with the complex vector requires the separately stated conjugation/inversion condition;
defining this readout alone asserts neither that equality nor unit normalization. -/
noncomputable def realDirichletExponentialModeVector (N : ℕ) (z : ℂ) : Fin N → ℝ :=
  fun i => realAntisymmetricExponentialMode z (Int.ofNat (i.val + 1))

/-- Conjugation equal to inversion identifies the complex sine-convention mode with a real embedding.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-006`.

This is an exact coordinate-reality identity under the supplied phase condition, not a claim
that the finite vector has unit norm. No phase-nonzero hypothesis is used here. -/
theorem ofReal_realDirichletExponentialModeVector
    (N : ℕ) (z : ℂ) (hconj : starRingEnd ℂ z = z⁻¹) :
    (fun i => (realDirichletExponentialModeVector N z i : ℂ)) =
      normalizedDirichletExponentialModeVector N z := by
  funext i
  exact ofReal_realAntisymmetricExponentialMode z (Int.ofNat (i.val + 1)) hconj

/-- The division-by-2i phase convention preserves the exact finite matrix action equation.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-007`.

A nonzero phase and its right-wall condition are supplied. This fixed scalar convention does
not establish Euclidean unit normalization or nonvanishing of every admitted mode vector. -/
theorem negativeDirichletDifferenceMatrix_mulVec_normalizedDirichletExponentialModeVector
    (N : ℕ) (z : ℂ) (hz : z ≠ 0)
    (hphase : SatisfiesDirichletPhaseCondition z (Int.ofNat (N + 1))) :
    Matrix.mulVec (negativeDirichletDifferenceMatrix N)
        (normalizedDirichletExponentialModeVector N z) =
      (2 - z⁻¹ - z) • normalizedDirichletExponentialModeVector N z := by
  apply negativeDirichletDifferenceMatrix_mulVec_finiteNormalizedAntisymmetricExponentialMode
    N z hz
  exact antisymmetricExponentialMode_eq_zero_of_forward_eq_backward
    z (Int.ofNat (N + 1)) hphase

/-- Construct the canonical unit-circle phase with angle k times pi divided by N + 1.

Project Koios declaration ID: `PIAB1D-SPECTRUM-DEF-006`.

The natural mode index is unrestricted, so aliases or zero sine vectors remain possible. The
later finite-basis API restricts physical mode numbers to 1 through N. -/
noncomputable def dirichletPhase (N k : ℕ) : ℂ :=
  Complex.exp (((k : ℝ) * Real.pi / (N + 1) : ℂ) * Complex.I)

/-- The canonical complex-exponential phase never vanishes.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-008`.

This concerns the phase scalar for every natural index, not nonvanishing of its sine vector. -/
theorem dirichletPhase_ne_zero (N k : ℕ) : dirichletPhase N k ≠ 0 := by
  simp [dirichletPhase]

/-- The canonical phase is a root of unity of order dividing 2 * (N + 1).

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-009`.

The displayed exponent is 2 * (N + 1), whose denominator cancellation is valid for every natural
N. No assertion of minimal order or distinctness of natural mode labels is made. -/
theorem dirichletPhase_pow_two_mul_succ_eq_one (N k : ℕ) :
    dirichletPhase N k ^ (2 * (N + 1)) = 1 := by
  rw [dirichletPhase, ← Complex.exp_nat_mul]
  rw [show ((2 * (N + 1) : ℕ) : ℂ) *
      (((k : ℝ) * Real.pi / (N + 1) : ℂ) * Complex.I) =
      (k : ℕ) * (2 * Real.pi * Complex.I) by
        push_cast
        field_simp]
  exact Complex.exp_nat_mul_two_pi_mul_I k

/-- The canonical root-of-unity phase satisfies right-wall cancellation at N + 1.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-010`.

This quantizes the endpoint without restricting the natural index to the nonzero basis range. -/
theorem dirichletPhase_satisfiesDirichletPhaseCondition (N k : ℕ) :
    SatisfiesDirichletPhaseCondition (dirichletPhase N k) (Int.ofNat (N + 1)) := by
  change dirichletPhase N k ^ ((N + 1 : ℕ) : ℤ) =
    dirichletPhase N k ^ (-((N + 1 : ℕ) : ℤ))
  rw [zpow_natCast, zpow_neg, zpow_natCast]
  apply eq_inv_of_mul_eq_one_left
  rw [← pow_two, ← pow_mul]
  simpa [Nat.mul_comm] using dirichletPhase_pow_two_mul_succ_eq_one N k

/-- Complex conjugation of the canonical unit-circle phase equals its reciprocal.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-011`.

The exact identity supplies coordinate reality of its sine-convention vector; no numerical
unit-circle approximation is involved. -/
theorem conj_dirichletPhase (N k : ℕ) :
    starRingEnd ℂ (dirichletPhase N k) = (dirichletPhase N k)⁻¹ := by
  rw [dirichletPhase, ← Complex.exp_conj, map_mul, Complex.conj_I]
  simp only [map_mul, map_div₀, map_add, map_one, map_natCast, Complex.conj_ofReal]
  rw [← Complex.exp_neg]
  congr 1
  ring_nf

/-- Every canonical phase gives the exact finite matrix action on its sine-convention vector.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-012`.

Natural indices are unrestricted. The vector may vanish or repeat and is not asserted to have
unit norm; the conclusion remains a valid matrix equation in those cases. -/
theorem negativeDirichletDifferenceMatrix_mulVec_canonicalMode
    (N k : ℕ) :
    Matrix.mulVec (negativeDirichletDifferenceMatrix N)
        (normalizedDirichletExponentialModeVector N (dirichletPhase N k)) =
      (2 - (dirichletPhase N k)⁻¹ - dirichletPhase N k) •
        normalizedDirichletExponentialModeVector N (dirichletPhase N k) := by
  exact negativeDirichletDifferenceMatrix_mulVec_normalizedDirichletExponentialModeVector
    N (dirichletPhase N k) (dirichletPhase_ne_zero N k)
      (dirichletPhase_satisfiesDirichletPhaseCondition N k)

/-- The canonical sine-convention vector is exactly the complex embedding of its real coordinates.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-013`.

Conjugation/inversion of the actual canonical phase supplies this reality statement. Its fixed
sine scaling remains distinct from the later unit-vector normalization. -/
theorem ofReal_realDirichletExponentialModeVector_dirichletPhase (N k : ℕ) :
    (fun i => (realDirichletExponentialModeVector N (dirichletPhase N k) i : ℂ)) =
      normalizedDirichletExponentialModeVector N (dirichletPhase N k) := by
  exact ofReal_realDirichletExponentialModeVector N (dirichletPhase N k)
    (conj_dirichletPhase N k)

/-- Read the real angle k times pi divided by N + 1 underlying the canonical phase.

Project Koios declaration ID: `PIAB1D-SPECTRUM-DEF-007`.

No angle bound is built into an unrestricted natural label. Positivity and the strict upper
bound pi are proved separately for the later admissible finite labels. -/
noncomputable def dirichletPhaseAngle (N k : ℕ) : ℝ :=
  (k : ℝ) * Real.pi / (N + 1)

/-- Rewrite the reciprocal-phase action scalar as the complex embedding of a real cosine value.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-014`.

The identity holds for every natural label; it is not a positive/order-sorted spectral claim. -/
theorem dirichletPhase_eigenvalue_eq_cosine (N k : ℕ) :
    2 - (dirichletPhase N k)⁻¹ - dirichletPhase N k =
      ((2 - 2 * Real.cos (dirichletPhaseAngle N k) : ℝ) : ℂ) := by
  have hphase : dirichletPhase N k =
      Complex.exp ((dirichletPhaseAngle N k : ℂ) * Complex.I) := by
    simp [dirichletPhase, dirichletPhaseAngle]
  rw [hphase, ← Complex.exp_neg]
  have hcos := Complex.two_cos (dirichletPhaseAngle N k : ℂ)
  rw [← Complex.ofReal_cos] at hcos
  rw [show Complex.exp (-((dirichletPhaseAngle N k : ℂ) * Complex.I)) =
      Complex.exp (-(dirichletPhaseAngle N k : ℂ) * Complex.I) by ring_nf]
  have hcast : ((2 - 2 * Real.cos (dirichletPhaseAngle N k) : ℝ) : ℂ) =
      (2 : ℂ) - 2 * (Real.cos (dirichletPhaseAngle N k) : ℂ) := by norm_num
  rw [hcast]
  calc
    2 - Complex.exp (-(dirichletPhaseAngle N k : ℂ) * Complex.I) -
        Complex.exp ((dirichletPhaseAngle N k : ℂ) * Complex.I) =
      2 - (Complex.exp ((dirichletPhaseAngle N k : ℂ) * Complex.I) +
        Complex.exp (-(dirichletPhaseAngle N k : ℂ) * Complex.I)) := by ring_nf
    _ = 2 - 2 * (Real.cos (dirichletPhaseAngle N k) : ℂ) := by rw [← hcos]

/-- The canonical sine-convention vector obeys the exact finite Dirichlet cosine action equation.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-015`.

This is the finite-dispersion scalar, not a continuum squared-mode energy. Unrestricted natural
labels may give zero vectors; unit normalization and a complete basis are separate results. -/
theorem negativeDirichletDifferenceMatrix_mulVec_canonicalMode_cosine
    (N k : ℕ) :
    Matrix.mulVec (negativeDirichletDifferenceMatrix N)
        (normalizedDirichletExponentialModeVector N (dirichletPhase N k)) =
      ((2 - 2 * Real.cos (dirichletPhaseAngle N k) : ℝ) : ℂ) •
        normalizedDirichletExponentialModeVector N (dirichletPhase N k) := by
  rw [← dirichletPhase_eigenvalue_eq_cosine]
  exact negativeDirichletDifferenceMatrix_mulVec_canonicalMode N k

/-- The actual signed finite Hamiltonian acts on each canonical mode by the scaled cosine value.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-016`.

Nonzero spacing is supplied and the coefficient keeps the explicit sign -kineticScale / h².
The natural mode label is unrestricted, so the action equation does not imply nonvanishing. -/
theorem map_dirichletHamiltonian_mulVec_canonicalMode_cosine
    (N k : ℕ) (h kineticScale : ℝ) (hh : h ≠ 0) :
    Matrix.mulVec ((dirichletHamiltonian N h kineticScale).map Complex.ofReal)
        (normalizedDirichletExponentialModeVector N (dirichletPhase N k)) =
      ((-kineticScale / h ^ 2 *
        (2 - 2 * Real.cos (dirichletPhaseAngle N k)) : ℝ) : ℂ) •
        normalizedDirichletExponentialModeVector N (dirichletPhase N k) := by
  rw [map_dirichletHamiltonian_eq_smul_negativeDirichletDifferenceMatrix N h kineticScale hh,
    Matrix.smul_mulVec, negativeDirichletDifferenceMatrix_mulVec_canonicalMode_cosine]
  simp only [smul_smul]
  congr 1
  norm_cast
  ring

/-- The canonical phase satisfies the root-of-unity condition for the doubled periodic cycle.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-017`.

The exponent 2 * N + 2 is the same as 2 * (N + 1); minimal period is not asserted. -/
theorem dirichletPhase_pow_doubledCycleLength_eq_one (N k : ℕ) :
    dirichletPhase N k ^ (2 * N + 2) = 1 := by
  rw [show 2 * N + 2 = 2 * (N + 1) by omega]
  exact dirichletPhase_pow_two_mul_succ_eq_one N k

/-- Restricting the doubled-cycle reciprocal-character difference recovers the finite interior mode.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-018`.

This pointwise coordinate identity needs no nonzero or quantized phase. The periodic matrix
action requires the additional phase conditions discharged in the following result. -/
theorem dirichletExponentialModeVector_eq_restrict_finitePeriodicAntisymmetricMode
    (N : ℕ) (z : ℂ) :
    dirichletExponentialModeVector N z =
      restrictDoubledCycleInterior (finitePeriodicAntisymmetricMode (2 * N) z) := by
  funext i
  simp [dirichletExponentialModeVector, finiteAntisymmetricExponentialMode,
    antisymmetricExponentialMode, restrictDoubledCycleInterior, finitePeriodicAntisymmetricMode,
    finiteExponentialMode, doubledCycleInteriorCoordinate, exponentialMode]

/-- The canonical reciprocal-character difference obeys the doubled periodic matrix action equation.

Project Koios declaration ID: `PIAB1D-SPECTRUM-THM-019`.

This is an equation before interior restriction, for a separately specified periodic operator.
It does not identify that operator with the Dirichlet matrix or assert a nonzero mode at every label. -/
theorem negativePeriodicDifferenceMatrix_mulVec_doubledDirichletMode
    (N k : ℕ) :
    Matrix.mulVec (negativePeriodicDifferenceMatrix (2 * N))
        (finitePeriodicAntisymmetricMode (2 * N) (dirichletPhase N k)) =
      (2 - (dirichletPhase N k)⁻¹ - dirichletPhase N k) •
        finitePeriodicAntisymmetricMode (2 * N) (dirichletPhase N k) := by
  apply negativePeriodicDifferenceMatrix_mulVec_finitePeriodicAntisymmetricMode
  · exact dirichletPhase_ne_zero N k
  · exact dirichletPhase_pow_doubledCycleLength_eq_one N k

end ProjectKoios.QuantumMechanics.Piab1d
