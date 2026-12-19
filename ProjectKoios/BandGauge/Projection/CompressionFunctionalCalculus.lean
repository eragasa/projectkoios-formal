/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.BandGauge.Projection.CompressionEigenpairs
public import ProjectKoios.Mathematics.Analysis.Matrix.HermitianFunctionalCalculus

/-!
# Spectral functions after operator reduction

Finite spectral evaluation commutes with compression for every scalar function exactly at zero leakage.

## i. Overview

For an orthonormal frame, compressing a Hermitian operator and applying a scalar spectral
function commute for every such function exactly when the retained range is invariant. This
is a statement about the order of operations at one finite fiber. It admits a strict energy
step as well as a smooth occupation function, but does not fix the function, solve for a
chemical potential, or compute a density.

This local BandGauge application consumes the Mathlib-targeted rectangular intertwining
lemma and the existing leakage criterion. It does not introduce another matrix calculus.

## ii. Key results

- `compressOperator_cfc_of_leakage_eq_zero`: spectral evaluation commutes with invariant compression.
- `forall_compressOperator_cfc_eq_iff_leakage_eq_zero`: preserving every function detects invariance.

## iii. Table of contents

- A. Proof schematic

## iv. References

`Matrix.IsHermitian.cfc_eq`, `cfc_pow_id`, and the local compression square-defect criterion.
The complete local explanation is
`proofs/BandGauge/Projection/BG-PROJECTION-THM-029-functional-calculus-invariance.tex`.

## A. Proof schematic

```mermaid
flowchart TD
    L[Zero discarded action] --> I[Parent and retained operators intertwine]
    I --> F[Their spectral functions intertwine]
    G[Orthonormal frame Gram identity] --> C[Exact compression of every spectral function]
    F --> C
    C --> S[Square preservation is a necessary test]
    S --> L
```
-/

@[expose] public section

open scoped Matrix

namespace ProjectKoios.BandGauge.Projection

open ProjectKoios.BandGauge.Alignment

variable {Ambient Retained : Type*} [Fintype Ambient] [Fintype Retained]
  [DecidableEq Ambient] [DecidableEq Retained]

/--
a Hermitian parent and its invariant orthonormal compression
agree under any real spectral function.

This holds even for discontinuous functions of
energy because both spectra are finite.

Project Koios declaration ID: `BG-PROJECTION-LEM-021`.
-/
lemma compressOperator_cfc_of_leakage_eq_zero
    (F : ComplexFrame Ambient Retained) (H : Matrix Ambient Ambient ℂ)
    (hF : IsOrthonormalFrame F) (hH : H.IsHermitian)
    (hzero : frameCompressionLeakage F H = 0) (f : ℝ → ℝ) :
    compressOperator F (cfc f H) = cfc f (compressOperator F H) := by
  have hf := ProjectKoios.Matrix.IsHermitian.cfc_mul_eq_mul_cfc_of_intertwine
    hH (compressOperator_isHermitian F H hH) F
    ((frameCompressionLeakage_eq_zero_iff F H).1 hzero) f
  rw [compressOperator, Matrix.mul_assoc, hf, ← Matrix.mul_assoc, hF, Matrix.one_mul]

/--
compression and functional calculus commute for every real
spectral filter exactly when the parent leaves the retained range invariant.

The converse
tests the square; equality for a single occupation function need not imply invariance.

Project Koios declaration ID: `BG-PROJECTION-THM-029`.
-/
theorem forall_compressOperator_cfc_eq_iff_leakage_eq_zero
    (F : ComplexFrame Ambient Retained) (H : Matrix Ambient Ambient ℂ)
    (hF : IsOrthonormalFrame F) (hH : H.IsHermitian) :
    (∀ f : ℝ → ℝ, compressOperator F (cfc f H) = cfc f (compressOperator F H)) ↔
      frameCompressionLeakage F H = 0 := by
  constructor
  · intro h
    have hs := h (· ^ 2)
    rw [cfc_pow_id H 2 hH.isSelfAdjoint,
      cfc_pow_id (compressOperator F H) 2 (compressOperator_isHermitian F H hH).isSelfAdjoint,
      pow_two, pow_two] at hs
    exact (compressOperator_sq_eq_sq_iff_leakage_eq_zero F H hF hH).1 hs
  · exact fun hzero f => compressOperator_cfc_of_leakage_eq_zero F H hF hH hzero f

end ProjectKoios.BandGauge.Projection
