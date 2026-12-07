import ProjectKoios.Papers.Lowdin1950.SymmetricOrthonormalization

open scoped ComplexConjugate ComplexOrder Matrix MatrixOrder
open Matrix

namespace ProjectKoios.Tests.Lowdin1950

open ProjectKoios.BandGauge.Alignment
open ProjectKoios.Papers.Lowdin1950

abbrev Index := Fin 2
abbrev IdentityFrame : ComplexFrame Index Index := 1

private def shearFrame : ComplexFrame Index Index := !![1, 1; 0, 1]

private lemma shearFrame_mulVec_injective : Function.Injective shearFrame.mulVec := by
  rw [Matrix.mulVec_injective_iff_isUnit, Matrix.isUnit_iff_isUnit_det]
  norm_num [shearFrame, Matrix.det_fin_two]

private lemma shearFrame_gram_posDef : (shearFrameᴴ * shearFrame).PosDef :=
  Matrix.PosDef.conjTranspose_mul_self shearFrame shearFrame_mulVec_injective

example : overlapCorrection IdentityFrame = 0 := by
  simp [overlapCorrection, IdentityFrame]

example : symmetricOrthonormalization IdentityFrame = IdentityFrame := by
  simp [symmetricOrthonormalization, overlapCorrection, IdentityFrame]

example : IsOrthonormalFrame (symmetricOrthonormalization IdentityFrame) := by
  apply symmetricOrthonormalization_isOrthonormal
  simpa [IdentityFrame] using
    (Matrix.PosDef.one : Matrix.PosDef (1 : Matrix Index Index ℂ))

example : overlapCorrection shearFrame ≠ 0 := by
  intro h
  have h01 := congrArg (fun matrix => matrix 0 1) h
  norm_num [overlapCorrection, shearFrame, Matrix.mul_apply] at h01

example : IsOrthonormalFrame (symmetricOrthonormalization shearFrame) := by
  exact symmetricOrthonormalization_isOrthonormal shearFrame shearFrame_gram_posDef

example :
    symmetricOrthonormalization IdentityFrame *
        CFC.sqrt (IdentityFrameᴴ * IdentityFrame) = IdentityFrame := by
  apply symmetricOrthonormalization_mul_sqrt_gram
  simpa [IdentityFrame] using
    (Matrix.PosDef.one : Matrix.PosDef (1 : Matrix Index Index ℂ))

end ProjectKoios.Tests.Lowdin1950
