import ProjectKoios.Numerics.Certificates.PositivePart

open ProjectKoios.Numerics.Certificates.PositivePart
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator

private def two : ℕ := 0x4000000000000000
private def four : ℕ := 0x4010000000000000
private def negFour : ℕ := 0xc010000000000000
private def negTwo : ℕ := 0xc000000000000000
private def negOne : ℕ := 0xbff0000000000000

-- A has eigenvalues ±4. The claimed positive and negative parts are nonzero and orthogonal.
private def exampleCert : Certificate 2 where
  input := !![(0, 0), (0, four); (0, negFour), (0, 0)]
  output := !![(two, 0), (0, two); (0, negTwo), (two, 0)]
  positiveRows := 2
  positiveFactor := !![⟨1, 0⟩, ⟨0, 1⟩; ⟨1, 0⟩, ⟨0, 1⟩]
  negativeRows := 2
  negativeFactor := !![⟨1, 0⟩, ⟨0, -1⟩; ⟨1, 0⟩, ⟨0, -1⟩]
  toleranceSq := 0

example : exampleCert.check = true := by decide +kernel

example : ProjectKoios.Matrix.frobeniusPower
    (wordMatrix exampleCert.output - (wordMatrix exampleCert.input)⁺) ≤ 0 := by
  simpa [exampleCert] using (Certificate.check_sound (cert := exampleCert) (by decide +kernel)).2.2

-- Changing one real input diagonal by -1 introduces exactly one unit of squared residual.
private def perturbed : Certificate 2 :=
  { exampleCert with input := !![(negOne, 0), (0, four); (0, negFour), (0, 0)] }

example : ({ perturbed with toleranceSq := 1 } : Certificate 2).check = true := by decide +kernel
example : ({ perturbed with toleranceSq := 1 / 2 } : Certificate 2).check = false := by decide +kernel

-- The uniform shift is also operator-norm optimal, but it is not the spectral clip.
private def shifted : Certificate 2 :=
  { exampleCert with
    output := !![(four, 0), (0, four); (0, negFour), (four, 0)]
    positiveFactor := !![⟨2, 0⟩, ⟨0, 2⟩; ⟨0, 0⟩, ⟨0, 0⟩] }

example : shifted.check = false := by decide +kernel
example : ({ shifted with toleranceSq := 16 } : Certificate 2).check = true := by decide +kernel

-- Differently signed off-diagonal words or a corrupted output cannot pass an unchanged witness.
example : ({ exampleCert with input := !![(0, 0), (0, negFour); (0, negFour), (0, 0)] } :
    Certificate 2).check = false := by decide +kernel
example : ({ exampleCert with output := !![(four, 0), (0, two); (0, negTwo), (two, 0)] } :
    Certificate 2).check = false := by decide +kernel

-- Nonfinite or oversized words must not be silently accepted as rational zero.
example : ({ exampleCert with input := !![(0x7ff8000000000000, 0), (0, four);
      (0, negFour), (0, 0)] } : Certificate 2).check = false := by decide +kernel
example : ({ exampleCert with input := !![(2 ^ 64, 0), (0, four); (0, negFour), (0, 0)] } :
    Certificate 2).check = false := by decide +kernel
