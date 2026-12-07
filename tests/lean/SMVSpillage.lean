import ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Spillage

open scoped BigOperators ComplexConjugate Matrix

namespace ProjectKoios.Tests.SMVSpillage

open ProjectKoios.BandGauge.Alignment
open ProjectKoios.Papers.SouzaMarzariVanderbilt2001

private noncomputable def firstFrame : Matrix (Fin 2) (Fin 1) ℂ :=
  fun i _ => if i = 0 then 1 else 0

private noncomputable def secondFrame : Matrix (Fin 2) (Fin 1) ℂ :=
  fun i _ => if i = 1 then 1 else 0

private noncomputable def negativeFirstFrame : Matrix (Fin 2) (Fin 1) ℂ :=
  fun i _ => if i = 0 then -1 else 0

private noncomputable def zeroMeshFrame : Fin 1 → ComplexFrame (Fin 2) (Fin 1) :=
  fun _ _ _ => 0

private noncomputable def alternatingFrame : Fin 2 → ComplexFrame (Fin 2) (Fin 1) :=
  fun momentum => if momentum = 0 then firstFrame else secondFrame

private noncomputable def signGauge : Fin 2 → Matrix.unitaryGroup (Fin 1) ℂ :=
  fun momentum => if momentum = 0 then -1 else 1

private noncomputable def sameSubspaceFrame : Fin 2 → ComplexFrame (Fin 2) (Fin 1) :=
  fun momentum => if momentum = 0 then firstFrame else negativeFirstFrame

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

private lemma negativeFirstFrame_orthonormal : IsOrthonormalFrame negativeFirstFrame := by
  ext i j
  fin_cases i
  fin_cases j
  simp [negativeFirstFrame, Matrix.mul_apply]

private lemma alternatingFrame_orthonormal (momentum : Fin 2) :
    IsOrthonormalFrame (alternatingFrame momentum) := by
  fin_cases momentum
  · change IsOrthonormalFrame firstFrame
    exact firstFrame_orthonormal
  · change IsOrthonormalFrame secondFrame
    exact secondFrame_orthonormal

private lemma sameSubspaceFrame_orthonormal (momentum : Fin 2) :
    IsOrthonormalFrame (sameSubspaceFrame momentum) := by
  fin_cases momentum
  · change IsOrthonormalFrame firstFrame
    exact firstFrame_orthonormal
  · change IsOrthonormalFrame negativeFirstFrame
    exact negativeFirstFrame_orthonormal

-- Orthogonal rank-one coordinate lines spill by exactly one.
example : ProjectKoios.Matrix.frameSpillage firstFrame secondFrame = 1 := by
  simp [ProjectKoios.Matrix.frameSpillage, firstFrame, secondFrame, Matrix.mul_apply]

example : 0 ≤ ProjectKoios.Matrix.frameSpillage firstFrame secondFrame :=
  ProjectKoios.Matrix.frameSpillage_nonneg
    firstFrame secondFrame firstFrame_orthonormal secondFrame_orthonormal

-- A sign-changed frame has zero spillage because it represents the same line.
example : ProjectKoios.Matrix.frameSpillage firstFrame negativeFirstFrame = 0 := by
  simp [ProjectKoios.Matrix.frameSpillage, firstFrame, negativeFirstFrame, Matrix.mul_apply]

example :
    ProjectKoios.Matrix.frameSpillage firstFrame negativeFirstFrame = 0 ↔
      firstFrame * firstFrameᴴ = negativeFirstFrame * negativeFirstFrameᴴ :=
  ProjectKoios.Matrix.frameSpillage_eq_zero_iff_projector_eq
    firstFrame negativeFirstFrame firstFrame_orthonormal negativeFirstFrame_orthonormal

-- The projector-complement trace gives the same exact value.
example :
    (Matrix.trace
      (frameProjector firstFrame * (1 - frameProjector secondFrame))).re = 1 := by
  change (Matrix.trace
    ((firstFrame * firstFrameᴴ) * (1 - secondFrame * secondFrameᴴ))).re = 1
  rw [← ProjectKoios.Matrix.frameSpillage_eq_re_trace_projector_mul_complement
    firstFrame secondFrame firstFrame_orthonormal secondFrame_orthonormal]
  simp [ProjectKoios.Matrix.frameSpillage, firstFrame, secondFrame, Matrix.mul_apply]

-- The paper adapter preserves the source orientation from k to k+b.
example :
    ProjectKoios.Papers.SouzaMarzariVanderbilt2001.neighborSpillage
      (fun q : ℤ => if q = 0 then firstFrame else secondFrame) 0 1 = 1 := by
  simp [ProjectKoios.Papers.SouzaMarzariVanderbilt2001.neighborSpillage,
    ProjectKoios.Papers.SouzaMarzariVanderbilt2001.neighborOverlap,
    firstFrame, secondFrame, Matrix.mul_apply]

