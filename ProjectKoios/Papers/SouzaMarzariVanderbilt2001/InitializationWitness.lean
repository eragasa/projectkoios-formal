/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Mathematics.Analysis.Matrix.Normed
public import ProjectKoios.Mathematics.Analysis.Matrix.PosDef
public import ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Initialization

/-!
# Residual bounds for projected-trial initialization

Bound error to the trial-selected frame with exact reconstruction and square residuals.

## i. Overview

A candidate can be compared with the initial frame of equation (23) without evaluating the
inverse square root in the error metric. Supply a square root of the projected Gram matrix along
with a strictly positive scalar floor. This identifies the root used in equation (23) and makes
its right action bounded below. If the supplied root is only approximate, the square residual
controls its difference from the exact root, with full projected rank then a separate premise.
Both are exact-matrix consequences of the source construction, not estimates attributed to the
source authors.

## ii. Key results

- `lowdinInitialFrame_residual_bound`: the scaled squared difference from the exact initial frame
  is bounded by the squared reconstruction residual.
- `lowdinInitialFrame_residual_bound_of_approximate_root`: an additional square residual
  permits a nonexact root when the projected overlap is positive definite.

## iii. Table of contents

- A. Witness scope
- B. Proof schematic

## iv. References

- Souza, Marzari and Vanderbilt, *Maximally Localized Wannier Functions for Entangled Energy
  Bands*, Phys. Rev. B **65**, 035109, arXiv `cond-mat/0108084v1`, Section III.D,
  equations (22)--(23), printed/PDF p. 5.
- `Initialization.lean` for exact projected Gram data and reconstruction.

## A. Witness scope

With an exact root, a strictly positive floor implies full projected rank. With an approximate
root, positive definiteness of the projected overlap is required separately; a small residual
alone does not replace it. Neither bound requires the candidate to be orthonormal or contained
in the window. No byte encoding, numerical acceptance, or runtime provenance is covered.

## B. Proof schematic

```mermaid
flowchart TD
    outer[Exact outer-frame Gram identity]
    outer --> reconstruct
    outer --> approx
    floor[Strictly positive floor on supplied root]
    square[Exact square equals projected Gram]
    pd[Root and projected Gram are positive definite]
    exact[Root is the positive CFC square root]
    reconstruct[Exact initial frame reconstructs projected trials]
    gram[Squared floor on the root's row Gram]
    lower[Right-action Frobenius bound on frame error]
    residual[SMV2001-INITIALIZATION-THM-001: residual bounds frame error]
    floor --> pd --> exact --> reconstruct --> residual
    square --> pd
    square --> exact
    floor --> gram --> lower --> residual
    rank[Positive definite projected Gram independently supplied]
    diff[Sylvester identity for the root difference]
    approx[SMV2001-INITIALIZATION-THM-002: both residuals bound frame error]
    rank --> diff --> approx
    rank --> approx
    floor --> diff
    lower --> approx
```
-/

@[expose] public section

open scoped Matrix ComplexOrder MatrixOrder Matrix.Norms.Frobenius
open Matrix

namespace ProjectKoios.Papers.SouzaMarzariVanderbilt2001

open ProjectKoios.BandGauge.Alignment (IsOrthonormalFrame)
open ProjectKoios.Matrix (frobenius_norm_mul_of_conjTranspose_mul_eq_one
  mul_frobenius_norm_le_sylvester mul_frobenius_norm_sq_le_of_posSemidef
  posDef_of_posSemidef_sub_smul_one posSemidef_mul_self_sub_sq_smul_one)

/-- An exact positive square-root witness of the projected overlap turns the reconstruction
residual into an error bound for the specific Löwdin initial frame of equation (23). The outer
frame has exact Gram identity; the root has strictly positive floor `ρ`, which forces full
projected rank. Both squares are of the Frobenius norm, and the candidate is in the same coordinates
and column order as the projected trials. This is a reader-derived consequence, not an estimate
printed in the source or a claim about floating-point square roots.
Project Koios declaration ID: `SMV2001-INITIALIZATION-THM-001`. -/
theorem lowdinInitialFrame_residual_bound {Ambient Outer Trial : Type*}
    [Fintype Ambient] [Fintype Outer] [Fintype Trial] [DecidableEq Outer] [DecidableEq Trial]
    {B : Matrix Ambient Outer ℂ} {T candidate : Matrix Ambient Trial ℂ} {R : Matrix Trial Trial ℂ}
    {ρ : ℝ} (hB : IsOrthonormalFrame B) (hρ : 0 < ρ)
    (hR : (R - ρ • (1 : Matrix Trial Trial ℂ)).PosSemidef)
    (hRS : R * R = projectedTrialOverlap B T) :
    ρ ^ 2 * ‖candidate - lowdinInitialFrame B T‖ ^ 2 ≤
      ‖candidate * R - projectedTrialFrame B T‖ ^ 2 := by
  have hpd := posDef_of_posSemidef_sub_smul_one hρ hR
  have hfloor := posSemidef_mul_self_sub_sq_smul_one hρ.le hR
  have hS : (projectedTrialOverlap B T).PosDef :=
    posDef_of_posSemidef_sub_smul_one (sq_pos_of_pos hρ) (hRS ▸ hfloor)
  have hroot : CFC.sqrt (projectedTrialOverlap B T) = R :=
    hRS ▸ CFC.sqrt_mul_self R hpd.posSemidef.nonneg
  have hframe : lowdinInitialFrame B T * R = projectedTrialFrame B T := by
    rw [← hroot]
    exact lowdinInitialFrame_mul_sqrt_overlap B T hB hS
  have hgram : (R * Rᴴ - ρ ^ 2 • (1 : Matrix Trial Trial ℂ)).PosSemidef := by
    simpa only [hpd.isHermitian.eq] using hfloor
  simpa only [Matrix.sub_mul, hframe] using
    mul_frobenius_norm_sq_le_of_posSemidef (candidate - lowdinInitialFrame B T) hgram

