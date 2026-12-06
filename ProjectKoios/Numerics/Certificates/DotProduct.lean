/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import FloatLib.Floats.Formats.BinaryInterchange.Model.RealSemantics
public import FloatLib.Floats.Formats.BinaryInterchange.Format.Catalog
public import LeanCert.API.Bounds
public import Mathlib.Data.Matrix.Mul

/-!
# Checked binary64 dot-product results

A checked enclosure bounds a supplied binary64 result against the exact dot product of supplied
finite binary64 operands, without assuming a backend's reduction schedule.

## i. Overview

This is a Project Koios certificate/input binding, not a new float representation or enclosure
engine. FloatLib supplies the binary64 carrier, rational decoder, finiteness and real semantics;
LeanCert supplies the expression evaluator, bound checks and soundness; Mathlib supplies
`dotProduct`. The code intentionally remains local: it binds these external APIs to a result
acceptance contract, rather than proposing a new generic Mathlib or Physlib arithmetic carrier.

Natural-number words must be strictly below `2^64`; otherwise `Model.ofNatBits` could silently
wrap an oversized input. Every selected operand and the result must decode successfully, excluding
NaN and both infinities. Signed zeros denote the same real zero; subnormals are not discarded.

The checker constructs the actual sum-of-products expression and asks LeanCert to enclose its
signed difference from the supplied result in `[-tolerance,tolerance]`. It does not trust a claimed
dot product, error estimate, arithmetic schedule or intermediate finiteness. The fixed Dyadic
resolution `-2200` supports the retained subnormal controls; no completeness or performance result
is asserted. A correct result may be rejected if its certificate cannot be established.

The consumer is `ProjectKoios/Numerics/Blas/DotProduct.lean`, which checks a strided-view arithmetic
profile before constructing these vectors. Native FFI, memory/byte authentication, backend
identity, input representation error relative to independently prescribed real data, physical
units and all discretization/truncation errors remain outside this certificate. Kernel proofs of
`check = true`, not native evaluation or a runtime Boolean alone, justify the mathematical bound.
The complete derivation is in `proofs/Numerics/NUMERICS-DOT-CERT-LEM-004-checked-dot.tex`.

## ii. Key results

- `validWord_sound`: canonical finite words have the decoded exact real value.
- `Certificate.eval_errorExpression`: the constructed expression is the exact signed error.
- `Certificate.check_sound`: acceptance gives finite operands and the requested absolute bound.

## iii. Table of contents

- A. Binary64 decoding
- B. Certificate and expression
- C. Acceptance soundness
- D. Proof schematic

## iv. References

- FloatLib `7835e85cafd3cc9af7ebfe194fa36c51f5e7a97c`, `Model.RealSemantics` and `Format.Catalog`.
- LeanCert `9a8e32901dc4606b6cfc5769fc35a6801a5662a6`, `API.Bounds.verifyBounds`.
- Pinned Mathlib, `Data/Matrix/Mul.lean`, `dotProduct`.
These are software/API provenance, not a published roundoff theorem or a scientific validation.

## D. Proof schematic

```mermaid
flowchart TD
    words["NUMERICS-DOT-CERT-DEF-005<br/>Supplied word certificate"] --> decode["NUMERICS-DOT-CERT-LEM-001<br/>Canonical finite decoding"]
    decode --> values["NUMERICS-DOT-CERT-DEF-002/003<br/>Exact rational and real values"]
    values --> expr["NUMERICS-DOT-CERT-DEF-004/006<br/>LeanCert sum-of-products error"]
    expr --> eval["NUMERICS-DOT-CERT-LEM-002/003<br/>Exact Mathlib dot-product error"]
    expr --> check["NUMERICS-DOT-CERT-DEF-008<br/>Checked lower and upper bounds"]
    check --> sound["NUMERICS-DOT-CERT-LEM-004<br/>Absolute error at most tolerance"]
    eval --> sound
    decode --> sound
```
-/

@[expose] public section

