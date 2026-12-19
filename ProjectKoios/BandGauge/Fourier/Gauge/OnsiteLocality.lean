/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.BandGauge.Fourier.Gauge.TruncationCounterexample

/-!
# Onsite locality under pointwise unitary conjugation

The exact onsite tail detects whether a gauge varies across the stabilizer of a constant parent.

## i. Overview

This BandGauge module combines finite matrix Parseval and Mathlib's unitary algebra. The zero-mode
truncation of a finite matrix field retains its momentum average. Its omitted Frobenius power is
its mean squared deviation from that average. For a constant parent matrix, a pointwise gauge
creates positive omitted power precisely when some relative gauge fails to commute with the
parent. No Hermiticity premise is needed for this equivalence. The existing character mixers
remain explicit witnesses, not prerequisites. The conclusion concerns only the zero-mode mask
on a complete finite mesh, not an arbitrary support, runtime array, or continuum decay. Ownership stays in the local
BandGauge consumer of its established finite transform, not a new generic matrix or state carrier.

## ii. Key results

- `omittedMatrixFrobeniusPower_zeroMode_eq_meanSquareDeviation`: a finite variance identity.
- `omittedZeroModePower_pointwiseUnitaryConjugation_pos_iff`: the relative commutation criterion.

## iii. Table of contents

- A. Proof schematic

## iv. References

- The criterion is a local consequence of finite Parseval and unitary cancellation, not a
  transcription of a Wannier or tight-binding result.
- Human-readable companion: `BG-FOURIER-GAUGE-THM-031-onsite-relative-gauge.tex`.

## A. Proof schematic

```mermaid
flowchart TD
    zero["Trivial Fourier mode is the momentum average"] --> variance["Omitted power is mean squared deviation"]
    parseval["Finite matrix Parseval"] --> variance
    variance --> constancy["Zero deviation iff the field is constant"]
    rel["Cancel unitary factors at k and k₀"] --> commute["Equal conjugates iff relative gauge commutes"]
    constancy --> criterion["Positive onsite tail iff some relative gauge fails to commute"]
    commute --> criterion
```
-/

@[expose] public section

open scoped BigOperators Matrix

namespace ProjectKoios.BandGauge.Fourier.Gauge

open Fintype
open ProjectKoios.BandGauge.Fourier.FiniteAbelian

variable {G m n : Type*} [AddCommGroup G] [Fintype G] [DecidableEq G]
  [Fintype m] [Fintype n]

/-- The omitted power outside the trivial character is the uniformly averaged squared Frobenius
deviation from the momentum mean. Matrix entries themselves are not dimension-normalized. The same
complete finite mesh is used on both sides; there is no off-mesh extension.

