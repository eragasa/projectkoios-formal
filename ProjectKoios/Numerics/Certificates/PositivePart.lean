/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import ProjectKoios.Mathematics.Analysis.Matrix.PositivePartError
public import ProjectKoios.Numerics.Certificates.DotProduct

/-!
# A word-level certificate for spectral clipping

Exact word and Gram checks certify the proposed output's clipping-error budget.

## i. Overview

A proposed complex binary64 output is accepted only if an exact check bounds its squared
Frobenius error from the input's positive spectral part. This is a local certificate binding,
not a new Mathlib carrier or a proof of an eigensolver. It reuses FloatLib's binary64 semantics
through `DotProduct` and uses the native rational quadratic algebra for complex arithmetic.

## ii. Key results

- `Certificate.check`: validate the words, Hermitian input, Gram witnesses and error budget.
- `Certificate.check_sound`: acceptance proves PSD and closeness of the decoded output to clipping.
- `WeightedGram.propose` and `checkWeighted_sound`: exact LDL witness proposals with independent
  Gram and budget checks. A proposal may fail; the original unweighted certificate is unchanged.

## iii. Table of contents

- A. Word semantics and acceptance
- B. Soundness
- C. Proof schematic
- D. Rational weighted Gram witnesses

## iv. References

- `DotProduct.lean` for canonical finite word decoding; `PositivePartError.lean` for the
  squared Frobenius residual bound.

## A. Word semantics and acceptance

Pairs are in real/imaginary order. Both components must be finite canonical binary64 words.
Exact Gram equalities certify the candidate and an auxiliary nonnegative negative-part witness.
The Gram factors may be rectangular and rational; checking them does not assume they were
produced by a trustworthy solver. A valid result lacking these witnesses may be rejected.
No native FFI, ABI, memory layout, buffer authentication or producer is furnished here.

## B. Soundness

The meaning of acceptance is on the supplied words, not on independently prescribed real data
or an unbound foreign buffer. The tolerance is a squared Frobenius error budget. In particular,
an optimal operator-norm repair not close to clipping is not the target of this certificate.

## C. Proof schematic

```mermaid
flowchart TD
    dec[Finite real and imaginary words] --> id[Exact decoded complex matrices]
    gram[Exact rational Gram equalities] --> psd[PSD candidate and auxiliary witness]
    calc[Exact rational residual and trace pairing] --> cast[Same budget in complex semantics]
    id --> cast
    ldl[Optional exact LDL proposal] --> gram
    psd --> bound[Error bound against spectral positive part]
    cast --> bound
```
-/

@[expose] public section

open scoped ComplexOrder Matrix MatrixOrder Matrix.Norms.L2Operator

namespace ProjectKoios.Numerics.Certificates.PositivePart

open ProjectKoios.Matrix (frobeniusPower frobeniusPower_sub_posPart_le)

/-- Rational real and imaginary coefficients with multiplication satisfying `i² = -1`.

Project Koios declaration ID: `NUMERICS-CLIP-CERT-DEF-001`.
-/
abbrev RationalComplex := QuadraticAlgebra ℚ (-1) 0

/-- Interpret logical complex binary64 words using FloatLib's real semantics componentwise.
This total map does not establish that the words are finite; acceptance separately checks them.

Project Koios declaration ID: `NUMERICS-CLIP-CERT-DEF-002`.
-/
noncomputable def wordMatrix {n : ℕ} (W : Matrix (Fin n) (Fin n) (ℕ × ℕ)) :
    Matrix (Fin n) (Fin n) ℂ :=
  fun i j => ⟨DotProduct.realValue (W i j).1, DotProduct.realValue (W i j).2⟩

/-- Input/output words, Gram witnesses for the candidate and auxiliary negative part, and a squared
Frobenius budget. The witnesses and budget are untrusted; only the input and output are word data.

Project Koios declaration ID: `NUMERICS-CLIP-CERT-DEF-003`.
-/
structure Certificate (n : ℕ) where
  /-- Original matrix words in logical row/column order. -/
  input : Matrix (Fin n) (Fin n) (ℕ × ℕ)
  /-- Candidate output words in the same logical order. -/
  output : Matrix (Fin n) (Fin n) (ℕ × ℕ)
  /-- Number of rows in the candidate's Gram witness. -/
  positiveRows : ℕ
  /-- Rational factor whose Gram matrix must equal the decoded candidate exactly. -/
  positiveFactor : Matrix (Fin positiveRows) (Fin n) RationalComplex
  /-- Number of rows in the auxiliary negative-part factor. -/
  negativeRows : ℕ
  /-- Rational factor defining a PSD witness for the negative part, not an asserted eigensystem. -/
  negativeFactor : Matrix (Fin negativeRows) (Fin n) RationalComplex
  /-- Allowed squared Frobenius error against the exact positive part. -/
  toleranceSq : ℚ

