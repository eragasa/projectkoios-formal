/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.LinearAlgebra.Matrix.ConjTranspose
public import ProjectKoios.Numerics.Certificates.DotProduct

/-!
# Logical complex binary64 matrix words

Relate finite logical word pairs to exact rational and complex matrix semantics.

## i. Overview

A logical complex entry is a pair of binary64 words in real, imaginary order. Exact rational
component decoding reuses the scalar FloatLib adapter. The rational complex algebra embeds into
`ℂ` without changing adjoints or the denotation of a valid word pair. The clipping checker's
private interpretation lemmas specialize this shared helper; both use the same native
`QuadraticAlgebra ℚ (-1) 0` carrier rather than separate complex arithmetic models.

## ii. Key results

- `ofRowMajor`: reject a mismatched extent before constructing a logical matrix.
- `map_decode_eq_denote`: finite canonical words have the same rational and complex denotation.

## iii. Table of contents

- A. Logical boundary
- B. Proof schematic

## iv. References

- `DotProduct.lean` for FloatLib's pinned scalar word semantics.
- Mathlib `QuadraticAlgebra.lift` for the algebra interpretation.

## A. Logical boundary

The optional adapter consumes an array of word pairs already in row-major order. It does not
interpret bytes, strides, native buffers, or producer identity. Word validity is a separate check.

## B. Proof schematic

```mermaid
flowchart TD
    array[Exact supplied array extent] --> logical[Logical real-imaginary word matrix]
    logical --> rat[Finite FloatLib rational decode]
    logical --> denotation[Componentwise FloatLib real denotation]
    rat --> same[Exact rational arithmetic agrees with complex semantics]
    denotation --> same
```
-/

@[expose] public section

open scoped Matrix
open Matrix

namespace ProjectKoios.Numerics.Certificates.ComplexBinary64

/-- Logical rectangular matrix words, with real component first and imaginary component second.
Project Koios declaration ID: `NUMERICS-COMPLEX64-DEF-001`. -/
abbrev Words (m n : ℕ) := Matrix (Fin m) (Fin n) (ℕ × ℕ)

/-- Exact rational real and imaginary coefficients with imaginary unit squared equal to `-1`.
Project Koios declaration ID: `NUMERICS-COMPLEX64-DEF-002`. -/
abbrev Exact := QuadraticAlgebra ℚ (-1) 0

/-- Read row-major pairs only at the expected rectangular extent, without padding or default reads.
Project Koios declaration ID: `NUMERICS-COMPLEX64-DEF-003`. -/
def ofRowMajor (m n : ℕ) (pairs : Array (ℕ × ℕ)) : Option (Words m n) :=
  if h : pairs.size = m * n then
    some fun i j => pairs[i.val * n + j.val]'(by
      rw [h]
      have hi : i.val + 1 ≤ m := i.isLt
      calc
        i.val * n + j.val < i.val * n + n := Nat.add_lt_add_left j.isLt _
        _ = (i.val + 1) * n := by rw [Nat.add_mul, Nat.one_mul]
        _ ≤ m * n := Nat.mul_le_mul_right n hi)
  else none

/-- Check both scalar words of every logical entry for canonical finite FloatLib encoding.
Project Koios declaration ID: `NUMERICS-COMPLEX64-DEF-004`. -/
def valid {m n : ℕ} (W : Words m n) : Bool :=
  decide (∀ i j, DotProduct.validWord (W i j).1 = true ∧ DotProduct.validWord (W i j).2 = true)

/-- Compute the rational complex decoder. No interpretation of its default for invalid words is
licensed by this total definition alone.
Project Koios declaration ID: `NUMERICS-COMPLEX64-DEF-005`. -/
def decode {m n : ℕ} (W : Words m n) : Matrix (Fin m) (Fin n) Exact :=
  fun i j => ⟨DotProduct.rationalValue (W i j).1, DotProduct.rationalValue (W i j).2⟩

/-- The semantics of the supplied words according to FloatLib, componentwise and in the supplied
logical coordinate order. This is not a statement about a producer's memory layout.
Project Koios declaration ID: `NUMERICS-COMPLEX64-DEF-006`. -/
noncomputable def denote {m n : ℕ} (W : Words m n) : Matrix (Fin m) (Fin n) ℂ :=
  fun i j => ⟨DotProduct.realValue (W i j).1, DotProduct.realValue (W i j).2⟩

/-- Interpret the rational complex algebra in `ℂ` using Mathlib's complex imaginary unit.
Project Koios declaration ID: `NUMERICS-COMPLEX64-DEF-007`. -/
noncomputable def embed : Exact →+* ℂ :=
  (QuadraticAlgebra.lift (R := ℚ) (a := -1) (b := 0) (A := ℂ)
    ⟨Complex.I, by rw [Complex.I_mul_I]; norm_num [Algebra.smul_def]⟩).toRingHom

/-- The algebra map preserves the two rational components in complex coordinates.
Project Koios declaration ID: `NUMERICS-COMPLEX64-LEM-001`. -/
lemma embed_apply (z : Exact) : embed z = ⟨(z.re : ℝ), (z.im : ℝ)⟩ := by
  change (QuadraticAlgebra.lift _) z = _
  rw [QuadraticAlgebra.lift_apply_apply]
  apply Complex.ext <;> simp [Algebra.smul_def, Complex.mul_re, Complex.mul_im]

/-- Rational adjoints denote the complex adjoints, not mere transposes.
Project Koios declaration ID: `NUMERICS-COMPLEX64-LEM-002`. -/
lemma map_adjoint {m n : Type*} (X : Matrix m n Exact) :
    Xᴴ.map embed = (X.map embed)ᴴ := by
  ext i j
  change embed (star (X j i)) = star (embed (X j i))
  rw [embed_apply, embed_apply]
  apply Complex.ext <;> simp [QuadraticAlgebra.re_star, QuadraticAlgebra.im_star]

/-- Valid logical words denote exactly the complex embedding of their rational decode.
Project Koios declaration ID: `NUMERICS-COMPLEX64-LEM-003`. -/
lemma map_decode_eq_denote {m n : ℕ} {W : Words m n} (hW : valid W = true) :
    (decode W).map embed = denote W := by
  simp only [valid, decide_eq_true_eq] at hW
  ext i j
  change embed (decode W i j) = denote W i j
  rw [embed_apply]
  exact Complex.ext (DotProduct.validWord_sound (hW i j).1).2.2.symm
    (DotProduct.validWord_sound (hW i j).2).2.2.symm

end ProjectKoios.Numerics.Certificates.ComplexBinary64
