import ProjectKoios.BandGauge.Projection.OrderedSpectralLipschitz
import ProjectKoios.Numerics.Search.LipschitzRegionBounds

open scoped Matrix
open ProjectKoios.BandGauge.Alignment ProjectKoios.BandGauge.Projection
open ProjectKoios.BandGauge.Foundations ProjectKoios.Numerics.Search

private abbrev SiAction := EuclideanSpace ℝ (Fin 108 × Fin 20 × Fin 10 × Bool)

-- The shape control has no Si target or coefficient inputs from a runtime.
example (F : Fin 108 → ComplexFrame (Fin 20) (Fin 10))
    (hF : ∀ k, IsOrthonormalFrame (F k)) (B : Fin 108 → selfAdjoint (Matrix (Fin 10) (Fin 10) ℂ))
    (x y : SiAction) :
    |orderedActionSpectralRms F B x - orderedActionSpectralRms F B y| ≤
      ‖x - y‖ / Real.sqrt 1080 := by
  have h := orderedActionSpectralRms_abs_sub_le F hF B x y
  simpa only [Fintype.card_fin, Nat.cast_ofNat, show (108 : ℝ) * 10 = 1080 by norm_num] using h

-- The Euclidean coefficient wrapper retains the existing synthesis and frame conventions.
example (F : Fin 108 → ComplexFrame (Fin 20) (Fin 10))
    (H : Fin 16 → Fin 108 → Matrix (Fin 20) (Fin 20) ℂ) (S : Finset (Fin 16))
    (θ : EuclideanSpace ℝ ↥S) :
    euclideanFixedFrameActionDesign F H S θ =
      frameActionColumn F (fun k => ∑ c : S, θ c • H c k) :=
  fixedFrameActionDesign_apply F H S (WithLp.ofLp θ)

-- The coefficient-space constant uses the induced Euclidean norm of that same design.
example (F : Fin 108 → ComplexFrame (Fin 20) (Fin 10)) (hF : ∀ k, IsOrthonormalFrame (F k))
    (B : Fin 108 → selfAdjoint (Matrix (Fin 10) (Fin 10) ℂ))
    (H : Fin 16 → Fin 108 → Matrix (Fin 20) (Fin 20) ℂ) (S : Finset (Fin 16)) :
    let D := euclideanFixedFrameActionDesign F H S
    LipschitzWith (actionSpectralLipschitzConstant 108 10 * ‖D‖₊)
      (fun θ => orderedActionSpectralRms F B (D θ)) := by
  simpa only [Fintype.card_fin] using lipschitzWith_fixedFrameCoefficientSpectralRms F hF H S B

-- No model-range membership is required for the center of a pruning region.
example (F : Fin 108 → ComplexFrame (Fin 20) (Fin 10))
    (hF : ∀ k, IsOrthonormalFrame (F k)) (B : Fin 108 → selfAdjoint (Matrix (Fin 10) (Fin 10) ℂ))
    (feasible region : Set SiAction) (center : SiAction) (radius estimate error lower : ℝ)
    (hcover : feasible ∩ region ⊆ Metric.closedBall center radius)
    (herror : |estimate - orderedActionSpectralRms F B center| ≤ error)
    (hout : lower ≤ estimate - error -
      (actionSpectralLipschitzConstant 108 10 : ℝ) * radius) :
    lower ∈ lowerBounds (orderedActionSpectralRms F B '' (feasible ∩ region)) := by
  let cert : LipschitzRegionBound (orderedActionSpectralRms F B) feasible region lower :=
    { domain := Set.univ
      center := center
      radius := radius
      lipschitzConstant := actionSpectralLipschitzConstant 108 10
      estimate := estimate
      error := error
      lipschitz := by
        apply LipschitzWith.lipschitzOnWith
        simpa only [Fintype.card_fin] using lipschitzWith_orderedActionSpectralRms F hF B
      center_mem := Set.mem_univ _
      covers := fun _ h => ⟨Set.mem_univ _, hcover h⟩
      evaluation_error := herror
      outward := hout }
  exact cert.sound

