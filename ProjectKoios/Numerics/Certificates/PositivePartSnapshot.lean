/-
Copyright (c) 2026 Eugene Joseph M. Ragasa.
SPDX-License-Identifier: Apache-2.0
Author: Eugene Joseph M. Ragasa
-/
module

public import ProjectKoios.Numerics.Certificates.PositivePart

/-!
# Packed spectral-clipping certificate boundary

Checked packed bytes are delivered unchanged only after the exact clipping check succeeds.

## i. Overview

This local binding extends the synthetic clipping packet to any dimension representable by its
one-byte square shape header. It consumes only immutable packed byte snapshots. It returns the
original checked output bytes, not a representative or a re-encoded repair. No foreign runtime,
pointer, arbitrary view, layout conversion or backend is introduced here.

## ii. Key results

- `Snapshot.parse`: require the declared packed layout and exact square extent.
- `Snapshot.words`: decode every matrix entry using in-bounds reads of the supplied bytes.
- `deliver_sound`: the delivered bytes are the original candidate, PSD and close to the exact clip.

## iii. Table of contents

- A. Layout and byte decoding
- B. Exact checking and delivery
- C. Proof schematic

## iv. References

- `PositivePart.lean` for FloatLib word semantics, weighted Gram and error-budget checks.
- `tests/native/positive-part/README.md` for the separate tested native boundary.

## A. Layout and byte decoding

The header is `1, n, n` (one byte each), followed by exactly `n * n` row-major entries. An entry
is a little-endian binary64 real word and then a little-endian binary64 imaginary word. The empty
matrix is allowed; alternate tags, padding, trailing bytes and conflicting dimensions are rejected.

## B. Exact checking and delivery

The auxiliary negative-part packet is a proposal, not a trusted result. Both Gram witnesses are
proposed by exact LDL and independently checked. Successful delivery does not establish how a
runtime produced the input, candidate or auxiliary snapshot, or that a consumer retained them.

## C. Proof schematic

```mermaid
flowchart TD
    bytes[Input, candidate and auxiliary snapshots]
    words[Checked fixed layout, in-bounds exact words]
    ldl[Exact rational Gram proposals]
    proof[Verified PSD and clipping error bound]
    keep[Original accepted output bytes]
    bytes --> words --> ldl --> proof
    bytes --> keep
    proof --> keep
```
-/

@[expose] public section

open scoped ComplexOrder Matrix MatrixOrder Matrix.Norms.L2Operator

namespace ProjectKoios.Numerics.Certificates.PositivePartSnapshot

open PositivePart

/-- The packet records a checked dense square layout and retains the original byte array.
The header fixes real/imaginary component order, little-endian words and row-major logical order.

Project Koios declaration ID: `NUMERICS-CLIP-SNAPSHOT-DEF-001`.
-/
structure Snapshot (n : ℕ) where
  /-- The entire immutable packet, including layout and shape. -/
  bytes : ByteArray
  /-- Header and payload have the exact required extent, without trailing bytes. -/
  extent : bytes.size = 3 + 16 * (n * n)
  /-- Layout tag and both dimensions agree with the requested shape without modular wrapping. -/
  header : bytes[0]? = some 1 ∧ (bytes[1]?).map UInt8.toNat = some n ∧
    (bytes[2]?).map UInt8.toNat = some n

/-- Check the layout and extent before exposing the packet as a typed snapshot.

Project Koios declaration ID: `NUMERICS-CLIP-SNAPSHOT-DEF-002`.
-/
def Snapshot.parse (n : ℕ) (bytes : ByteArray) : Option (Snapshot n) :=
  if h : bytes.size = 3 + 16 * (n * n) ∧ bytes[0]? = some 1 ∧
      (bytes[1]?).map UInt8.toNat = some n ∧ (bytes[2]?).map UInt8.toNat = some n then
    some ⟨bytes, h.1, h.2⟩
  else none

/-- Parsing does not normalize, copy out a different payload, or return a reconstructed matrix.

Project Koios declaration ID: `NUMERICS-CLIP-SNAPSHOT-LEM-001`.
-/
lemma Snapshot.parse_preserves_bytes {n : ℕ} {bytes : ByteArray} {s : Snapshot n}
    (h : Snapshot.parse n bytes = some s) : s.bytes = bytes := by
  unfold Snapshot.parse at h
  split at h
  · cases Option.some.inj h
    rfl
  · contradiction

/-- Assemble a real (`k = 0`) or imaginary (`k = 1`) word from eight in-bounds byte reads.