/-- Compute the rational complex decoding. Only `validWords` licenses interpreting it as finite
binary64 data; the total decoder's default outside that domain is not an accepted value.

Project Koios declaration ID: `NUMERICS-CLIP-CERT-DEF-005`.
-/
def rationalMatrix {n : ℕ} (W : Matrix (Fin n) (Fin n) (ℕ × ℕ)) :
    Matrix (Fin n) (Fin n) RationalComplex :=
  fun i j => ⟨DotProduct.rationalValue (W i j).1, DotProduct.rationalValue (W i j).2⟩

/-- Check that the real and imaginary words of every logical entry are canonical and finite.

Project Koios declaration ID: `NUMERICS-CLIP-CERT-DEF-006`.
-/
def validWords {n : ℕ} (W : Matrix (Fin n) (Fin n) (ℕ × ℕ)) : Bool :=
  decide (∀ i j, DotProduct.validWord (W i j).1 = true ∧ DotProduct.validWord (W i j).2 = true)

/-- The exact rational residual and trace-pairing budget, a clipping error bound when the input is
Hermitian and the candidate and negative-part witness are PSD.

Project Koios declaration ID: `NUMERICS-CLIP-CERT-DEF-007`.
-/
def budget {n : ℕ} (A B C : Matrix (Fin n) (Fin n) RationalComplex) : ℚ :=
  (Matrix.trace ((B - A - C)ᴴ * (B - A - C))).re + 2 * (Matrix.trace (B * C)).re

/-- Check the supplied words and witnesses in exact rational arithmetic. Acceptance is sufficient,
not complete: it requires the actual candidate to have an exact supplied Gram factorization.

Project Koios declaration ID: `NUMERICS-CLIP-CERT-DEF-004`.
-/
def Certificate.check {n : ℕ} (cert : Certificate n) : Bool :=
  let A := rationalMatrix cert.input
  let B := rationalMatrix cert.output
  let C := cert.negativeFactorᴴ * cert.negativeFactor
  decide (validWords cert.input = true ∧ validWords cert.output = true ∧ Aᴴ = A ∧
    B = cert.positiveFactorᴴ * cert.positiveFactor ∧
    0 ≤ cert.toleranceSq ∧ budget A B C ≤ cert.toleranceSq)

private noncomputable def toComplex : RationalComplex →+* ℂ :=
  (QuadraticAlgebra.lift (R := ℚ) (a := -1) (b := 0) (A := ℂ)
    ⟨Complex.I, by rw [Complex.I_mul_I]; norm_num [Algebra.smul_def]⟩).toRingHom

private lemma toComplex_apply (z : RationalComplex) :
    toComplex z = ⟨(z.re : ℝ), (z.im : ℝ)⟩ := by
  change (QuadraticAlgebra.lift _) z = _
  rw [QuadraticAlgebra.lift_apply_apply]
  apply Complex.ext <;> simp [Algebra.smul_def, Complex.mul_re, Complex.mul_im]

private lemma map_conjTranspose {m n : Type*} (X : Matrix m n RationalComplex) :
    Xᴴ.map toComplex = (X.map toComplex)ᴴ := by
  ext i j
  change toComplex (star (X j i)) = star (toComplex (X j i))
  rw [toComplex_apply, toComplex_apply]
  apply Complex.ext <;> simp [QuadraticAlgebra.re_star, QuadraticAlgebra.im_star]

private lemma map_gram {m n : Type*} [Fintype m] (X : Matrix m n RationalComplex) :
    (Xᴴ * X).map toComplex = (X.map toComplex)ᴴ * X.map toComplex := by
  rw [Matrix.map_mul, map_conjTranspose]

private lemma map_sub_matrix {m n : Type*} (X Y : Matrix m n RationalComplex) :
    (X - Y).map toComplex = X.map toComplex - Y.map toComplex :=
  Matrix.map_sub toComplex (map_sub toComplex) X Y

private lemma trace_map_re {n : ℕ} (X : Matrix (Fin n) (Fin n) RationalComplex) :
    (Matrix.trace (X.map toComplex)).re = ((Matrix.trace X).re : ℝ) := by
  change (∑ i, toComplex (X i i)).re = _
  rw [← map_sum toComplex, toComplex_apply]
  rfl

