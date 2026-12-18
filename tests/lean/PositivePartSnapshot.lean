import ProjectKoios.Numerics.Certificates.PositivePartSnapshot

open ProjectKoios.Numerics.Certificates.PositivePartSnapshot

private def fixture (n : UInt8) (entries : List (ℕ × ℕ)) : ByteArray :=
  ⟨#[1, n, n] ++ ((entries.flatMap fun (re, im) =>
    [re, im].flatMap fun w => (List.range 8).map fun p => UInt8.ofNat (w / 256 ^ p)).toArray)⟩

private def accept (n : ℕ) (A C B : ByteArray) (toleranceSq : ℚ) : Option ByteArray := do
  let input ← Snapshot.parse n A
  let auxiliary ← Snapshot.parse n C
  let output ← deliver input auxiliary B toleranceSq
  return output.bytes

private def two : ℕ := 0x4000000000000000
private def negTwo : ℕ := 0xc000000000000000
private def four : ℕ := 0x4010000000000000
private def negFour : ℕ := 0xc010000000000000

-- The first complex block has rank one and rational pivot 2, not a rational square.
private def entries (last : ℕ) : List (ℕ × ℕ) :=
  [(two, 0), (0, two), (0, 0), (0, negTwo), (two, 0), (0, 0), (0, 0), (0, 0), (last, 0)]
private def input := fixture 3 (entries negFour)
private def clipped := fixture 3 (entries 0)
private def negative := fixture 3 (List.replicate 8 (0, 0) ++ [(four, 0)])

example : (Snapshot.parse 3 input).map (fun s => s.words 0 1) = some (0, two) := by
  decide +kernel
example : (Snapshot.parse 3 input).map (fun s => s.words 2 2) = some (negFour, 0) := by
  decide +kernel

example : accept 3 input negative clipped 0 = some clipped := by decide +kernel
example : accept 3 input negative (clipped.set! 3 1) 0 = none := by decide +kernel
example : accept 3 input negative (clipped.set! 0 2) 0 = none := by decide +kernel
example : accept 3 input negative (clipped.set! 2 2) 0 = none := by decide +kernel
example : accept 3 input negative (clipped.push 0) 0 = none := by decide +kernel

-- A negative pivot and a zero pivot with nonzero active row each fail closed.
example : accept 3 input (fixture 3 (entries negFour)) clipped 4 = none := by decide +kernel
example : accept 3 input negative
    (fixture 3 [(0, 0), (0, two), (0, 0), (0, negTwo), (two, 0), (0, 0),
      (0, 0), (0, 0), (0, 0)]) 4 = none := by decide +kernel

-- The auxiliary word decoder cannot treat a NaN as a zero witness.
example : accept 3 input (fixture 3 (List.replicate 8 (0, 0) ++ [(0x7ff8000000000000, 0)]))
    clipped 100 = none := by decide +kernel

example : accept 0 (fixture 0 []) (fixture 0 []) (fixture 0 []) 0 = some (fixture 0 []) := by
  decide +kernel