Project Koios declaration ID: `BG-FOURIER-GAUGE-THM-030`. -/
theorem omittedMatrixFrobeniusPower_zeroMode_eq_meanSquareDeviation
    (field : G → Matrix m n ℂ) :
    omittedMatrixFrobeniusPower (finiteFourierCoefficient field) {0} =
      finiteMatrixFrobeniusPower (fun k => field k - finiteFourierCoefficient field 0) /
        (card G : ℝ) := by
  have hcard : (card G : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hfield : finiteFourierTruncationResidual {0} (finiteFourierCoefficient field) =
      fun k => field k - finiteFourierCoefficient field 0 := by
    funext k
    rw [finiteFourierTruncationResidual, finiteFourierReconstruction_coefficients]
    change field k - zeroModeFourierTruncation field k = _
    rw [zeroModeFourierTruncation_eq_coefficient]
  rw [eq_div_iff hcard, ← hfield, finiteMatrixFrobeniusTruncationResidual_parseval, mul_comm]

omit [AddCommGroup G] [DecidableEq G] in
private lemma finiteMatrixFrobeniusPower_eq_zero_iff (field : G → Matrix m n ℂ) :
    finiteMatrixFrobeniusPower field = 0 ↔ ∀ k, field k = 0 := by
  constructor
  · intro h k
    unfold finiteMatrixFrobeniusPower at h
    have hk := (Finset.sum_eq_zero_iff_of_nonneg
      (fun k _ => Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
        sq_nonneg ‖field k i j‖)).mp h k (Finset.mem_univ k)
    ext i j
    have hi := (Finset.sum_eq_zero_iff_of_nonneg
      (fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg ‖field k i j‖)).mp hk i
      (Finset.mem_univ i)
    have hj := (Finset.sum_eq_zero_iff_of_nonneg
      (fun j _ => sq_nonneg ‖field k i j‖)).mp hi j (Finset.mem_univ j)
    simpa only [pow_eq_zero_iff (by decide : 2 ≠ 0), norm_eq_zero, Matrix.zero_apply] using hj
  · intro h
    simp [finiteMatrixFrobeniusPower, h]

/-- The onsite mask has zero omitted power exactly when the field equals its value at a supplied
mesh point everywhere. No Hermiticity or eigenbasis choice is required, and rectangular fields are
allowed.

Project Koios declaration ID: `BG-FOURIER-GAUGE-LEM-020`. -/
lemma omittedMatrixFrobeniusPower_zeroMode_eq_zero_iff
    (field : G → Matrix m n ℂ) (base : G) :
    omittedMatrixFrobeniusPower (finiteFourierCoefficient field) {0} = 0 ↔
      ∀ k, field k = field base := by
  have hcard : (card G : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [omittedMatrixFrobeniusPower_zeroMode_eq_meanSquareDeviation,
    div_eq_iff hcard, zero_mul, finiteMatrixFrobeniusPower_eq_zero_iff]
  simp only [sub_eq_zero]
  constructor
  · intro h k
    exact (h k).trans (h base).symm
  · intro h k
    have hconst : field = fun _ => field base := funext h
    have hμ : finiteFourierCoefficient field 0 = field base := by
      have hc : (card G : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
      rw [hconst]
      simp only [finiteFourierCoefficient, AddChar.zero_apply, map_one, one_smul,
        Finset.sum_const, Finset.card_univ]
      rw [← Nat.cast_smul_eq_nsmul ℂ, smul_smul, inv_mul_cancel₀ hc, one_smul]
    rw [hμ]
    exact h k

section Unitary

variable [DecidableEq m]

omit [AddCommGroup G] [Fintype G] [DecidableEq G] in
/-- Two unitary representations of one parent coincide exactly when their relative gauge in the
parent coordinates commutes with it. The order is `U(k) * U(base)ᴴ` for the right action `A ↦ Uᴴ A U`.
This algebraic equivalence needs neither Fourier structure nor a Hermitian parent.

Project Koios declaration ID: `BG-FOURIER-GAUGE-LEM-021`. -/
lemma pointwiseUnitaryConjugation_constant_eq_iff_commute
    (gauge : G → Matrix.unitaryGroup m ℂ) (parent : Matrix m m ℂ) (base k : G) :
    pointwiseUnitaryConjugation gauge (fun _ => parent) k =
        pointwiseUnitaryConjugation gauge (fun _ => parent) base ↔
      Commute ((gauge k : Matrix m m ℂ) * (gauge base : Matrix m m ℂ)ᴴ) parent := by
  let U : Matrix m m ℂ := gauge k
  let V : Matrix m m ℂ := gauge base
  have hU : U * Uᴴ = 1 := by
    simpa only [U, Matrix.star_eq_conjTranspose] using
      Matrix.mem_unitaryGroup_iff.mp (gauge k).property
  have hU' : Uᴴ * U = 1 := by
    simpa only [U, Matrix.star_eq_conjTranspose] using
      Matrix.mem_unitaryGroup_iff'.mp (gauge k).property
  have hV : V * Vᴴ = 1 := by
    simpa only [V, Matrix.star_eq_conjTranspose] using
      Matrix.mem_unitaryGroup_iff.mp (gauge base).property
  have hV' : Vᴴ * V = 1 := by
    simpa only [V, Matrix.star_eq_conjTranspose] using
      Matrix.mem_unitaryGroup_iff'.mp (gauge base).property
  change Uᴴ * parent * U = Vᴴ * parent * V ↔ Commute (U * Vᴴ) parent
  constructor
  · intro h
    change (U * Vᴴ) * parent = parent * (U * Vᴴ)
    calc
      (U * Vᴴ) * parent = U * (Vᴴ * parent * V) * Vᴴ := by
        simp [mul_assoc, hV]
      _ = U * (Uᴴ * parent * U) * Vᴴ := by rw [h]
      _ = parent * (U * Vᴴ) := by simp [← mul_assoc, hU]
  · intro h
    calc
      Uᴴ * parent * U = Uᴴ * (parent * (U * Vᴴ)) * V := by
        simp [mul_assoc, hV']
      _ = Uᴴ * ((U * Vᴴ) * parent) * V := by rw [h.eq]
      _ = Vᴴ * parent * V := by simp [← mul_assoc, hU']

/-- A pointwise unitary gauge on a constant parent creates positive onsite-tail power exactly
when some relative gauge fails to commute with the parent. Gauge variation alone is insufficient:
variation inside a degenerate block can leave the operator constant. The reference point is
arbitrary; this is not a higher-cutoff, ordered-band or physical-distance criterion.

Project Koios declaration ID: `BG-FOURIER-GAUGE-THM-031`. -/
theorem omittedZeroModePower_pointwiseUnitaryConjugation_pos_iff
    (gauge : G → Matrix.unitaryGroup m ℂ) (parent : Matrix m m ℂ) (base : G) :
    0 < omittedMatrixFrobeniusPower
        (finiteFourierCoefficient (pointwiseUnitaryConjugation gauge (fun _ => parent))) {0} ↔
      ∃ k : G,
        ¬ Commute ((gauge k : Matrix m m ℂ) * (gauge base : Matrix m m ℂ)ᴴ) parent := by
  let field := pointwiseUnitaryConjugation gauge (fun _ => parent)
  change 0 < omittedMatrixFrobeniusPower (finiteFourierCoefficient field) {0} ↔ _
  have hnonneg : 0 ≤ omittedMatrixFrobeniusPower (finiteFourierCoefficient field) {0} := by
    unfold omittedMatrixFrobeniusPower
    exact Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ =>
      Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hzero : omittedMatrixFrobeniusPower (finiteFourierCoefficient field) {0} = 0 ↔
      ∀ k : G, Commute ((gauge k : Matrix m m ℂ) * (gauge base : Matrix m m ℂ)ᴴ) parent := by
    rw [omittedMatrixFrobeniusPower_zeroMode_eq_zero_iff field base]
    exact forall_congr' (fun k =>
      pointwiseUnitaryConjugation_constant_eq_iff_commute gauge parent base k)
  rw [lt_iff_le_and_ne, and_iff_right hnonneg, ne_comm]
  change ¬(omittedMatrixFrobeniusPower (finiteFourierCoefficient field) {0} = 0) ↔ _
  rw [hzero, not_forall]

end Unitary

end ProjectKoios.BandGauge.Fourier.Gauge
