/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.Matrix.Order
public import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.UnitaryProcrustes

/-!
# A residual bound for the positive spectral part

Exact residual and complementarity bounds control distance to spectral clipping.

## i. Overview

The error to the positive part can be bounded using only a proposed positive part and a
nonnegative witness. This stages a result for `Mathlib/Analysis/Matrix/Order.lean` in `Matrix`;
its numerical certificate consumer is `ProjectKoios/Numerics/Certificates/PositivePart.lean`.
It controls the distance to spectral clipping, not just to some operator-norm minimizer.

## ii. Key results

- `frobeniusPower_sub_posPart_le`: residual and complementarity control squared Frobenius error.

## iii. Table of contents

- A. Error bound
- B. Proof schematic

## iv. References

- Pinned Mathlib, `Analysis/Matrix/Order.lean` and
  `Analysis/SpecialFunctions/ContinuousFunctionalCalculus/PosPart/Basic.lean`.
- `UnitaryProcrustes.lean` for trace polarization and the exact squared Frobenius convention.

## A. Error bound

Use the C⋆-algebra positive part as the reference and squared Frobenius power to measure the
error. The matrices are square complex matrices on the same finite index type.

## B. Proof schematic

```mermaid
flowchart TD
    parts[Orthogonal positive and negative spectral parts]
    expand[Frobenius polarization of the signed residual]
    trace[Nonnegative trace of products of PSD matrices]
    bound[Squared distance to the positive part]
    parts --> expand --> bound
    trace --> bound
```
-/

@[expose] public section

open scoped ComplexOrder MatrixOrder Matrix.Norms.L2Operator

namespace ProjectKoios.Matrix

open _root_.Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

private lemma trace_mul_re_nonneg {B C : Matrix n n ℂ}
    (hB : B.PosSemidef) (hC : C.PosSemidef) : 0 ≤ (trace (B * C)).re := by
  obtain ⟨D, hD⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hB.nonneg
  rw [hD, star_eq_conjTranspose, mul_assoc, trace_mul_comm]
  exact (RCLike.nonneg_iff.mp (hC.mul_mul_conjTranspose_same D).trace_nonneg).1

/--
For a Hermitian input, a PSD candidate and a PSD witness bound the squared Frobenius error to
spectral clipping by their squared signed residual plus twice their real trace pairing. Neither
exact complementarity nor an exact decomposition of the input is required.

Project Koios declaration ID: `MATH-MATRIX-PSD-THM-002`.
-/
theorem frobeniusPower_sub_posPart_le {A B C : Matrix n n ℂ} (hA : A.IsHermitian)
    (hB : B.PosSemidef) (hC : C.PosSemidef) :
    frobeniusPower (B - A⁺) ≤ frobeniusPower (B - A - C) + 2 * (trace (B * C)).re := by
  have hp := nonneg_iff_posSemidef.mp (CFC.posPart_nonneg A)
  have hn := nonneg_iff_posSemidef.mp (CFC.negPart_nonneg A)
  have hsub : B - A - C = (B - A⁺) - (C - A⁻) := calc
    _ = B - (A⁺ - A⁻) - C := by rw [CFC.posPart_sub_negPart A hA]
    _ = _ := by abel
  have htrace : (trace ((B - A⁺)ᴴ * (C - A⁻))).re =
      (trace (B * C)).re - (trace (A⁺ * C)).re - (trace (B * A⁻)).re := by
    rw [conjTranspose_sub, hB.isHermitian.eq, hp.isHermitian.eq]
    simp only [Matrix.sub_mul, Matrix.mul_sub, CFC.posPart_mul_negPart, sub_zero,
      trace_sub, Complex.sub_re]
  have hnorm : 0 ≤ frobeniusPower (C - A⁻) := by
    rw [frobeniusPower_eq_sum]
    positivity
  rw [hsub, frobeniusPower_sub (B - A⁺) (C - A⁻), htrace]
  linarith [trace_mul_re_nonneg hB hn, trace_mul_re_nonneg hp hC]

end ProjectKoios.Matrix
