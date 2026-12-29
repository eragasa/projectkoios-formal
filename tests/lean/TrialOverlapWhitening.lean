import ProjectKoios.BandGauge.Alignment.TrialOverlapWhitening

/-! Synthetic controls for whitening, redundant changes of coordinates, and new directions. -/

open scoped ComplexOrder Matrix
open ProjectKoios.BandGauge.Alignment
open ProjectKoios.Matrix (inverseSqrtOrthonormalization)

namespace ProjectKoios.Tests.TrialOverlapWhitening

private def e₁ : ComplexFrame (Fin 2) (Fin 1) := !![1; 0]
private def e₂ : ComplexFrame (Fin 2) (Fin 1) := !![0; 1]
private def scaled : ComplexFrame (Fin 2) (Fin 1) := !![2; 0]

private lemma e₁_orthonormal : IsOrthonormalFrame e₁ := by
  ext i j
  fin_cases i
  fin_cases j
  norm_num [e₁, Matrix.mul_apply, Fin.sum_univ_two]

private lemma scaled_gram : (scaledᴴ * scaled).PosDef := by
  have h : scaledᴴ * scaled = (4 : Matrix (Fin 1) (Fin 1) ℂ) := by
    ext i j
    fin_cases i
    fin_cases j
    norm_num [scaled, Matrix.mul_apply, Fin.sum_univ_two, Matrix.ofNat_apply, map_ofNat]
  rw [h]
  exact Matrix.PosDef.natCast 4 (by decide)

-- Reconditioning an independent but wrong trial direction does not reveal a missed state.
example : ((inverseSqrtOrthonormalization scaled)ᴴ * e₂) *ᵥ (fun _ => 1) = 0 := by
  apply (whitenedTrial_overlap_mulVec_eq_zero_iff scaled e₂ scaled_gram _).2
  ext i
  fin_cases i
  norm_num [scaled, e₂, Matrix.mul_apply, Fin.sum_univ_two, Matrix.mulVec, dotProduct]

-- The same span has the same normalized projector despite a nonunit rescaling.
example : frameProjector (inverseSqrtOrthonormalization scaled) =
    frameProjector (inverseSqrtOrthonormalization e₁) := by
  apply whitenedTrialProjector_eq_of_mutual_factor scaled e₁ !![2] !![(1 / 2 : ℂ)]
  · ext i j
    fin_cases i <;> fin_cases j <;> norm_num [scaled, e₁, Matrix.mul_apply]
  · ext i j
    fin_cases i <;> fin_cases j <;> norm_num [scaled, e₁, Matrix.mul_apply]
  · exact scaled_gram
  · rw [e₁_orthonormal]
    exact Matrix.PosDef.one

-- Add the orthogonal direction. The overlap Gram gains one for the formerly invisible state.
example : ((1 : Matrix (Fin 2) (Fin 2) ℂ)ᴴ * e₂)ᴴ *
      ((1 : Matrix (Fin 2) (Fin 2) ℂ)ᴴ * e₂) - (e₁ᴴ * e₂)ᴴ * (e₁ᴴ * e₂) = 1 := by
  have h : IsOrthonormalFrame (1 : Matrix (Fin 2) (Fin 2) ℂ) := by
    simp [IsOrthonormalFrame]
  rw [trialOverlap_gram_sub_eq_addedAction_gram e₁ _ e₂ e₁_orthonormal h
    (by simp [frameProjector])]
  have hcross : e₁ᴴ * e₂ = 0 := by
    ext i j
    fin_cases i
    fin_cases j
    norm_num [e₁, e₂, Matrix.mul_apply, Fin.sum_univ_two]
  have hadd : (frameProjector (1 : Matrix (Fin 2) (Fin 2) ℂ) - frameProjector e₁) * e₂ = e₂ := by
    simp only [frameProjector, Matrix.conjTranspose_one, Matrix.one_mul, Matrix.sub_mul,
      Matrix.mul_assoc, hcross, Matrix.mul_zero, sub_zero]
  rw [hadd]
  ext i j
  fin_cases i
  fin_cases j
  norm_num [e₂, Matrix.mul_apply, Fin.sum_univ_two]

end ProjectKoios.Tests.TrialOverlapWhitening
