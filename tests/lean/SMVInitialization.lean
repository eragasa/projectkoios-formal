import ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Initialization

open scoped ComplexConjugate ComplexOrder Matrix MatrixOrder
open Matrix

namespace ProjectKoios.Tests.SMVInitialization

open ProjectKoios.BandGauge.Alignment
open ProjectKoios.Papers.SouzaMarzariVanderbilt2001

abbrev Index := Fin 2

private abbrev outerFrame : ComplexFrame Index Index := 1
private def trialOrbitals : ComplexFrame Index Index := !![1, 1; 0, 1]

private lemma outerFrame_isOrthonormal : IsOrthonormalFrame outerFrame := by
  simp [IsOrthonormalFrame, outerFrame]

private lemma trialOrbitals_mulVec_injective : Function.Injective trialOrbitals.mulVec := by
  rw [Matrix.mulVec_injective_iff_isUnit, Matrix.isUnit_iff_isUnit_det]
  norm_num [trialOrbitals, Matrix.det_fin_two]

private lemma trialOrbitals_gram_posDef : (trialOrbitalsᴴ * trialOrbitals).PosDef :=
  Matrix.PosDef.conjTranspose_mul_self trialOrbitals trialOrbitals_mulVec_injective

private lemma projectedTrialOverlap_posDef :
    (projectedTrialOverlap outerFrame trialOrbitals).PosDef := by
  simpa [projectedTrialOverlap, trialProjectionCoefficients, outerFrame] using
    trialOrbitals_gram_posDef

example : trialProjectionCoefficients outerFrame trialOrbitals = trialOrbitals := by
  simp [trialProjectionCoefficients, outerFrame]

example : projectedTrialFrame outerFrame trialOrbitals = trialOrbitals := by
  simp [projectedTrialFrame, trialProjectionCoefficients, outerFrame]

example : projectedTrialOverlap outerFrame trialOrbitals ≠ 0 := by
  intro h
  have h01 := congrArg (fun matrix => matrix 0 1) h
  norm_num [projectedTrialOverlap, trialProjectionCoefficients, trialOrbitals,
    outerFrame, Matrix.mul_apply] at h01

example :
    lowdinInitialFrame outerFrame trialOrbitals =
      ProjectKoios.Papers.Lowdin1950.symmetricOrthonormalization trialOrbitals := by
  simpa [projectedTrialFrame, trialProjectionCoefficients, outerFrame] using
    lowdinInitialFrame_eq_symmetricOrthonormalization
      outerFrame trialOrbitals outerFrame_isOrthonormal

example : IsOrthonormalFrame (lowdinInitialFrame outerFrame trialOrbitals) := by
  exact lowdinInitialFrame_isOrthonormal outerFrame trialOrbitals
    outerFrame_isOrthonormal projectedTrialOverlap_posDef

example :
    lowdinInitialFrame outerFrame trialOrbitals *
        CFC.sqrt (projectedTrialOverlap outerFrame trialOrbitals) =
      projectedTrialFrame outerFrame trialOrbitals := by
  exact lowdinInitialFrame_mul_sqrt_overlap outerFrame trialOrbitals
    outerFrame_isOrthonormal projectedTrialOverlap_posDef

end ProjectKoios.Tests.SMVInitialization