Project Koios declaration ID: `NUMERICS-CLIP-SNAPSHOT-DEF-003`.
-/
def Snapshot.word {n : ℕ} (s : Snapshot n) (i j : Fin n) (k : Fin 2) : ℕ :=
  ∑ p : Fin 8, (s.bytes[3 + 16 * (i.val * n + j.val) + 8 * k.val + p.val]'(by
    have hIndex : i.val * n + j.val < n * n := calc
      _ < i.val * n + n := Nat.add_lt_add_left j.isLt _
      _ = (i.val + 1) * n := by rw [Nat.add_mul, Nat.one_mul]
      _ ≤ n * n := Nat.mul_le_mul_right n i.isLt
    have hk := k.isLt
    have hp := p.isLt
    rw [s.extent]
    omega)).toNat * 256 ^ p.val

/-- The logical matrix of real/imaginary binary64 words in the checked packet.

Project Koios declaration ID: `NUMERICS-CLIP-SNAPSHOT-DEF-004`.
-/
def Snapshot.words {n : ℕ} (s : Snapshot n) : Matrix (Fin n) (Fin n) (ℕ × ℕ) :=
  fun i j => (s.word i j 0, s.word i j 1)

/-- Check finite words before proposing weighted Gram factors. The auxiliary Gram must reconstruct
its supplied snapshot exactly. No failure path substitutes another output or raises the budget.

Project Koios declaration ID: `NUMERICS-CLIP-SNAPSHOT-DEF-005`.
-/
def check {n : ℕ} (input output auxiliary : Snapshot n) (toleranceSq : ℚ) : Bool :=
  if validWords input.words && validWords output.words && validWords auxiliary.words then
    let B := rationalMatrix output.words
    let C := rationalMatrix auxiliary.words
    match WeightedGram.propose B, WeightedGram.propose C with
    | some positive, some negative =>
      decide (C = negative.matrix) &&
        checkWeighted input.words output.words positive negative toleranceSq
    | _, _ => false
  else false

/-- If the candidate packet parses and the exact check succeeds, return that original snapshot.

Project Koios declaration ID: `NUMERICS-CLIP-SNAPSHOT-DEF-006`.
-/
def deliver {n : ℕ} (input auxiliary : Snapshot n) (returned : ByteArray) (toleranceSq : ℚ) :
    Option (Snapshot n) :=
  match Snapshot.parse n returned with
  | some output => if check input output auxiliary toleranceSq then some output else none
  | none => none

private lemma check_sound {n : ℕ} {input output auxiliary : Snapshot n} {toleranceSq : ℚ}
    (h : check input output auxiliary toleranceSq = true) :
    (wordMatrix input.words).IsHermitian ∧ (wordMatrix output.words).PosSemidef ∧
      ProjectKoios.Matrix.frobeniusPower (wordMatrix output.words - (wordMatrix input.words)⁺) ≤
        (toleranceSq : ℝ) := by
  unfold check at h
  split at h
  · cases hp : WeightedGram.propose (rationalMatrix output.words) with
    | none => simp [hp] at h
    | some positive =>
      cases hn : WeightedGram.propose (rationalMatrix auxiliary.words) with
      | none => simp [hp, hn] at h
      | some negative =>
        simp only [hp, hn, Bool.and_eq_true] at h
        exact checkWeighted_sound h.2
  · contradiction

/-- Delivery preserves the actual returned bytes and guarantees PSD and the squared Frobenius
bound against the spectral clip of the decoded input. This is a statement about supplied byte
snapshots, not about the provenance or conformance of a foreign producer.

Project Koios declaration ID: `NUMERICS-CLIP-SNAPSHOT-THM-001`.
-/
theorem deliver_sound {n : ℕ} {input auxiliary output : Snapshot n} {returned : ByteArray}
    {toleranceSq : ℚ} (h : deliver input auxiliary returned toleranceSq = some output) :
    output.bytes = returned ∧ (wordMatrix input.words).IsHermitian ∧
      (wordMatrix output.words).PosSemidef ∧
      ProjectKoios.Matrix.frobeniusPower (wordMatrix output.words - (wordMatrix input.words)⁺) ≤
        (toleranceSq : ℝ) := by
  unfold deliver at h
  cases hp : Snapshot.parse n returned with
  | none => simp [hp] at h
  | some candidate =>
    rw [hp] at h
    by_cases hc : check input candidate auxiliary toleranceSq = true
    · simp only [hc, ite_true, Option.some.injEq] at h
      subst output
      exact ⟨Snapshot.parse_preserves_bytes hp, check_sound hc⟩
    · simp [hc] at h

end ProjectKoios.Numerics.Certificates.PositivePartSnapshot
