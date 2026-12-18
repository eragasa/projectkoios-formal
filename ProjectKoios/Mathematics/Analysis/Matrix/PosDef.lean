/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.RCLike.Basic
public import Mathlib.LinearAlgebra.Matrix.PosDef

/-!
# Positive scalar floors for matrices

Derive strict positivity and squared floors from scalar identity shifts.

## i. Overview

A lower bound by a scalar multiple of the identity gives positive definiteness at a positive
scalar and a squared lower bound under squaring at a nonnegative scalar. The inequalities are
expressed as positive semidefinite shifted matrices. Intended Mathlib home:
`Mathlib/Analysis/Matrix/PosDef.lean`, namespace `Matrix`.

## ii. Key results

- `posDef_of_posSemidef_sub_smul_one`: a positive floor implies positive definiteness.
- `posSemidef_mul_self_sub_sq_smul_one`: a nonnegative floor squares with the matrix.

## iii. Table of contents

- A. Scalar floors
- B. Proof schematic

## iv. References

- Mathlib's `Matrix.posDef_diagonal_iff`, `Matrix.PosDef.posSemidef_add`, and
  `Matrix.posSemidef_conjTranspose_mul_self` at the pinned revision.

## A. Scalar floors

The scalar is real and acts on matrices over an `RCLike` field. No eigenbasis or invertibility is
needed for the square bound.

## B. Proof schematic

```mermaid
flowchart TD
    floor[Positive semidefinite shifted matrix]
    diagonal[Strictly positive scalar diagonal]
    posdef[MATH-MATRIX-POSDEF-LEM-001: positive definiteness]
    expansion[Square of the shift plus nonnegative scalar times the shift]
    squared[MATH-MATRIX-POSDEF-LEM-002: squared floor]
    floor --> posdef
    diagonal --> posdef
    floor --> expansion --> squared
```
-/

@[expose] public section

open scoped Matrix ComplexOrder
open Matrix

namespace ProjectKoios.Matrix

variable {𝕜 : Type*} [RCLike 𝕜]

/-- A positive scalar floor upgrades semidefiniteness of the shifted matrix to positive
definiteness of the original matrix. The scalar identity contributes a positive quadratic form
in every nonzero direction.
Project Koios declaration ID: `MATH-MATRIX-POSDEF-LEM-001`. -/
lemma posDef_of_posSemidef_sub_smul_one {n : Type*} [DecidableEq n]
    {S : Matrix n n 𝕜} {q : ℝ} (hq : 0 < q)
    (hS : (S - q • (1 : Matrix n n 𝕜)).PosSemidef) : S.PosDef := by
  have hp : (q • (1 : Matrix n n 𝕜)).PosDef := by
    have hscalar : q • (1 : Matrix n n 𝕜) = (q : 𝕜) • (1 : Matrix n n 𝕜) := by
      ext i j
      simp only [Matrix.smul_apply, RCLike.real_smul_eq_coe_mul, smul_eq_mul]
    rw [hscalar, Matrix.smul_one_eq_diagonal, Matrix.posDef_diagonal_iff]
    exact fun _ => RCLike.pos_iff.mpr ⟨by simpa using hq, by simp⟩
  simpa only [sub_add_cancel] using Matrix.PosDef.posSemidef_add hS hp

/-- Squaring a matrix with a nonnegative scalar floor preserves the corresponding squared floor.
This uses only a scalar identity shift, not monotonicity of the square on arbitrary matrices.
Project Koios declaration ID: `MATH-MATRIX-POSDEF-LEM-002`. -/
lemma posSemidef_mul_self_sub_sq_smul_one {n : Type*} [Fintype n] [DecidableEq n]
    {R : Matrix n n 𝕜} {ρ : ℝ} (hρ : 0 ≤ ρ)
    (hR : (R - ρ • (1 : Matrix n n 𝕜)).PosSemidef) :
    (R * R - ρ ^ 2 • (1 : Matrix n n 𝕜)).PosSemidef := by
  let Q := R - ρ • (1 : Matrix n n 𝕜)
  have hp : Q.PosSemidef := hR
  have hQsq : (Q * Q).PosSemidef := by
    simpa only [hp.isHermitian.eq] using Matrix.posSemidef_conjTranspose_mul_self Q
  have hlin : ((2 * ρ) • Q).PosSemidef := hp.smul (mul_nonneg zero_le_two hρ)
  have hid : R * R - ρ ^ 2 • (1 : Matrix n n 𝕜) = Q * Q + (2 * ρ) • Q := calc
    _ = (Q + ρ • 1) * (Q + ρ • 1) - ρ ^ 2 • 1 := by simp [Q]
    _ = _ := by
      simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
        Matrix.one_mul, Matrix.mul_one, smul_add, smul_smul, pow_two, add_smul, two_mul]
      abel
  rw [hid]
  exact hQsq.add hlin

end ProjectKoios.Matrix
