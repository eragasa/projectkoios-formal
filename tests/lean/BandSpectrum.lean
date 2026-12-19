import ProjectKoios.CondensedMatter.Bloch.BandSpectrum

/-! Controls for a varying gauge, a repeated level, and a change in plot reference. -/

open scoped Matrix
open ProjectKoios.CondensedMatter.Bloch

namespace ProjectKoios.Tests.BandSpectrum

private def swap : Matrix.unitaryGroup (Fin 2) ℂ :=
  ⟨!![0, 1; 1, 0], by
    rw [Matrix.mem_unitaryGroup_iff']
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]⟩

private def H (k : Bool) : Matrix (Fin 2) (Fin 2) ℂ := if k then !![1, 0; 0, 4] else 1
private def gauge (k : Bool) : Matrix.unitaryGroup (Fin 2) ℂ := if k then swap else 1

private lemma hH (k : Bool) : (H k).IsHermitian := by
  cases k
  · exact Matrix.isHermitian_one
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [H]

private def comparison (k : Bool) : Matrix (Fin 2) (Fin 2) ℂ :=
  (gauge k : Matrix (Fin 2) (Fin 2) ℂ)ᴴ * H k * (gauge k : Matrix (Fin 2) (Fin 2) ℂ)

private lemma hcomparison (k : Bool) : (comparison k).IsHermitian :=
  Matrix.isHermitian_conjTranspose_mul_mul _ (hH k)

example : comparison true 0 0 ≠ H true 0 0 := by
  norm_num [comparison, gauge, H, swap, Matrix.mul_apply, Fin.sum_univ_two]

example : orderedBandEnergies comparison hcomparison = orderedBandEnergies H hH :=
  orderedBandEnergies_rightConjugation H hH gauge

example (i j : Fin (Fintype.card (Fin 2))) :
    (orderedBandEnergies comparison hcomparison true i - 15) -
      (orderedBandEnergies comparison hcomparison false j - 15) =
    (orderedBandEnergies H hH true i + 3) - (orderedBandEnergies H hH false j + 3) := by
  have h := orderedBandEnergyDifference_rightConjugation_sub_reference
    H hH gauge true false i j 15 (-3)
  change (orderedBandEnergies comparison hcomparison true i - 15) -
      (orderedBandEnergies comparison hcomparison false j - 15) = _ at h
  simpa only [sub_neg_eq_add] using h

end ProjectKoios.Tests.BandSpectrum