namespace ProjectKoios.Numerics.Certificates.DotProduct

open FloatLib.Floats.Formats.BinaryInterchange
open LeanCert LeanCert.Core
open scoped BigOperators Matrix

/-! ## A. Binary64 decoding -/

/-- Check a canonical word and successful finite binary64 decoding.
Project Koios declaration ID: `NUMERICS-DOT-CERT-DEF-001`. -/
def validWord (w : Nat) : Bool :=
  decide (w < 2^64) &&
    (Model.toRat? (Model.ofNatBits w : Model FloatFormat.binary64)).isSome

/-- FloatLib's exact rational decode, defaulting to zero only outside the accepted domain.
Project Koios declaration ID: `NUMERICS-DOT-CERT-DEF-002`.
The checker must establish `validWord`; this total helper alone rejects nothing. -/
def rationalValue (w : Nat) : ℚ :=
  (Model.toRat? (Model.ofNatBits w : Model FloatFormat.binary64)).getD 0

/-- The real denotation of the existing FloatLib binary64 model.
Project Koios declaration ID: `NUMERICS-DOT-CERT-DEF-003`.
Nonfinite patterns are excluded by acceptance, not by this total semantic map. -/
noncomputable def realValue (w : Nat) : ℝ :=
  Model.toReal (Model.ofNatBits w : Model FloatFormat.binary64)

/-- Valid words are canonical, finite, and denote their exact rational decode.
Project Koios declaration ID: `NUMERICS-DOT-CERT-LEM-001`. -/
lemma validWord_sound {w : Nat} (h : validWord w = true) :
    w < 2^64 ∧ Model.isFinite (Model.ofNatBits w : Model FloatFormat.binary64) = true ∧
      realValue w = (rationalValue w : ℝ) := by
  simp only [validWord, Bool.and_eq_true, decide_eq_true_eq] at h
  refine ⟨h.1, ?_⟩
  cases hq : Model.toRat? (Model.ofNatBits w : Model FloatFormat.binary64) with
  | none => simp [hq] at h
  | some q =>
    exact ⟨Model.Algebraic.isFinite_of_toRat?_eq_some hq,
      by simpa [realValue, rationalValue, hq] using
        Model.Algebraic.toReal_of_toRat?_eq_some hq⟩

/-! ## B. Certificate and expression -/

/-- A right-associated expression sum with an explicit initial real zero.
Project Koios declaration ID: `NUMERICS-DOT-CERT-DEF-004`.
This is a reference expression for checked enclosure, not a claim about BLAS accumulation order. -/
def sumExpression (es : List Expr) : Expr := es.foldr Expr.add (.const 0)

/-- Evaluating the expression sum gives the exact real sum of its terms.
Project Koios declaration ID: `NUMERICS-DOT-CERT-LEM-002`. -/
lemma eval_sumExpression (es : List Expr) (rho : Nat → ℝ) :
    Expr.eval rho (sumExpression es) = (es.map (Expr.eval rho)).sum := by
  induction es with
  | nil => simp [sumExpression]
  | cons e es ih =>
      change Expr.eval rho e + Expr.eval rho (sumExpression es) =
        Expr.eval rho e + (es.map (Expr.eval rho)).sum
      rw [ih]

/-- Binary64 operand/result words and an explicit rational absolute-error tolerance.
Project Koios declaration ID: `NUMERICS-DOT-CERT-DEF-005`.
There is no claimed exact sum, claimed roundoff budget, or backend correctness premise. -/
structure Certificate (n : Nat) where
  /-- First vector, in its actual logical term order. -/
  x : Fin n → Nat
  /-- Second vector, in the corresponding logical term order. -/
  y : Fin n → Nat
  /-- Proposed binary64 output word. -/
  result : Nat
  /-- Requested absolute error, whose nonnegativity is checked. -/
  tolerance : ℚ

