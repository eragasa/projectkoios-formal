import ProjectKoios.BandGauge.Fourier.Gauge.OnsiteLocality
import ProjectKoios.BandGauge.Fourier.Gauge.FiniteRankLocalitySeparation

/-! Exact controls for the relative commutation criterion, with the same varying swap gauge on
both a commuting and a noncommuting constant parent. -/

open scoped Matrix

open ProjectKoios.BandGauge.Fourier.FiniteAbelian
open ProjectKoios.BandGauge.Fourier.Gauge

namespace ProjectKoios.Tests.OnsiteLocality

-- The two swapped levels are degenerate but the parent is not scalar.
private def degenerateDiagonal (i : Fin 3) : ℂ := if i = 2 then 4 else 1

example : degenerateDiagonal 0 ≠ degenerateDiagonal 2 := by
  norm_num [degenerateDiagonal]

-- The result is not vacuous: these two momenta genuinely use different gauges.
example : twoPointFiniteRankSwapGauge (0 : Fin 3) 1 0 ≠
    twoPointFiniteRankSwapGauge (0 : Fin 3) 1 1 := by
  intro h
  have hentry := congrArg (fun U : Matrix.unitaryGroup (Fin 3) ℂ =>
    (U : Matrix (Fin 3) (Fin 3) ℂ) 0 0) h
  have h01 : (0 : ZMod 2) ≠ 1 := by decide
  norm_num [twoPointFiniteRankSwapGauge, finiteRankSwapUnitary, Matrix.swap, h01] at hentry

example : omittedMatrixFrobeniusPower
    (finiteFourierCoefficient
      (pointwiseUnitaryConjugation (twoPointFiniteRankSwapGauge (0 : Fin 3) 1)
        (fun _ => Matrix.diagonal degenerateDiagonal))) {0} = 0 := by
  apply (omittedMatrixFrobeniusPower_zeroMode_eq_zero_iff _ 0).2
  intro k
  by_cases hk : k = 0
  · subst k
    rfl
  · change fixedUnitaryConjugation (twoPointFiniteRankSwapGauge (0 : Fin 3) 1 k)
        (Matrix.diagonal degenerateDiagonal) =
      fixedUnitaryConjugation (twoPointFiniteRankSwapGauge (0 : Fin 3) 1 0)
        (Matrix.diagonal degenerateDiagonal)
    rw [show twoPointFiniteRankSwapGauge (0 : Fin 3) 1 k = finiteRankSwapUnitary 0 1 by
      simp [twoPointFiniteRankSwapGauge, hk]]
    rw [show twoPointFiniteRankSwapGauge (0 : Fin 3) 1 0 = 1 by
      simp [twoPointFiniteRankSwapGauge], finiteRankSwapConjugation_diagonal]
    rw [show fixedUnitaryConjugation (1 : Matrix.unitaryGroup (Fin 3) ℂ)
        (Matrix.diagonal degenerateDiagonal) = Matrix.diagonal degenerateDiagonal by
      simp [fixedUnitaryConjugation]]
    apply congrArg Matrix.diagonal
    funext i
    fin_cases i <;> norm_num [degenerateDiagonal, Equiv.swap_apply_def]

-- Isolating the first coordinate instead makes the same swap visible in the onsite tail.
example (base : ZMod 2) : ∃ k : ZMod 2,
    ¬ Commute
      ((twoPointFiniteRankSwapGauge (0 : Fin 3) 1 k : Matrix (Fin 3) (Fin 3) ℂ) *
        (twoPointFiniteRankSwapGauge (0 : Fin 3) 1 base : Matrix (Fin 3) (Fin 3) ℂ)ᴴ)
      (finiteRankCoordinateProjector (0 : Fin 3)) := by
  apply (omittedZeroModePower_pointwiseUnitaryConjugation_pos_iff
    (twoPointFiniteRankSwapGauge (0 : Fin 3) 1) (finiteRankCoordinateProjector (0 : Fin 3)) base).1
  exact twoPointFiniteRankSwapConjugation_omittedMatrixFrobeniusPower_pos (by decide : (0 : Fin 3) ≠ 1)

-- One constant gauge, not necessarily the identity, cannot create an onsite residual.
example (U : Matrix.unitaryGroup (Fin 3) ℂ) (A : Matrix (Fin 3) (Fin 3) ℂ) :
    omittedMatrixFrobeniusPower (finiteFourierCoefficient
      (pointwiseUnitaryConjugation (fun _ : ZMod 2 => U) (fun _ => A))) {0} = 0 := by
  apply (omittedMatrixFrobeniusPower_zeroMode_eq_zero_iff _ 0).2
  intro k
  rfl

end ProjectKoios.Tests.OnsiteLocality
