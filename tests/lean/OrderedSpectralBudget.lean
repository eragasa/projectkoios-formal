import ProjectKoios.BandGauge.Geometry.RankTwoLoss
import ProjectKoios.BandGauge.Projection.OrderedSpectralBudget

open scoped Matrix
open ProjectKoios.BandGauge.Projection ProjectKoios.BandGauge.Alignment

-- Arbitrary retained rank is specialized to the Si training shape, without assuming
-- that the actual design is injective or opening any model or reference data.
example (F : Fin 108 → ComplexFrame (Fin 20) (Fin 10))
    (H : Fin 16 → Fin 108 → selfAdjoint (Matrix (Fin 20) (Fin 20) ℂ))
    (B : Fin 108 → selfAdjoint (Matrix (Fin 10) (Fin 10) ℂ)) (β : ℝ)
    (hcap : let y := fixedFrameActionTarget F B
            let D := fixedFrameActionDesign F (fun c k => (H c k).val) Finset.univ
            dist y (D.range.starProjection y) ≤ Real.sqrt 1080 * β) :
    let D := fixedFrameActionDesign F (fun c k => (H c k).val) Finset.univ
    let operator := fun θ => dist (fixedFrameActionTarget F B) (D θ)
    let M := fun (θ : ↥(Finset.univ : Finset (Fin 16)) → ℝ) k => ∑ c, θ c • H c k
    let A := fun θ k => (⟨compressOperator (F k) (M θ k).val,
        (Matrix.isHermitian_conjTranspose_mul_mul (F k)
          (M θ k).property.isHermitian).isSelfAdjoint⟩ : selfAdjoint (Matrix (Fin 10) (Fin 10) ℂ))
    let spectral := fun θ => orderedFieldSpectralRms (A θ) B
    ∃ θ, operator θ / Real.sqrt 1080 ≤ β ∧
      ∀ c : ℝ, (∃ η, operator η / Real.sqrt 1080 ≤ β ∧ spectral η ≤ c) ↔ spectral θ ≤ c := by
  intro D operator M A spectral
  have hs : 0 < Real.sqrt 1080 := Real.sqrt_pos.2 (by norm_num)
  obtain ⟨θ, hb, hcrit, _⟩ := exists_fixedFrame_orderedSpectrum_minimum F H Finset.univ B
    (Real.sqrt 1080 * β) hcap
  have hcap' (η : ↥(Finset.univ : Finset (Fin 16)) → ℝ) :
      operator η / Real.sqrt 1080 ≤ β ↔ operator η ≤ Real.sqrt 1080 * β := by
    rw [div_le_iff₀ hs, mul_comm β]
  refine ⟨θ, (hcap' θ).2 hb, fun c => ?_⟩
  simpa only [hcap'] using hcrit c

-- A cap below the exact least-squares floor is empty, independently of the second loss.
example {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (U : Submodule ℝ E) [U.HasOrthogonalProjection] (y : E) {b : ℝ}
    (h : b < dist y (U.starProjection y)) :
    ¬ ∃ x ∈ U, dist y x ≤ b := by
  rintro ⟨x, hx, hb⟩
  have hn : ((U : Set E) ∩ Metric.closedBall y b).Nonempty :=
    ⟨x, hx, Metric.mem_closedBall.mpr (by simpa only [dist_comm x y] using hb)⟩
  exact (not_le_of_gt h) ((U.normBudget_nonempty_iff y b).1 hn)

-- At the exact floor, the prediction is forced to be the least-squares projection.
example {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (U : Submodule ℝ E) [U.HasOrthogonalProjection] (y x : E) (hx : x ∈ U)
    (hb : dist y x ≤ dist y (U.starProjection y)) : x = U.starProjection y := by
  have hs := U.norm_sub_sq_eq_projection_residual_add_sq y hx
  have hd : ‖y - x‖ ^ 2 ≤ ‖y - U.starProjection y‖ ^ 2 := by
    rw [dist_eq_norm, dist_eq_norm] at hb
    exact pow_le_pow_left₀ (norm_nonneg _) hb _
  have hz : ‖U.starProjection y - x‖ = 0 := by nlinarith
  exact (sub_eq_zero.mp (norm_eq_zero.mp hz)).symm

open ProjectKoios.BandGauge.Geometry in
-- In the previously reduced rank-two geometry the spectral threshold can also
-- be evaluated explicitly. This control does not identify the Si losses with ellipses.
example {κ μ R : ℝ} (hκ : 0 < κ) (hR : 0 ≤ R) :
    ∃ p ∈ rankTwoFullOperatorEllipse κ μ R,
      rankTwoSpectralLoss κ p = max 0 (Real.sqrt κ * |1 - μ| - R) ∧
      ∀ q ∈ rankTwoFullOperatorEllipse κ μ R,
        rankTwoSpectralLoss κ p ≤ rankTwoSpectralLoss κ q := by
  let d := Real.sqrt κ * |1 - μ|
  let s := max 0 (d - R)
  have hs : 0 ≤ s := le_max_left ..
  have hs' : d ≤ s + R := by linarith [le_max_right (0 : ℝ) (d - R)]
  obtain ⟨p, hps, hpR⟩ := (rankTwoFullEllipses_inter_nonempty_iff hκ hs hR).2 hs'
  have hmin (q : RankTwoParameter) (hq : q ∈ rankTwoFullOperatorEllipse κ μ R) :
      s ≤ rankTwoSpectralLoss κ q := by
    have hn : 0 ≤ rankTwoSpectralLoss κ q := Real.sqrt_nonneg _
    have hqs := (rankTwoSpectralLoss_le_iff_ellipse hκ.le hn q).1 le_rfl
    have hd := (rankTwoFullEllipses_inter_nonempty_iff hκ hn hR).1 ⟨q, hqs, hq⟩
    exact max_le hn (sub_le_iff_le_add.mpr hd)
  have hp : rankTwoSpectralLoss κ p = s :=
    le_antisymm ((rankTwoSpectralLoss_le_iff_ellipse hκ.le hs p).2 hps) (hmin p hpR)
  exact ⟨p, hpR, hp, fun q hq => hp.trans_le (hmin q hq)⟩