private lemma budget_correct {n : ℕ} (A B C : Matrix (Fin n) (Fin n) RationalComplex) :
    (budget A B C : ℝ) = frobeniusPower (B.map toComplex - A.map toComplex - C.map toComplex) +
      2 * (Matrix.trace (B.map toComplex * C.map toComplex)).re := by
  simp only [budget, Rat.cast_add, Rat.cast_mul, Rat.cast_ofNat, ← trace_map_re]
  rw [Matrix.map_mul (L := B) (M := C), map_gram, map_sub_matrix, map_sub_matrix]

private lemma map_rationalMatrix {n : ℕ} {W : Matrix (Fin n) (Fin n) (ℕ × ℕ)}
    (hW : validWords W = true) : (rationalMatrix W).map toComplex = wordMatrix W := by
  simp only [validWords, decide_eq_true_eq] at hW
  ext i j
  change toComplex (rationalMatrix W i j) = wordMatrix W i j
  rw [toComplex_apply]
  exact Complex.ext (DotProduct.validWord_sound (hW i j).1).2.2.symm
    (DotProduct.validWord_sound (hW i j).2).2.2.symm

/-- Acceptance proves that the original decoded input is Hermitian and that the actual decoded
candidate is PSD and within the supplied squared Frobenius error of spectral clipping. No property
of an unbound memory buffer or a foreign eigensolver follows from this declaration.

Project Koios declaration ID: `NUMERICS-CLIP-CERT-THM-001`.
-/
theorem Certificate.check_sound {n : ℕ} {cert : Certificate n} (h : cert.check = true) :
    (wordMatrix cert.input).IsHermitian ∧ (wordMatrix cert.output).PosSemidef ∧
      frobeniusPower (wordMatrix cert.output - (wordMatrix cert.input)⁺) ≤
        (cert.toleranceSq : ℝ) := by
  simp only [Certificate.check, decide_eq_true_eq] at h
  obtain ⟨hInput, hOutput, hHermitian, hGram, _, hBudget⟩ := h
  have hA : (wordMatrix cert.input).IsHermitian := by
    rw [← map_rationalMatrix hInput]
    change ((rationalMatrix cert.input).map toComplex)ᴴ = _
    rw [← map_conjTranspose, hHermitian]
  have hB : (wordMatrix cert.output).PosSemidef := by
    rw [← map_rationalMatrix hOutput, hGram, map_gram]
    exact Matrix.posSemidef_conjTranspose_mul_self _
  have hC : ((cert.negativeFactorᴴ * cert.negativeFactor).map toComplex).PosSemidef := by
    rw [map_gram]
    exact Matrix.posSemidef_conjTranspose_mul_self _
  have hReal := Rat.cast_le (K := ℝ).2 hBudget
  rw [budget_correct, map_rationalMatrix hInput, map_rationalMatrix hOutput] at hReal
  exact ⟨hA, hB, (frobeniusPower_sub_posPart_le hA hB hC).trans hReal⟩

/-! ## D. Rational weighted Gram witnesses -/

/-- A rational Gram presentation with real rational weights. Nonnegativity is a checked condition,
not a promise by the generator. Exact rational weights avoid extracting pivot square roots.

Project Koios declaration ID: `NUMERICS-CLIP-CERT-DEF-008`.
-/
structure WeightedGram (n : ℕ) where
  /-- The rows of the proposed Gram factor. -/
  rows : Matrix (Fin n) (Fin n) RationalComplex
  /-- One rational weight for each row. -/
  weights : Fin n → ℚ

/-- The exact matrix presented by the weighted Gram data, before checking the signs.

Project Koios declaration ID: `NUMERICS-CLIP-CERT-DEF-009`.
-/
def WeightedGram.matrix {n : ℕ} (w : WeightedGram n) : Matrix (Fin n) (Fin n) RationalComplex :=
  w.rowsᴴ * Matrix.diagonal (fun i => ⟨w.weights i, 0⟩) * w.rows

/-- Propose a weighted Gram factorization by unpivoted exact rational LDL elimination. A zero pivot
is skipped only if the active row is zero. No completeness or resource bound is used for soundness:
any proposal must still pass exact reconstruction and positivity checks.

Project Koios declaration ID: `NUMERICS-CLIP-CERT-DEF-010`.
-/
def WeightedGram.propose {n : ℕ} (M : Matrix (Fin n) (Fin n) RationalComplex) :
    Option (WeightedGram n) := do
  if Mᴴ ≠ M then failure
  let mut active : Vector (Vector RationalComplex n) n := .ofFn fun i => .ofFn fun j => M i j
  let mut rows : Vector (Vector RationalComplex n) n := .replicate n (.replicate n 0)
  let mut weights : Vector ℚ n := .replicate n 0
  for k in List.finRange n do
    let pivot := (active[k])[k]
    let d := pivot.re
    if pivot.im ≠ 0 ∨ d < 0 then failure
    if d = 0 then
      if ∃ j : Fin n, k < j ∧ (active[k])[j] ≠ 0 then failure
    else
      let row : Vector RationalComplex n := .ofFn fun j =>
        if k ≤ j then ⟨(active[k])[j].re / d, (active[k])[j].im / d⟩ else 0
      let old := active
      active := .ofFn fun i => .ofFn fun j =>
        if k < i ∧ k < j then (old[i])[j] - star (row[i]) * ⟨d, 0⟩ * row[j]
        else (old[i])[j]
      rows := rows.set k row
      weights := weights.set k d
  return ⟨fun i j => (rows[i])[j], fun i => weights[i]⟩

