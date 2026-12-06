/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Numerics.Certificates.DotProduct
public import Mathlib.Data.List.GetD

/-!
# Checked strided dot-product word requests

A concrete word-level request checks a 32-bit-C-integer/64-bit-index arithmetic profile and then
certifies the selected binary64 dot-product result.

## i. Overview

This is the non-Audit consumer of the reusable checked dot-product certificate. Parameter order,
zero-based offsets and strides measured in elements follow the vendored LeanBLAS `ddot` signature.
Both views share one element count. Packed buffers contain canonical 64-bit words; padding may be
nonfinite because only selected operands participate, but every selected operand and the result
must be finite. No source parser or new numerical runtime is introduced.

The arithmetic profile checks signed 32-bit C-integer limits for count/positive strides, 64-bit
bounds for offsets and packed byte extents, and the last selected index. Empty views permit an
offset at most one past the logical buffer and still require a positive representable stride.
Natural-number arithmetic does not wrap. `spanBounds_index` proves every selected index lies
within the supplied word list; `Request.selectedWords_eq` proves that accepted extraction never
uses `List.getD`'s default value.

These are necessary arithmetic guards for the stated profile, not detection of the running ABI
or a proof of actual C memory safety. Buffer byte order/authentication, capacity/allocation,
alignment, ownership/aliasing, pointer validity, logical/native representation and runtime/backend
identity must be qualified before calls can be enabled. This module imports no vendored FFI and
never calls or links OpenBLAS. The result bound describes supplied words, not an authenticated
runtime call or independently prescribed physical vector. Physical/discretization/weight and
truncation errors remain separate.

The construction is a local Koios interface/certificate binding, not a generic Mathlib or Physlib
carrier. It reuses the existing FloatLib binary64 semantics, LeanCert checker and Mathlib dot
product through `Numerics.Certificates.DotProduct`. Complete proofs are in
`proofs/Numerics/NUMERICS-DOT-CERT-LEM-004-checked-dot.tex`.

## ii. Key results

- `spanBounds_index`: the checked last-index bound covers every selected term.
- `Request.check_bounds`: acceptance includes both view arithmetic predicates.
- `Request.selectedWords_eq`: accepted extraction reads actual supplied words, never defaults.
- `Request.check_sound`: acceptance supplies the absolute error bound for the selected views.

## iii. Table of contents

- A. Arithmetic profile
- B. Word request and checker
- C. Checked extraction and error bound
- D. Proof schematic

## iv. References

- LeanBLAS `926cd897a7d2f403d6a0e2c5600adcf573e22b42`, `FFI/CBLASLevelOneFloat64.lean`, `ddot`,
  and `c/levelone.c`; immutable selection in `vendor/upstream.json`.
- `NUMERICS-DOT-CERT-LEM-004`, which retains the actual FloatLib/LeanCert/Mathlib API assumptions.
The arithmetic profile is local and explicit; no host ABI or BLAS-conformance theorem is inferred.

## D. Proof schematic

```mermaid
flowchart TD
    request["NUMERICS-BLAS-DOT-DEF-003<br/>Packed words and strided views"] --> guard["NUMERICS-BLAS-DOT-DEF-001/002<br/>C-int32 / index64 arithmetic"]
    guard --> all["NUMERICS-BLAS-DOT-LEM-001/002<br/>Every selected index is in bounds"]
    all --> extract["NUMERICS-BLAS-DOT-LEM-003<br/>Actual entries, never default zeros"]
    request --> certificate["NUMERICS-BLAS-DOT-DEF-004/005<br/>Finite decoding and checked expression"]
    certificate --> bound["NUMERICS-BLAS-DOT-LEM-004<br/>Exact selected-view error bound"]
    guard --> bound
    extract --> bound
```
-/

@[expose] public section

namespace ProjectKoios.Numerics.Blas.DotProduct

open ProjectKoios.Numerics.Certificates.DotProduct
open scoped Matrix

/-! ## A. Arithmetic profile -/

/-- Necessary index/extent conditions for a positive-stride C-int32/index64 view.
Project Koios declaration ID: `NUMERICS-BLAS-DOT-DEF-001`.
`slots` counts binary64 elements, not bytes. Actual memory/ABI correspondence is not asserted. -/
abbrev spanBounds (slots n off stride : Nat) : Prop :=
  n ≤ 2^31-1 ∧ off ≤ 2^64-1 ∧ 0 < stride ∧ stride ≤ 2^31-1 ∧
    slots * 8 ≤ 2^64-1 ∧
    (if n = 0 then off ≤ slots else off + (n-1)*stride < slots)

/-- Executable exact-natural-number arithmetic guard for one strided view.
Project Koios declaration ID: `NUMERICS-BLAS-DOT-DEF-002`. -/
def boundsCheck (slots n off stride : Nat) : Bool := decide (spanBounds slots n off stride)