-- A one-point exact control confirms the normalization.
-- Its zero frame also confirms that equation (8) needs no orthogonality.
example :
    finiteGaugeInvariantSpread ({0} : Finset (Fin 1)) (fun _ => 2) zeroMeshFrame = 2 := by
  simp [finiteGaugeInvariantSpread, neighborOverlap, zeroMeshFrame, Matrix.mul_apply]

-- Equation (8) rewrites the finite functional as a weighted sum of named local spillages.
example (displacements : Finset (ZMod 2)) (weight : ZMod 2 → ℝ)
    (frame : ZMod 2 → ComplexFrame (Fin 2) (Fin 1)) :
    ProjectKoios.Papers.SouzaMarzariVanderbilt2001.finiteGaugeInvariantSpread
        displacements weight frame =
      (Fintype.card (ZMod 2) : ℝ)⁻¹ *
        ∑ momentum, ∑ displacement ∈ displacements,
          weight displacement *
            ProjectKoios.Papers.SouzaMarzariVanderbilt2001.neighborSpillage
              frame momentum displacement :=
  finiteGaugeInvariantSpread_eq_weighted_neighborSpillage displacements weight frame

-- The paper-level local spillage inherits the reusable nonnegativity result.
example : 0 ≤ neighborSpillage alternatingFrame 0 1 :=
  neighborSpillage_nonneg alternatingFrame 0 1
    (alternatingFrame_orthonormal 0) (alternatingFrame_orthonormal 1)

-- Zero local spillage identifies equal projectors rather than equal frame matrices.
example : neighborSpillage sameSubspaceFrame 0 1 = 0 := by
  simp [neighborSpillage, neighborOverlap, sameSubspaceFrame,
    firstFrame, negativeFirstFrame, Matrix.mul_apply]

example :
    frameProjector (sameSubspaceFrame 0) = frameProjector (sameSubspaceFrame (0 + 1)) := by
  apply (neighborSpillage_eq_zero_iff_projector_eq sameSubspaceFrame 0 1
    (sameSubspaceFrame_orthonormal 0) (sameSubspaceFrame_orthonormal (0 + 1))).mp
  simp [neighborSpillage, neighborOverlap, sameSubspaceFrame,
    firstFrame, negativeFirstFrame, Matrix.mul_apply]

-- A nontrivial endpoint sign change preserves the exact local spillage.
example :
    neighborSpillage (compositeGaugeAction signGauge alternatingFrame) 0 1 = 1 := by
  rw [neighborSpillage_compositeGaugeAction signGauge alternatingFrame 0 1
    (alternatingFrame_orthonormal 0) (alternatingFrame_orthonormal 1)]
  simp [neighborSpillage, neighborOverlap, alternatingFrame,
    firstFrame, secondFrame, Matrix.mul_apply]

-- Direct evaluation gives the same nonzero finite value before and after the sign gauge.
example :
    finiteGaugeInvariantSpread ({1} : Finset (Fin 2)) (fun _ => 1) alternatingFrame = 1 := by
  simp [finiteGaugeInvariantSpread, neighborOverlap, alternatingFrame,
    firstFrame, secondFrame, Matrix.mul_apply]

example :
    0 ≤ finiteGaugeInvariantSpread ({1} : Finset (Fin 2)) (fun _ => 1) alternatingFrame := by
  apply finiteGaugeInvariantSpread_nonneg
  · intro displacement hdisplacement
    simp
  · exact alternatingFrame_orthonormal

-- The weight-sign hypothesis is necessary for arbitrary supplied finite stencils.
example :
    finiteGaugeInvariantSpread ({1} : Finset (Fin 2)) (fun _ => -1) alternatingFrame = -1 := by
  simp [finiteGaugeInvariantSpread, neighborOverlap, alternatingFrame,
    firstFrame, secondFrame, Matrix.mul_apply]

example :
    finiteGaugeInvariantSpread ({1} : Finset (Fin 2)) (fun _ => 1)
        (compositeGaugeAction signGauge alternatingFrame) = 1 := by
  simp [finiteGaugeInvariantSpread, neighborOverlap, compositeGaugeAction,
    rightUnitaryFrame, signGauge, alternatingFrame,
    firstFrame, secondFrame, Matrix.mul_apply]

-- The theorem identifies the two complete weighted finite functionals.
example :
    finiteGaugeInvariantSpread ({1} : Finset (Fin 2)) (fun _ => 1)
        (compositeGaugeAction signGauge alternatingFrame) =
      finiteGaugeInvariantSpread ({1} : Finset (Fin 2)) (fun _ => 1) alternatingFrame := by
  exact finiteGaugeInvariantSpread_compositeGaugeAction
    ({1} : Finset (Fin 2)) (fun _ => 1) signGauge alternatingFrame
      alternatingFrame_orthonormal

end ProjectKoios.Tests.SMVSpillage