-- In the one-level, one-sample case the unit Lipschitz constant is attained.
private abbrev OneAction := EuclideanSpace ℝ (Unit × Fin 1 × Fin 1 × Bool)
private noncomputable def oneFrame : Unit → ComplexFrame (Fin 1) (Fin 1) := fun _ => 1
private noncomputable def realObs : OneAction := WithLp.toLp 2 fun q => if q.2.2.2 then 0 else 1
private noncomputable def imaginaryObs : OneAction := WithLp.toLp 2 fun q => if q.2.2.2 then 1 else 0

private lemma scalar_eigenvalue {M : Matrix (Fin 1) (Fin 1) ℂ} (hM : M.IsHermitian)
    (j : Fin (Fintype.card (Fin 1))) : orderedHermitianEigenvalues hM j = (M 0 0).re := by
  have ht := congrArg Complex.re hM.trace_eq_sum_eigenvalues
  simp only [Matrix.trace, Matrix.diag, Fin.sum_univ_one] at ht
  rw [ht]
  change orderedHermitianEigenvalues hM j = hM.eigenvalues 0
  let e := Fintype.equivOfCardEq (Fintype.card_fin (Fintype.card (Fin 1)))
  have h : e j = (0 : Fin 1) := Subsingleton.elim ..
  rw [← h, Matrix.IsHermitian.eigenvalues, Equiv.symm_apply_apply]
  rfl

private lemma realObs_compression : spectralCompression oneFrame realObs () = 1 := by
  apply Subtype.ext
  ext i j
  have hi : i = 0 := Subsingleton.elim ..
  have hj : j = 0 := Subsingleton.elim ..
  subst i j
  simp [spectralCompression, oneFrame, actionMatrix, realObs, selfAdjointPart_apply_coe,
    Matrix.star_eq_conjTranspose, invOf_eq_inv]
  change (2 : ℂ)⁻¹ * 1 + 2⁻¹ * star (1 : ℂ) = 1
  norm_num

private lemma zeroObs_compression : spectralCompression oneFrame (0 : OneAction) () = 0 := by
  apply Subtype.ext
  ext i j
  simp [spectralCompression, oneFrame, actionMatrix, selfAdjointPart_apply_coe]
  change (2 : ℂ)⁻¹ * 0 + 2⁻¹ * star (0 : ℂ) = 0
  simp

example : |orderedActionSpectralRms oneFrame (fun _ => 0) realObs -
      orderedActionSpectralRms oneFrame (fun _ => 0) (0 : OneAction)| = ‖realObs‖ := by
  have hn : ‖realObs‖ = 1 := by
    apply (sq_eq_sq₀ (norm_nonneg _) zero_le_one).mp
    simp [EuclideanSpace.real_norm_sq_eq, realObs, Fintype.sum_prod_type]
  have hA : spectralCompression oneFrame realObs = fun _ => 1 := by
    funext k
    cases k
    exact realObs_compression
  have hB : spectralCompression oneFrame (0 : OneAction) = fun _ => 0 := by
    funext k
    cases k
    exact zeroObs_compression
  simp [orderedActionSpectralRms, orderedFieldSpectralRms, hA, hB, scalar_eigenvalue, hn]

-- Hermitian-part extension is meaningful on a non-Hermitian observation.
example : spectralCompression oneFrame imaginaryObs () = 0 := by
  apply Subtype.ext
  ext i j
  have hi : i = 0 := Subsingleton.elim ..
  have hj : j = 0 := Subsingleton.elim ..
  subst i j
  simp [spectralCompression, oneFrame, actionMatrix, imaginaryObs, selfAdjointPart_apply_coe,
    Matrix.star_eq_conjTranspose, invOf_eq_inv]
  change (2 : ℂ)⁻¹ * Complex.I + 2⁻¹ * star Complex.I = 0
  have h : star Complex.I = -Complex.I := Complex.conj_I
  rw [h]
  ring
