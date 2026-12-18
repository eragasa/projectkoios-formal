import ProjectKoios.Numerics.Certificates.PositivePartSnapshot

/-! Pure packet decoding and acceptance for the synthetic 2×2 native clipping pilot.
The fixed packet is three header bytes (`1, 2, 2`) followed by four row-major entries.
An entry is a little-endian binary64 real word followed by a little-endian imaginary word.
Tag `1` means exactly this layout; no alternate tag, padding or stride is inferred.
-/

open ProjectKoios.Numerics.Certificates.PositivePart
open scoped ComplexOrder Matrix MatrixOrder Matrix.Norms.L2Operator

namespace ClipPilot

structure Snapshot where
  bytes : ByteArray
  extent : bytes.size = 67
  header : bytes[0]? = some 1 ∧ bytes[1]? = some 2 ∧ bytes[2]? = some 2

def parse (bytes : ByteArray) : Option Snapshot :=
  if h : bytes.size = 67 ∧ bytes[0]? = some 1 ∧ bytes[1]? = some 2 ∧ bytes[2]? = some 2 then
    some ⟨bytes, h.1, h.2⟩
  else none

theorem parse_preserves_bytes {bytes : ByteArray} {s : Snapshot} (h : parse bytes = some s) :
    s.bytes = bytes := by
  unfold parse at h
  split at h
  · cases Option.some.inj h
    rfl
  · contradiction

/-- All eight reads are in bounds by the checked extent; no default byte can enter a word. -/
def word (s : Snapshot) (i j k : Fin 2) : ℕ :=
  ∑ p : Fin 8, (s.bytes[3 + 16 * (2 * i.val + j.val) + 8 * k.val + p.val]'(by
    have hi := i.isLt
    have hj := j.isLt
    have hk := k.isLt
    have hp := p.isLt
    rw [s.extent]
    omega)).toNat * 256 ^ p.val

def words (s : Snapshot) : Matrix (Fin 2) (Fin 2) (ℕ × ℕ) :=
  fun i j => (word s i j 0, word s i j 1)

structure Witness where
  positiveFactor : Matrix (Fin 2) (Fin 2) RationalComplex
  negativeFactor : Matrix (Fin 2) (Fin 2) RationalComplex
  toleranceSq : ℚ := 0

def certificate (input output : Snapshot) (w : Witness) : Certificate 2 where
  input := words input
  output := words output
  positiveRows := 2
  positiveFactor := w.positiveFactor
  negativeRows := 2
  negativeFactor := w.negativeFactor
  toleranceSq := w.toleranceSq

/-- The only successful result is the original parsed output snapshot, not reconstructed bytes. -/
def verify (input : Snapshot) (returned : ByteArray) (w : Witness) : Option Snapshot :=
  match parse returned with
  | none => none
  | some output => if (certificate input output w).check then some output else none

theorem verify_sound {input : Snapshot} {returned : ByteArray} {w : Witness} {output : Snapshot}
    (h : verify input returned w = some output) :
    output.bytes = returned ∧ (wordMatrix (words input)).IsHermitian ∧
      (wordMatrix (words output)).PosSemidef ∧ ProjectKoios.Matrix.frobeniusPower
        (wordMatrix (words output) - (wordMatrix (words input))⁺) ≤ (w.toleranceSq : ℝ) := by
  unfold verify at h
  cases hp : parse returned with
  | none => simp [hp] at h
  | some s =>
    rw [hp] at h
    by_cases hcheck : (certificate input s w).check = true
    · simp only [hcheck, ite_true, Option.some.injEq] at h
      subst output
      exact ⟨parse_preserves_bytes hp, Certificate.check_sound (cert := certificate input s w)
        hcheck⟩
    · simp [hcheck] at h

/-- Serialization helper for synthetic inputs only. The decoder never calls this function. -/
def fixture (entries : List (ℕ × ℕ)) : ByteArray :=
  ⟨#[1, 2, 2] ++ ((entries.flatMap fun (re, im) =>
    [re, im].flatMap fun w => (List.range 8).map fun p => UInt8.ofNat (w / 256 ^ p)).toArray)⟩

def diagonalInput : ByteArray :=
  fixture [(0xc010000000000000, 0), (0, 0), (0, 0), (0x4010000000000000, 0)]

def diagonalWitness : Witness where
  positiveFactor := !![0, ⟨2, 0⟩; 0, 0]
  negativeFactor := !![⟨2, 0⟩, 0; 0, 0]

def coupledInput : ByteArray :=
  fixture [(0, 0), (0, 0x4010000000000000), (0, 0xc010000000000000), (0, 0)]

def coupledWitness : Witness where
  positiveFactor := !![⟨1, 0⟩, ⟨0, 1⟩; ⟨1, 0⟩, ⟨0, 1⟩]
  negativeFactor := !![⟨1, 0⟩, ⟨0, -1⟩; ⟨1, 0⟩, ⟨0, -1⟩]

/-- A fixture-specific witness for the observed coupled result with entry size `2 - 2⁻⁵¹`.
The four numerators have squared sum `2^53 - 2`, with common denominator `2^26`.
This proposed witness cannot certify a different output merely because it came from `zheev`. -/
def roundedCoupledWitness : Witness :=
  let a : ℚ := 94906265 / 2^26
  let b : ℚ := 10885 / 2^26
  let c : ℚ := 12 / 2^26
  let d : ℚ := 86 / 2^26
  { coupledWitness with
    positiveFactor := !![⟨a, b⟩, ⟨-b, a⟩; ⟨c, d⟩, ⟨-d, c⟩]
    toleranceSq := 1 / 2^100 }

open ProjectKoios.Numerics.Certificates in
/-- Exercise the reusable packet boundary, including automatic weighted Gram proposals. -/
def packetDelivery (input output auxiliary : ByteArray) (toleranceSq : ℚ) : Option ByteArray := do
  let a ← PositivePartSnapshot.Snapshot.parse 2 input
  let c ← PositivePartSnapshot.Snapshot.parse 2 auxiliary
  return (← PositivePartSnapshot.deliver a c output toleranceSq).bytes

end ClipPilot
