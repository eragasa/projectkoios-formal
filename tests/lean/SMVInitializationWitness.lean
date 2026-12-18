import ProjectKoios.Papers.SouzaMarzariVanderbilt2001.InitializationWitness

open scoped ComplexOrder Matrix MatrixOrder Matrix.Norms.Frobenius
open Matrix

namespace ProjectKoios.Tests.SMVInitializationWitness

open ProjectKoios.BandGauge.Alignment (IsOrthonormalFrame)
open ProjectKoios.Papers.SouzaMarzariVanderbilt2001

-- Independent expected frame: three coordinate columns, with a phase on the second.
private def B : Matrix (Fin 4) (Fin 3) ℂ := !![1, 0, 0; 0, Complex.I, 0; 0, 0, 1; 0, 0, 0]
private def T : Matrix (Fin 4) (Fin 3) ℂ :=
  !![2, Complex.I, 0; 1, 2 * Complex.I, 0; 0, 0, 1; 3, -Complex.I, 0]
private def v : Matrix (Fin 3) (Fin 1) ℂ := !![1; -Complex.I; 0]
private def R : Matrix (Fin 3) (Fin 3) ℂ := 1 + v * vᴴ

private lemma orthonormal_B : IsOrthonormalFrame B := by
  change Bᴴ * B = 1
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [B, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply, Complex.I_mul_I]

private lemma projected_coefficients : trialProjectionCoefficients B T = R := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [trialProjectionCoefficients, B, T, R, v, Matrix.mul_apply, Fin.sum_univ_succ,
      Matrix.one_apply, Matrix.vecMul, dotProduct, Complex.I_mul_I,
      mul_left_comm Complex.I (2 : ℂ)]

private lemma root_floor : (R - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℂ)).PosSemidef := by
  simpa [R] using Matrix.posSemidef_self_mul_conjTranspose v

private lemma root_overlap : R * R = projectedTrialOverlap B T := by
  have hR : R.IsHermitian :=
    (ProjectKoios.Matrix.posDef_of_posSemidef_sub_smul_one (by norm_num) root_floor).isHermitian
  simp only [projectedTrialOverlap, projected_coefficients, hR.eq]

-- Exact zero reconstruction residual forces the specific phase-bearing frame, not just its span.
private lemma exact_frame : lowdinInitialFrame B T = B := by
  have h := lowdinInitialFrame_residual_bound (candidate := B)
    orthonormal_B (by norm_num) root_floor root_overlap
  have hnorm : ‖B - lowdinInitialFrame B T‖ ^ 2 ≤ 0 := by
    simpa [projectedTrialFrame, projected_coefficients] using h
  have hz : ‖B - lowdinInitialFrame B T‖ = 0 := by
    nlinarith [norm_nonneg (B - lowdinInitialFrame B T)]
  exact (sub_eq_zero.mp (norm_eq_zero.mp hz)).symm

-- Conjugating the phase is detectable in the actual reconstruction equation.
example : B.map (star : ℂ → ℂ) * R ≠ projectedTrialFrame B T := by
  intro h
  have hentry := congrArg (fun (A : Matrix (Fin 4) (Fin 3) ℂ) => A 1 0) h
  simp only [projectedTrialFrame, projected_coefficients] at hentry
  norm_num [B, R, v, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply,
    Matrix.vecMul, dotProduct, Complex.I_mul_I] at hentry

-- The third trial survives in the ambient space but is lost on projection.
private def Tsing : Matrix (Fin 4) (Fin 3) ℂ :=
  !![2, Complex.I, 0; 1, 2 * Complex.I, 0; 0, 0, 0; 3, -Complex.I, 1]

example : Function.Injective Tsing.mulVec := by
  intro x y hxy
  suffices hzero : ∀ z : Fin 3 → ℂ, Tsing.mulVec z = 0 → z = 0 by
    apply sub_eq_zero.mp
    apply hzero
    rw [Matrix.mulVec_sub, hxy, sub_self]
  intro z hz
  have h0 := congrFun hz 0
  have h1 := congrFun hz 1
  have h3 := congrFun hz 3
  norm_num [Tsing, Matrix.mulVec, dotProduct, Fin.sum_univ_succ] at h0 h1 h3
  have hmul : (3 * Complex.I) * z 1 = 0 := by linear_combination 2 * h1 - h0
  have hz1 : z 1 = 0 := (mul_eq_zero.mp hmul).resolve_left
    (mul_ne_zero (by norm_num) Complex.I_ne_zero)
  have hz0 : z 0 = 0 := by simpa [hz1] using h0
  have hz2 : z 2 = 0 := by simpa [hz0, hz1] using h3
  ext i
  fin_cases i
  · exact hz0
  · exact hz1
  · exact hz2