/-- The last-index guard bounds every actual selected index, including arbitrary positive stride.
Project Koios declaration ID: `NUMERICS-BLAS-DOT-LEM-001`.
When `n=0`, the universal statement has no index; no nonexistent first element is read. -/
lemma spanBounds_index {slots n off stride : Nat} (h : spanBounds slots n off stride)
    (i : Fin n) : off + i.val * stride < slots := by
  have hn : n ≠ 0 := Nat.ne_of_gt (Nat.zero_lt_of_lt i.isLt)
  have hlast : off + (n-1)*stride < slots := by
    simpa [hn] using h.2.2.2.2.2
  have hi : i.val ≤ n-1 := Nat.le_sub_one_of_lt i.isLt
  exact lt_of_le_of_lt (Nat.add_le_add_left (Nat.mul_le_mul_right stride hi) off) hlast

/-! ## B. Word request and checker -/

/-- Supplied packed-word data and a shared-count, positive-stride dot-product request.
Project Koios declaration ID: `NUMERICS-BLAS-DOT-DEF-003`.
These are exact input data, not asserted native buffer contents or an authenticated execution log. -/
structure Request where
  /-- First packed binary64 word buffer, with element-zero at the first logical address. -/
  x : List Nat
  /-- Second packed binary64 word buffer. -/
  y : List Nat
  /-- Shared number of selected terms. -/
  count : Nat
  /-- First-buffer element offset. -/
  offsetX : Nat
  /-- First-buffer stride in elements, checked positive. -/
  strideX : Nat
  /-- Second-buffer element offset. -/
  offsetY : Nat
  /-- Second-buffer stride in elements, checked positive. -/
  strideY : Nat
  /-- Proposed binary64 dot-product output word. -/
  result : Nat
  /-- Requested rational absolute-error tolerance. -/
  tolerance : ℚ

/-- Select the requested logical vectors for the existing certificate, with no arithmetic on Float.
Project Koios declaration ID: `NUMERICS-BLAS-DOT-DEF-004`.
Extraction is total, but acceptance separately proves that default values are never selected. -/
def Request.certificate (R : Request) : Certificate R.count :=
  ⟨(fun i => R.x.getD (R.offsetX + i.val * R.strideX) 0),
   (fun i => R.y.getD (R.offsetY + i.val * R.strideY) 0), R.result, R.tolerance⟩

/-- Check view arithmetic, all buffer-word widths, and the selected result certificate.
Project Koios declaration ID: `NUMERICS-BLAS-DOT-DEF-005`.
Unused canonical padding may be NaN/Inf; selected words and output must pass finite decoding.
No native operation is evaluated. -/
def Request.check (R : Request) : Bool :=
  boundsCheck R.x.length R.count R.offsetX R.strideX &&
  boundsCheck R.y.length R.count R.offsetY R.strideY &&
  R.x.all (fun w => decide (w < 2^64)) &&
  R.y.all (fun w => decide (w < 2^64)) && R.certificate.check

/-! ## C. Checked extraction and error bound -/

/-- Accepted requests satisfy both exact arithmetic-view predicates.
Project Koios declaration ID: `NUMERICS-BLAS-DOT-LEM-002`. -/
lemma Request.check_bounds (R : Request) (h : R.check = true) :
    spanBounds R.x.length R.count R.offsetX R.strideX ∧
      spanBounds R.y.length R.count R.offsetY R.strideY := by
  simp only [Request.check, Bool.and_eq_true] at h
  exact ⟨of_decide_eq_true h.1.1.1.1, of_decide_eq_true h.1.1.1.2⟩

/-- Every selected certificate word is an actual in-bounds entry of the supplied buffer.
Project Koios declaration ID: `NUMERICS-BLAS-DOT-LEM-003`.
This prevents malformed views from gaining a false zero operand via default-valued extraction. -/
lemma Request.selectedWords_eq (R : Request) (h : R.check = true) (i : Fin R.count) :
    R.certificate.x i =
      R.x[R.offsetX + i.val * R.strideX]'(spanBounds_index (R.check_bounds h).1 i) ∧
    R.certificate.y i =
      R.y[R.offsetY + i.val * R.strideY]'(spanBounds_index (R.check_bounds h).2 i) := by
  exact ⟨List.getD_eq_getElem R.x 0 (spanBounds_index (R.check_bounds h).1 i),
    List.getD_eq_getElem R.y 0 (spanBounds_index (R.check_bounds h).2 i)⟩

/-- Acceptance bounds the exact selected-view dot-product error without trusting BLAS execution.
Project Koios declaration ID: `NUMERICS-BLAS-DOT-LEM-004`.
Together with `check_bounds`, `selectedWords_eq` and the core `Certificate.check_sound`, this also
supplies actual in-bounds finite operands, finite output and a nonnegative tolerance. It does not
bind word data to native memory, authenticate an output call or enable FFI execution. -/
lemma Request.check_sound (R : Request) (h : R.check = true) :
    |realValue R.result - dotProduct
      (fun i : Fin R.count => realValue (R.x.getD (R.offsetX + i.val * R.strideX) 0))
      (fun i : Fin R.count => realValue (R.y.getD (R.offsetY + i.val * R.strideY) 0))| ≤
        (R.tolerance : ℝ) := by
  simp only [Request.check, Bool.and_eq_true] at h
  exact (R.certificate.check_sound h.2).2.2.2

end ProjectKoios.Numerics.Blas.DotProduct
