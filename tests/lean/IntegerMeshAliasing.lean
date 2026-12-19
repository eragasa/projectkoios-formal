import ProjectKoios.BandGauge.Fourier.Support.IntegerMeshAliasing

/-! Exact controls for the C6 Nyquist pair and the off-mesh half-step witness. -/

open scoped BigOperators
open ProjectKoios.BandGauge.Fourier.Support

namespace ProjectKoios.Tests.IntegerMeshAliasing

example (j : ℤ) :
    integerLatticePhase (fun _ : Unit => (j : ℝ) / 6) (fun _ => 3) =
      integerLatticePhase (fun _ : Unit => (j : ℝ) / 6) (fun _ => -3) := by
  have h := integerLatticePhase_add_period_on_uniformMesh 6 (by decide)
    (fun _ : Unit => j) (fun _ => -3) (fun _ => 1)
  norm_num at h
  exact h

example : integerLatticePhase (fun _ : Unit => 1 / 12) (fun _ => 6) ≠
    integerLatticePhase (fun _ : Unit => 1 / 12) (fun _ => 0) := by
  obtain ⟨_, h₁, h₂⟩ := oneDimensional_uniformMesh_alias_separates_at_halfStep 6 (by decide)
  have hstep : (1 : ℝ) / (2 * ((6 : ℕ) : ℝ)) = 1 / 12 := by norm_num
  rw [hstep] at h₁ h₂
  norm_num at h₁ h₂
  rw [h₁, h₂]
  norm_num

end ProjectKoios.Tests.IntegerMeshAliasing