/-- The supplied result minus the actual finite sum of decoded operand products.
Project Koios declaration ID: `NUMERICS-DOT-CERT-DEF-006`. -/
def Certificate.errorExpression {n : Nat} (C : Certificate n) : Expr :=
  .add (.const (rationalValue C.result)) (.neg (sumExpression (List.ofFn fun i : Fin n =>
    .mul (.const (rationalValue (C.x i))) (.const (rationalValue (C.y i))))))

/-- A singleton dummy environment interval for the closed expression's public bound checker.
Project Koios declaration ID: `NUMERICS-DOT-CERT-DEF-007`.
No variable occurs in the expression; this interval encloses no physical parameter. -/
def zeroInterval : IntervalRat := ⟨0, 0, by decide⟩

/-- Check finite canonical operands, finite output, nonnegative tolerance and both error bounds.
Project Koios declaration ID: `NUMERICS-DOT-CERT-DEF-008`.
This reuses LeanCert's public Dyadic checker directly, without a tactic trust-mode router. -/
def Certificate.check {n : Nat} (C : Certificate n) : Bool :=
  decide (∀ i, validWord (C.x i) = true ∧ validWord (C.y i) = true) &&
    validWord C.result && decide (0 ≤ C.tolerance) &&
    API.Bounds.checkBounds C.errorExpression zeroInterval (-C.tolerance) C.tolerance
      { dyadicExponent := -2200 }

/-! ## C. Acceptance soundness -/

/-- The generated expression denotes the exact rationally decoded dot-product error.
Project Koios declaration ID: `NUMERICS-DOT-CERT-LEM-003`.
This identity needs no finiteness premise; accepted-domain identification uses `validWord_sound`. -/
lemma Certificate.eval_errorExpression {n : Nat} (C : Certificate n) (rho : Nat → ℝ) :
    Expr.eval rho C.errorExpression = (rationalValue C.result : ℝ) -
      dotProduct (fun i => (rationalValue (C.x i) : ℝ))
        (fun i => (rationalValue (C.y i) : ℝ)) := by
  simp [Certificate.errorExpression, Expr.eval, eval_sumExpression,
    List.map_ofFn, List.sum_ofFn, dotProduct, sub_eq_add_neg]

/-- Acceptance bounds the actual real dot-product error of the selected finite binary64 words.
Project Koios declaration ID: `NUMERICS-DOT-CERT-LEM-004`.
This a posteriori guarantee assumes no backend schedule or finite-intermediate execution theorem;
it does not authenticate the words as the output of a particular call. -/
lemma Certificate.check_sound {n : Nat} (C : Certificate n) (h : C.check = true) :
    (∀ i, validWord (C.x i) = true ∧ validWord (C.y i) = true) ∧
    validWord C.result = true ∧ 0 ≤ C.tolerance ∧
    |realValue C.result - dotProduct (fun i => realValue (C.x i))
      (fun i => realValue (C.y i))| ≤ (C.tolerance : ℝ) := by
  simp only [Certificate.check, Bool.and_eq_true, decide_eq_true_eq] at h
  rcases h with ⟨⟨⟨hxy, hr⟩, ht⟩, hc⟩
  refine ⟨hxy, hr, ht, ?_⟩
  have hz : (0 : ℝ) ∈ zeroInterval := by norm_num [zeroInterval, IntervalRat.mem_def]
  have hb := API.Bounds.verifyBounds hc 0 hz
  rw [C.eval_errorExpression] at hb
  rw [(validWord_sound hr).2.2]
  have hx : (fun i => realValue (C.x i)) = (fun i => (rationalValue (C.x i) : ℝ)) :=
    funext fun i => (validWord_sound (hxy i).1).2.2
  have hy : (fun i => realValue (C.y i)) = (fun i => (rationalValue (C.y i) : ℝ)) :=
    funext fun i => (validWord_sound (hxy i).2).2.2
  rw [hx, hy]
  exact abs_le.mpr (by simpa only [Rat.cast_neg] using hb)

end ProjectKoios.Numerics.Certificates.DotProduct
