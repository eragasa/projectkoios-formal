import ProjectKoios.BandGauge.Projection.OperatorModelComparison

/-! Synthetic controls for the finite fixed-frame comparison, not material evidence. -/

open scoped Matrix
open ProjectKoios.BandGauge.Alignment ProjectKoios.BandGauge.Projection

namespace ProjectKoios.Tests.OperatorModelComparison

private def frame : ComplexFrame (Fin 2) (Fin 1) := !![1; 0]

private def discarded : Matrix (Fin 2) (Fin 1) ℂ := !![0; Complex.I]

private lemma frame_orthonormal : IsOrthonormalFrame frame := by
  ext i j
  fin_cases i
  fin_cases j
  norm_num [IsOrthonormalFrame, frame, Matrix.mul_apply, Fin.sum_univ_two]

-- A concrete discarded action has nonzero imaginary amplitude and zero compressed block.
example : ∃ H : Matrix (Fin 2) (Fin 2) ℂ,
    H.IsHermitian ∧ compressOperator frame H = 0 ∧ H * frame = discarded ∧ H * frame ≠ 0 := by
  apply exists_isHermitian_compressOperator_eq_zero_mul_eq frame discarded frame_orthonormal
  · ext i j
    fin_cases i
    fin_cases j
    norm_num [frame, discarded, Matrix.mul_apply, Fin.sum_univ_two]
  · intro h
    have hh := congrArg (fun a : Matrix (Fin 2) (Fin 1) ℂ => (a 1 0).im) h
    norm_num [discarded] at hh

-- The observed squared norm counts imaginary action even when the real entries vanish.
example : ‖frameActionColumn (fun _ : Unit => frame)
    (fun _ => (!![0, -Complex.I; Complex.I, 0] : Matrix (Fin 2) (Fin 2) ℂ))‖ ^ 2 = 1 := by
  rw [norm_frameActionColumn_sq]
  norm_num [frame, Fin.sum_univ_two, Matrix.mul_apply]

-- The same active column twice gives identical predictions for two different coefficient choices.
example (H : Unit → Matrix (Fin 2) (Fin 2) ℂ) :
    ¬ Function.Injective
      (fixedFrameActionDesign (fun _ : Unit => frame) (fun _ : Bool => H) Finset.univ) := by
  rw [fixedFrameActionDesign_injective_iff]
  intro h
  let c0 : (Finset.univ : Finset Bool) := ⟨false, Finset.mem_univ _⟩
  let c1 : (Finset.univ : Finset Bool) := ⟨true, Finset.mem_univ _⟩
  have hsame : c0 = c1 := h.injective rfl
  exact Bool.false_ne_true (congrArg Subtype.val hsame)

-- Strict gain may occur when an added direction captures new target content.
example (y : ℝ) : ‖y - (⊥ : Submodule ℝ ℝ).starProjection y‖ ^ 2 =
    ‖(⊤ : Submodule ℝ ℝ).starProjection y - (⊥ : Submodule ℝ ℝ).starProjection y‖ ^ 2 := by
  rw [Submodule.norm_sub_starProjection_sq_eq_of_le (⊥ : Submodule ℝ ℝ) ⊤ bot_le]
  simp [Submodule.starProjection_top]

-- Candidate active-set sizes can be ordered without making any claim about their columns.
private def prefixChannels (n : ℕ) : Finset (Fin 31) := Finset.univ.filter (fun j => j.val < n)

example : prefixChannels 16 ⊆ prefixChannels 17 ∧ prefixChannels 17 ⊆ prefixChannels 21 ∧
    prefixChannels 21 ⊆ prefixChannels 24 ∧ prefixChannels 24 ⊆ prefixChannels 31 := by decide

end ProjectKoios.Tests.OperatorModelComparison