/-- Check exact reconstruction of the actual decoded output by a nonnegative weighted Gram, plus a
second nonnegative weighted Gram for the auxiliary witness and the squared clipping-error budget.

Project Koios declaration ID: `NUMERICS-CLIP-CERT-DEF-011`.
-/
def checkWeighted {n : ℕ} (input output : Matrix (Fin n) (Fin n) (ℕ × ℕ))
    (positive negative : WeightedGram n) (toleranceSq : ℚ) : Bool :=
  let A := rationalMatrix input
  let B := rationalMatrix output
  decide (validWords input = true ∧ validWords output = true ∧ Aᴴ = A ∧ B = positive.matrix ∧
    (∀ i, 0 ≤ positive.weights i) ∧ (∀ i, 0 ≤ negative.weights i) ∧
    0 ≤ toleranceSq ∧ budget A B negative.matrix ≤ toleranceSq)

private lemma weightedGram_posSemidef {n : ℕ} {w : WeightedGram n}
    (h : ∀ i, 0 ≤ w.weights i) : (w.matrix.map toComplex).PosSemidef := by
  let D : Matrix (Fin n) (Fin n) RationalComplex :=
    Matrix.diagonal fun i => ⟨w.weights i, 0⟩
  have hd : (D.map toComplex).PosSemidef := by
    have he : D.map toComplex = Matrix.diagonal (fun i => ((w.weights i : ℝ) : ℂ)) := by
      ext i j
      by_cases hij : i = j
      · subst j
        rw [Matrix.map_apply, show D i i = ⟨w.weights i, 0⟩ by simp [D],
          Matrix.diagonal_apply_eq, toComplex_apply]
        exact Complex.ext rfl (by simp)
      · simp [D, Matrix.diagonal_apply_ne _ hij]
    rw [he, Matrix.posSemidef_diagonal_iff]
    exact fun i => RCLike.nonneg_iff.mpr ⟨Rat.cast_nonneg.mpr (h i), by simp⟩
  change ((w.rowsᴴ * D * w.rows).map toComplex).PosSemidef
  rw [Matrix.map_mul, Matrix.map_mul, map_conjTranspose]
  exact hd.conjTranspose_mul_mul_same _

/-- Acceptance checks the exact decoded input and output and guarantees PSD and squared Frobenius
closeness to the same spectral positive part as `Certificate.check_sound`. It does not depend on
how any weighted Gram data were obtained, or on a foreign solver promise.

Project Koios declaration ID: `NUMERICS-CLIP-CERT-THM-002`.
-/
theorem checkWeighted_sound {n : ℕ} {input output : Matrix (Fin n) (Fin n) (ℕ × ℕ)}
    {positive negative : WeightedGram n} {toleranceSq : ℚ}
    (h : checkWeighted input output positive negative toleranceSq = true) :
    (wordMatrix input).IsHermitian ∧ (wordMatrix output).PosSemidef ∧
      frobeniusPower (wordMatrix output - (wordMatrix input)⁺) ≤ (toleranceSq : ℝ) := by
  simp only [checkWeighted, decide_eq_true_eq] at h
  obtain ⟨hInput, hOutput, hHermitian, hGram, hPositive, hNegative, _, hBudget⟩ := h
  have hA : (wordMatrix input).IsHermitian := by
    rw [← map_rationalMatrix hInput]
    change ((rationalMatrix input).map toComplex)ᴴ = _
    rw [← map_conjTranspose, hHermitian]
  have hB : (wordMatrix output).PosSemidef := by
    rw [← map_rationalMatrix hOutput, hGram]
    exact weightedGram_posSemidef hPositive
  have hReal := Rat.cast_le (K := ℝ).2 hBudget
  rw [budget_correct, map_rationalMatrix hInput, map_rationalMatrix hOutput] at hReal
  exact ⟨hA, hB, (frobeniusPower_sub_posPart_le hA hB
    (weightedGram_posSemidef hNegative)).trans hReal⟩

end ProjectKoios.Numerics.Certificates.PositivePart
