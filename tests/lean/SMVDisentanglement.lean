import ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Disentanglement

open scoped BigOperators ComplexOrder Matrix

namespace ProjectKoios.Tests.SMVDisentanglement

open ProjectKoios.BandGauge.Alignment
open ProjectKoios.Papers.SouzaMarzariVanderbilt2001

abbrev Ambient := Fin 2
abbrev Retained := Fin 1
abbrev Momentum := Fin 1

private def firstFrame : ComplexFrame Ambient Retained := fun i _ =>
  if i = 0 then 1 else 0

private def secondFrame : ComplexFrame Ambient Retained := fun i _ =>
  if i = 1 then 1 else 0

private lemma firstFrame_orthonormal : IsOrthonormalFrame firstFrame := by
  ext i j
  fin_cases i
  fin_cases j
  simp [firstFrame, Matrix.mul_apply]

private lemma secondFrame_orthonormal : IsOrthonormalFrame secondFrame := by
  ext i j
  fin_cases i
  fin_cases j
  simp [secondFrame, Matrix.mul_apply]

private def previousFrame (_ : Momentum) : ComplexFrame Ambient Retained := firstFrame

example :
    frozenNeighborSpillage ({0} : Finset Momentum) (fun _ => 1) previousFrame 0 firstFrame = 0 := by
  simp [frozenNeighborSpillage, ProjectKoios.Matrix.frameSpillage, previousFrame,
    firstFrame, Matrix.mul_apply]

example :
    frozenNeighborSpillage ({0} : Finset Momentum) (fun _ => 1)
      previousFrame 0 secondFrame = 1 := by
  simp [frozenNeighborSpillage, ProjectKoios.Matrix.frameSpillage, previousFrame,
    firstFrame, secondFrame, Matrix.mul_apply]

example :
    frozenNeighborObjective ({0} : Finset Momentum) (fun _ => 1) previousFrame 0 firstFrame =
      frozenNeighborSpillage ({0} : Finset Momentum) (fun _ => 1) previousFrame 0 firstFrame := by
  apply frozenNeighborObjective_eq_frozenNeighborSpillage
  · exact firstFrame_orthonormal
  · intro displacement _
    exact firstFrame_orthonormal

example :
    (frozenNeighborOperator ({0} : Finset Momentum) (fun _ => 1) previousFrame 0).PosSemidef := by
  apply frozenNeighborOperator_posSemidef
  simp

example :
    frozenNeighborSpillage ({0} : Finset Momentum) (fun _ => 1) previousFrame 0
        (leadingFrozenNeighborFrame ({0} : Finset Momentum) (fun _ => 1)
          previousFrame 0 (by omega)) =
      1 - frozenNeighborLeadingEigenvalueSum ({0} : Finset Momentum) (fun _ => 1)
        previousFrame 0 (by omega) := by
  simpa using leadingFrozenNeighborFrame_weighted_spillage
    ({0} : Finset Momentum) (fun _ => 1) previousFrame 0 (by omega)
    (by simp) (by
      intro displacement _
      exact firstFrame_orthonormal)

example :
    frozenNeighborSpillage ({0} : Finset Momentum) (fun _ => 1) previousFrame 0
      (leadingFrozenNeighborFrame ({0} : Finset Momentum) (fun _ => 1)
        previousFrame 0 (by omega)) = 0 := by
  let leading := leadingFrozenNeighborFrame ({0} : Finset Momentum) (fun _ => 1)
    previousFrame 0 (by omega)
  have hleading : IsOrthonormalFrame leading :=
    leadingFrozenNeighborFrame_isOrthonormal ({0} : Finset Momentum) (fun _ => 1)
      previousFrame 0 (by omega)
  have hle : frozenNeighborSpillage ({0} : Finset Momentum) (fun _ => 1)
      previousFrame 0 leading ≤ 0 := by
    simpa [leading, frozenNeighborSpillage, ProjectKoios.Matrix.frameSpillage, previousFrame,
      firstFrame, Matrix.mul_apply] using
      leadingFrozenNeighborFrame_minimizes_weighted_spillage
        ({0} : Finset Momentum) (fun _ => 1) previousFrame 0 (by omega)
        (by simp) (by
          intro displacement _
          exact firstFrame_orthonormal) firstFrame firstFrame_orthonormal
  have hnonneg : 0 ≤ frozenNeighborSpillage ({0} : Finset Momentum) (fun _ => 1)
      previousFrame 0 leading := by
    rw [frozenNeighborSpillage]
    apply Finset.sum_nonneg
    intro displacement hdisplacement
    exact mul_nonneg (by simp) (ProjectKoios.Matrix.frameSpillage_nonneg
      leading (previousFrame (0 + displacement)) hleading firstFrame_orthonormal)
  change frozenNeighborSpillage ({0} : Finset Momentum) (fun _ => 1)
    previousFrame 0 leading = 0
  exact le_antisymm hle hnonneg

example :
    frozenNeighborSpillage ({0} : Finset Momentum) (fun _ => 1) previousFrame 0
        (leadingFrozenNeighborFrame ({0} : Finset Momentum) (fun _ => 1)
          previousFrame 0 (by omega)) ≤
      frozenNeighborSpillage ({0} : Finset Momentum) (fun _ => 1) previousFrame 0
        secondFrame := by
  exact leadingFrozenNeighborFrame_minimizes_weighted_spillage
    ({0} : Finset Momentum) (fun _ => 1) previousFrame 0 (by omega)
    (by simp) (by
      intro displacement _
      exact firstFrame_orthonormal) secondFrame secondFrame_orthonormal

-- A neighboring orthonormal frame can lose rank when compressed into a different current window.
example : ¬IsOrthonormalFrame (secondFrameᴴ * firstFrame) := by
  intro h
  have hEntry := congrArg (fun M : Matrix Retained Retained ℂ => M 0 0) h
  norm_num [firstFrame, secondFrame, Matrix.mul_apply] at hEntry

-- Zero retained rank is an empty spectral sum, not an implicit positive-band-count assumption.
example (matrix : Matrix Ambient Ambient ℂ) (hmatrix : matrix.IsHermitian) :
    (Matrix.trace
      ((ProjectKoios.Matrix.leadingEigenframe (rank := 0) matrix hmatrix (by simp))ᴴ * matrix *
        ProjectKoios.Matrix.leadingEigenframe (rank := 0) matrix hmatrix (by simp))).re = 0 := by
  simpa using ProjectKoios.Matrix.leadingEigenframe_score
    (rank := 0) matrix hmatrix (by simp)

-- Empty neighbor inventories are total exact values, not authenticated physical stencils.
example (candidate : ComplexFrame Ambient Retained) :
    frozenNeighborSpillage (∅ : Finset Momentum) (fun _ => 1) previousFrame 0 candidate = 0 := by
  simp [frozenNeighborSpillage]

end ProjectKoios.Tests.SMVDisentanglement