/-- For the specific Löwdin initial frame of equation (23), a positive-floor approximate root
bounds frame error using both the reconstruction residual and the square residual. Unlike the
exact-root bound, this requires a separate positive-definite overlap premise. The residuals are
exact Frobenius norms of supplied matrices in common coordinates and trial column order; no
commutation of the approximate and exact roots, rounding model, or runtime checker is assumed.
Project Koios declaration ID: `SMV2001-INITIALIZATION-THM-002`. -/
theorem lowdinInitialFrame_residual_bound_of_approximate_root {Ambient Outer Trial : Type*}
    [Fintype Ambient] [Fintype Outer] [Fintype Trial] [DecidableEq Outer] [DecidableEq Trial]
    {B : Matrix Ambient Outer ℂ} {T candidate : Matrix Ambient Trial ℂ} {R : Matrix Trial Trial ℂ}
    {ρ : ℝ} (hB : IsOrthonormalFrame B) (hS : (projectedTrialOverlap B T).PosDef)
    (hρ : 0 < ρ) (hR : (R - ρ • (1 : Matrix Trial Trial ℂ)).PosSemidef) :
    ρ ^ 2 * ‖candidate - lowdinInitialFrame B T‖ ≤
      ρ * ‖candidate * R - projectedTrialFrame B T‖ + ‖R * R - projectedTrialOverlap B T‖ := by
  let S := projectedTrialOverlap B T
  let A := CFC.sqrt S
  let F₀ := lowdinInitialFrame B T
  let E := candidate - F₀
  let D := R - A
  have hA : A.PosSemidef := Matrix.nonneg_iff_posSemidef.mp (CFC.sqrt_nonneg S)
  have hAsq : A * A = S := CFC.sqrt_mul_sqrt_self S hS.posSemidef.nonneg
  have hSylvester : R * D + D * A = R * R - S := by
    simp only [D, Matrix.mul_sub, Matrix.sub_mul, hAsq]
    abel
  have hrootBound : ρ * ‖D‖ ≤ ‖R * R - S‖ := by
    rw [← hSylvester]
    exact mul_frobenius_norm_le_sylvester hR hA D
  have hframe : F₀ * A = projectedTrialFrame B T := lowdinInitialFrame_mul_sqrt_overlap B T hB hS
  have hnorm : ‖F₀ * D‖ = ‖D‖ :=
    frobenius_norm_mul_of_conjTranspose_mul_eq_one (lowdinInitialFrame_isOrthonormal B T hB hS) D
  have hresidual : E * R = (candidate * R - projectedTrialFrame B T) - F₀ * D := by
    simp only [E, D, Matrix.mul_sub, Matrix.sub_mul, hframe]
    abel
  have htri : ‖E * R‖ ≤ ‖candidate * R - projectedTrialFrame B T‖ + ‖D‖ := by
    rw [hresidual, ← hnorm]
    exact norm_sub_le _ _
  have hp := posDef_of_posSemidef_sub_smul_one hρ hR
  have hfloor : (R * Rᴴ - ρ ^ 2 • (1 : Matrix Trial Trial ℂ)).PosSemidef := by
    simpa only [hp.isHermitian.eq] using posSemidef_mul_self_sub_sq_smul_one hρ.le hR
  have haction : ρ * ‖E‖ ≤ ‖E * R‖ := by
    apply (sq_le_sq₀ (mul_nonneg hρ.le (norm_nonneg _)) (norm_nonneg _)).mp
    rw [mul_pow]
    exact mul_frobenius_norm_sq_le_of_posSemidef E hfloor
  calc
    ρ ^ 2 * ‖E‖ = ρ * (ρ * ‖E‖) := by rw [pow_two, mul_assoc]
    _ ≤ ρ * (‖candidate * R - projectedTrialFrame B T‖ + ‖D‖) :=
      mul_le_mul_of_nonneg_left (haction.trans htri) hρ.le
    _ = ρ * ‖candidate * R - projectedTrialFrame B T‖ + ρ * ‖D‖ := mul_add _ _ _
    _ ≤ ρ * ‖candidate * R - projectedTrialFrame B T‖ + ‖R * R - S‖ :=
      add_le_add (le_refl _) hrootBound

end ProjectKoios.Papers.SouzaMarzariVanderbilt2001
