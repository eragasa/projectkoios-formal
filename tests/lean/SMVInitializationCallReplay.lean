import ProjectKoios.Numerics.Certificates.SMVInitialization

open scoped Matrix Matrix.Norms.Frobenius

namespace ProjectKoios.Tests.SMVInitializationCallReplay

open ProjectKoios.Numerics.Certificates.ComplexBinary64
open ProjectKoios.Numerics.Certificates.SMVInitialization

-- Test-only ABI: a headerless C-contiguous complex128 snapshot at the stipulated shape.
-- Each entry contains a little-endian real word followed by a little-endian imaginary word.
private def packedWord {m n : ℕ} (data : ByteArray) (extent : data.size = 16 * (m * n))
    (i : Fin m) (j : Fin n) (component : Fin 2) : ℕ :=
  ∑ p : Fin 8, (data[16 * (i.val * n + j.val) + 8 * component.val + p.val]'(by
    have hIndex : i.val * n + j.val < m * n := calc
      _ < i.val * n + n := Nat.add_lt_add_left j.isLt _
      _ = (i.val + 1) * n := by rw [Nat.add_mul, Nat.one_mul]
      _ ≤ m * n := Nat.mul_le_mul_right n i.isLt
    have hc := component.isLt
    have hp := p.isLt
    rw [extent]
    omega)).toNat * 256 ^ p.val

private def packed (m n : ℕ) (data : ByteArray) : Option (Words m n) :=
  if h : data.size = 16 * (m * n) then
    some fun i j => (packedWord data h i j 0, packedWord data h i j 1)
  else none

example : (packed 4 3 ⟨#[0x00, 0x01]⟩).isNone = true := by decide +kernel

example : (packed 1 1 ⟨#[0, 0, 0, 0, 0, 0, 0xf0, 0x3f, 0, 0, 0, 0, 0, 0, 0, 0x80]⟩).map
    (fun W => W 0 0) = some (0x3ff0000000000000, 0x8000000000000000) := by decide +kernel

-- Fixed synthetic witness, not an observed solver intermediate. It is R + 2⁻⁴⁴ e₁e₁†.
private def suppliedRoot : Words 3 3 := !![
  (0x4000000000000080, 0), (0, 0x3ff0000000000000), (0, 0);
  (0, 0xbff0000000000000), (0x4000000000000000, 0), (0, 0);
  (0, 0), (0, 0), (0x3ff0000000000000, 0)]

-- Declared before capture and unchanged on replay. Floors are one; η = 2·2⁻⁴⁴,
-- δ = 5·2⁻⁴⁴, and the allowed frame error is 2⁻⁴¹ (squared budget 2⁻⁸²).
private def replayCertificate (outer trials returned : Words 4 3) :
    ApproximateRootCertificate 4 3 3 2 1 where
  toCertificate :=
    { outerFrame := outer
      trials := trials
      candidate := returned
      root := suppliedRoot
      floorFactor := !![(1 : Exact), ⟨0, 1⟩, 0; ⟨1 / 2 ^ 22, 0⟩, 0, 0]
      floor := 1
      toleranceSq := 1 / 2 ^ 82 }
  overlapFloor := 1
  overlapFactor := !![(2 : Exact), ⟨0, 2⟩, 0]
  reconstructionBound := 2 / 2 ^ 44
  squareBound := 5 / 2 ^ 44

private lemma replay_binds_return_and_budget (outer trials returned : Words 4 3) :
    (replayCertificate outer trials returned).candidate = returned ∧
    (replayCertificate outer trials returned).toleranceSq = 1 / 2 ^ 82 := ⟨rfl, rfl⟩

end ProjectKoios.Tests.SMVInitializationCallReplay
