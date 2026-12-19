/-
Copyright (c) 2026 Eugene Joseph M. Ragasa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Analysis.Matrix.HermitianFunctionalCalculus

/-!
# Intertwining Hermitian matrix functional calculus

A rectangular intertwiner preserves scalar spectral evaluation between two finite Hermitian matrices.

## i. Overview

A rectangular matrix that intertwines two Hermitian matrices also intertwines the same
real spectral function of them. In the two spectral bases, the rectangular matrix can
connect equal eigenvalues but has zero entries between different eigenvalues. This
argument does not need global continuity of the scalar function on the real line.

Target: Mathlib, `Mathlib/Analysis/Matrix/HermitianFunctionalCalculus.lean`, namespace
`Matrix.IsHermitian`. The local `ProjectKoios` prefix keeps the staged result separate
from the pinned library.

## ii. Key results

- `cfc_mul_eq_mul_cfc_of_intertwine`: functional calculus respects rectangular intertwiners.

## iii. Table of contents

- A. Proof schematic

## iv. References

Mathlib `Matrix.IsHermitian.spectral_theorem` and `Matrix.IsHermitian.cfc_eq`.
The full rectangular-intertwining argument is included in
`proofs/BandGauge/Projection/BG-PROJECTION-THM-029-functional-calculus-invariance.tex`.

## A. Proof schematic

```mermaid
flowchart TD
    H[Two Hermitian spectral decompositions] --> D[Intertwining in diagonal coordinates]
    I[Rectangular intertwining identity] --> D
    D --> E[Only equal eigenvalues can have nonzero coupling]
    E --> F[Apply the same function to equal eigenvalues]
    F --> C[Intertwining after functional calculus]
```
-/

@[expose] public section

open scoped Matrix

namespace ProjectKoios.Matrix.IsHermitian

variable {m n 𝕜 : Type*} [RCLike 𝕜] [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

/--
a rectangular intertwiner of Hermitian matrices
intertwines every real spectral function of them.

No invertibility or isometry of the
intertwiner is required. The scalar function is used on two finite spectra, so a step
function is allowed.

Project Koios declaration ID: `MATH-MATRIX-HERMFC-LEM-001`.
-/
lemma cfc_mul_eq_mul_cfc_of_intertwine
    {H : Matrix m m 𝕜} {A : Matrix n n 𝕜} (hH : H.IsHermitian) (hA : A.IsHermitian)
    (T : Matrix m n 𝕜) (hT : H * T = T * A) (f : ℝ → ℝ) :
    cfc f H * T = T * cfc f A := by
  let U : Matrix m m 𝕜 := hH.eigenvectorUnitary
  let V : Matrix n n 𝕜 := hA.eigenvectorUnitary
  have hUL : Uᴴ * U = 1 := Matrix.mem_unitaryGroup_iff'.mp hH.eigenvectorUnitary.property
  have hUR : U * Uᴴ = 1 := Matrix.mem_unitaryGroup_iff.mp hH.eigenvectorUnitary.property
  have hVL : Vᴴ * V = 1 := Matrix.mem_unitaryGroup_iff'.mp hA.eigenvectorUnitary.property
  have hVR : V * Vᴴ = 1 := Matrix.mem_unitaryGroup_iff.mp hA.eigenvectorUnitary.property
  let d : m → 𝕜 := fun i => hH.eigenvalues i
  let e : n → 𝕜 := fun j => hA.eigenvalues j
  let df : m → 𝕜 := fun i => f (hH.eigenvalues i)
  let ef : n → 𝕜 := fun j => f (hA.eigenvalues j)
  let B := Uᴴ * T * V
  have hHdiag : H = U * Matrix.diagonal d * Uᴴ := hH.spectral_theorem
  have hAdiag : A = V * Matrix.diagonal e * Vᴴ := hA.spectral_theorem
  have hleft : Uᴴ * H = Matrix.diagonal d * Uᴴ := by
    rw [hHdiag, ← Matrix.mul_assoc, ← Matrix.mul_assoc, hUL, Matrix.one_mul]
  have hright : A * V = V * Matrix.diagonal e := by
    rw [hAdiag]
    simp only [Matrix.mul_assoc, hVL, Matrix.mul_one]
  have hdiag : Matrix.diagonal d * B = B * Matrix.diagonal e := calc
    _ = (Uᴴ * H) * T * V := by rw [hleft]; simp only [B, Matrix.mul_assoc]
    _ = Uᴴ * (H * T) * V := by rw [Matrix.mul_assoc Uᴴ H T]
    _ = Uᴴ * (T * A) * V := by rw [hT]
    _ = _ := by simp only [B, Matrix.mul_assoc, hright]
  have hBf : Matrix.diagonal df * B = B * Matrix.diagonal ef := by
    ext i j
    by_cases he : hH.eigenvalues i = hA.eigenvalues j
    · simp [Matrix.diagonal_mul, Matrix.mul_diagonal, df, ef, he, mul_comm]
    · have hne : d i ≠ e j := fun h => he (RCLike.ofReal_injective h)
      have hentry := congrArg (fun X : Matrix m n 𝕜 => X i j) hdiag
      simp only [Matrix.diagonal_mul, Matrix.mul_diagonal] at hentry
      have hz : (d i - e j) * B i j = 0 := by
        rw [sub_mul, mul_comm (e j), hentry, sub_self]
      have hBij := (mul_eq_zero.mp hz).resolve_left (sub_ne_zero.mpr hne)
      simp [Matrix.diagonal_mul, Matrix.mul_diagonal, hBij]
  have hb : U * B * Vᴴ = T := calc
    _ = (U * Uᴴ) * T * (V * Vᴴ) := by simp only [B, Matrix.mul_assoc]
    _ = _ := by rw [hUR, hVR, Matrix.one_mul, Matrix.mul_one]
  have hHf : cfc f H = U * Matrix.diagonal df * Uᴴ := hH.cfc_eq f
  have hAf : cfc f A = V * Matrix.diagonal ef * Vᴴ := hA.cfc_eq f
  calc
    cfc f H * T = U * (Matrix.diagonal df * B) * Vᴴ := by
      rw [hHf, ← hb]
      simp only [Matrix.mul_assoc, ← Matrix.mul_assoc Uᴴ U, hUL, Matrix.one_mul]
    _ = U * (B * Matrix.diagonal ef) * Vᴴ := by rw [hBf]
    _ = T * cfc f A := by
      rw [hAf, ← hb]
      simp only [Matrix.mul_assoc, ← Matrix.mul_assoc Vᴴ V, hVL, Matrix.one_mul]

end ProjectKoios.Matrix.IsHermitian