private lemma singular_overlap : ¬ (projectedTrialOverlap B Tsing).PosDef := by
  rw [Matrix.posDef_iff_dotProduct_mulVec]
  intro h
  have hv : (![0, 0, (1 : ℂ)] : Fin 3 → ℂ) ≠ 0 := by
    intro hzero
    have := congrFun hzero 2
    norm_num at this
  have hbad := h.2 hv
  norm_num [projectedTrialOverlap, trialProjectionCoefficients, Tsing, B, Matrix.mul_apply,
    Matrix.mulVec, dotProduct, Fin.sum_univ_succ, Complex.I_mul_I] at hbad

example {S : Matrix (Fin 3) (Fin 3) ℂ} {ρ : ℝ} (hρ : 0 < ρ)
    (hfloor : (S - ρ • (1 : Matrix (Fin 3) (Fin 3) ℂ)).PosSemidef) :
    S * S ≠ projectedTrialOverlap B Tsing := by
  intro heq
  have hsq := ProjectKoios.Matrix.posSemidef_mul_self_sub_sq_smul_one hρ.le hfloor
  rw [heq] at hsq
  exact singular_overlap (ProjectKoios.Matrix.posDef_of_posSemidef_sub_smul_one
    (sq_pos_of_pos hρ) hsq)

-- A positive diagonal perturbation does not commute with the exact complex root.
private def delta : Matrix (Fin 3) (Fin 3) ℂ := Matrix.diagonal ![1, 0, 0]
private def Rapprox : Matrix (Fin 3) (Fin 3) ℂ := R + delta

private lemma approx_floor :
    (Rapprox - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℂ)).PosSemidef := by
  have hd : delta.PosSemidef := Matrix.posSemidef_diagonal_iff.mpr (by
    intro i
    fin_cases i <;> simp)
  have h := root_floor.add hd
  have heq : Rapprox - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℂ) =
      (R - (1 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℂ)) + delta := by
    unfold Rapprox
    abel
  rw [heq]
  exact h

private lemma overlap_posDef : (projectedTrialOverlap B T).PosDef := by
  have hf := ProjectKoios.Matrix.posSemidef_mul_self_sub_sq_smul_one
    (show (0 : ℝ) ≤ 1 by norm_num) root_floor
  apply ProjectKoios.Matrix.posDef_of_posSemidef_sub_smul_one (q := 1) (by norm_num)
  simpa [root_overlap] using hf

example : Rapprox * R ≠ R * Rapprox := by
  intro h
  have hentry := congrArg (fun (A : Matrix (Fin 3) (Fin 3) ℂ) => (A 0 1).im) h
  norm_num [Rapprox, R, v, delta, Matrix.mul_apply, Matrix.vecMul, dotProduct,
    Fin.sum_univ_succ, Matrix.one_apply] at hentry

example : Rapprox * Rapprox ≠ projectedTrialOverlap B T := by
  intro h
  rw [← root_overlap] at h
  have hentry := congrArg (fun (A : Matrix (Fin 3) (Fin 3) ℂ) => (A 0 0).re) h
  norm_num [Rapprox, R, v, delta, Matrix.mul_apply, Matrix.vecMul, dotProduct,
    Fin.sum_univ_succ, Matrix.one_apply, Complex.I_mul_I] at hentry

example : ‖B - lowdinInitialFrame B T‖ ≤
    ‖B * Rapprox - projectedTrialFrame B T‖ +
      ‖Rapprox * Rapprox - projectedTrialOverlap B T‖ := by
  simpa using lowdinInitialFrame_residual_bound_of_approximate_root (candidate := B)
    orthonormal_B overlap_posDef (show (0 : ℝ) < 1 by norm_num) approx_floor

-- Even a positive-floor root can give zero reconstruction residual for the wrong frame.
example :
    ((2 : ℝ) • R - (2 : ℝ) • (1 : Matrix (Fin 3) (Fin 3) ℂ)).PosSemidef ∧
      ((1 / 2 : ℝ) • B) * ((2 : ℝ) • R) = projectedTrialFrame B T ∧
      ((1 / 2 : ℝ) • B) ≠ lowdinInitialFrame B T := by
  refine ⟨?_, ?_, ?_⟩
  · have h := root_floor.smul (show (0 : ℝ) ≤ 2 by norm_num)
    simpa only [smul_sub, smul_smul, mul_one] using h
  · simp only [projectedTrialFrame, projected_coefficients, Matrix.mul_smul, Matrix.smul_mul,
      smul_smul]
    norm_num
  · rw [exact_frame]
    intro h
    have hentry := congrArg (fun (A : Matrix (Fin 4) (Fin 3) ℂ) => (A 0 0).re) h
    norm_num [B, Matrix.smul_apply, Complex.smul_re] at hentry

end ProjectKoios.Tests.SMVInitializationWitness
