import ProjectKoios.BandGauge.Fourier.Gauge.CharacterLocalitySeparation

/-! Exact controls for variable two-coordinate character mixing on a finite mesh. -/

open ProjectKoios.BandGauge.Fourier.FiniteAbelian
open ProjectKoios.BandGauge.Fourier.Gauge

namespace ProjectKoios.Tests.CharacterLocalitySeparation

private lemma original_circle : (3 / 5 : ℝ) ^ 2 + (4 / 5 : ℝ) ^ 2 = 1 := by
  norm_num

private lemma alternative_circle : (5 / 13 : ℝ) ^ 2 + (-12 / 13 : ℝ) ^ 2 = 1 := by
  norm_num

-- The old matrix is exactly the rational specialization, not a tolerance test.
example (χ : AddChar (ZMod 4) ℂ) (k : ZMod 4) :
    rankTwoCharacterMixerMatrixOfMixing χ (3 / 5) (4 / 5) k =
      rankTwoCharacterMixerMatrix χ k := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [rankTwoCharacterMixerMatrixOfMixing, rankTwoCharacterMixerMatrix]

-- The Fourier coefficient specializes to the original exact numerator and sign.
example (χ : AddChar (ZMod 4) ℂ) :
    finiteFourierCoefficient
      (finiteRankCharacterGaugedParentFieldOfMixing χ (3 / 5) (4 / 5) original_circle
        0 1 (0 : Matrix (Fin 1) (Fin 1) ℂ)) χ (Sum.inl 1) (Sum.inl 0) =
      (12 / 25 : ℂ) := by
  rw [finiteFourierCoefficient_finiteRankCharacterGaugedParentFieldOfMixing_entry]
  norm_num

-- A different Pythagorean triple and a negative sine give strict separation at retained rank 3.
example : ∃ χ : AddChar (ZMod 4) ℂ,
    0 < omittedMatrixFrobeniusPower
      (finiteFourierCoefficient
        (finiteRankCharacterGaugedParentFieldOfMixing χ (5 / 13) (-12 / 13) alternative_circle
          0 1 (0 : Matrix (Fin 1) (Fin 1) ℂ))) {0} := by
  let _ : Fact (1 < (4 : ℕ)) := ⟨by decide⟩
  obtain ⟨χ, hχ⟩ := exists_nonzero_complexAddChar (G := ZMod 4)
  refine ⟨χ, ?_⟩
  exact (finiteRankCharacterGaugeLocalitySeparation_of_mixing χ (5 / 13) (-12 / 13)
    alternative_circle (by norm_num) (by norm_num) 0 1 (0 : Matrix (Fin 1) (Fin 1) ℂ)
    {0} (by simp) (by simpa) (by norm_num)).2.2

-- The coefficient vanishes without mixing, even for distinct parent entries.
example (χ : AddChar (ZMod 4) ℂ) :
    finiteFourierCoefficient
      (finiteRankCharacterGaugedParentFieldOfMixing χ 1 0 (by norm_num)
        0 1 (0 : Matrix (Fin 0) (Fin 0) ℂ)) χ (Sum.inl 1) (Sum.inl 0) = 0 := by
  rw [finiteFourierCoefficient_finiteRankCharacterGaugedParentFieldOfMixing_entry]
  simp

-- It also vanishes for equal parent entries, even with both amplitudes nonzero.
example (χ : AddChar (ZMod 4) ℂ) :
    finiteFourierCoefficient
      (finiteRankCharacterGaugedParentFieldOfMixing χ (5 / 13) (-12 / 13) alternative_circle
        1 1 (0 : Matrix (Fin 0) (Fin 0) ℂ)) χ (Sum.inl 1) (Sum.inl 0) = 0 := by
  rw [finiteFourierCoefficient_finiteRankCharacterGaugedParentFieldOfMixing_entry]
  simp

end ProjectKoios.Tests.CharacterLocalitySeparation
