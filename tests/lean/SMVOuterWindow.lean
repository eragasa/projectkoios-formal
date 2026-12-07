import ProjectKoios.Papers.SouzaMarzariVanderbilt2001.OuterWindow

open scoped BigOperators ComplexOrder Matrix

namespace ProjectKoios.Tests.SMVOuterWindow

open ProjectKoios.BandGauge.Alignment
open ProjectKoios.Papers.SouzaMarzariVanderbilt2001

private def outer : Matrix (Fin 3) (Fin 2) ℂ := fun i j => if i.val = j.val then 1 else 0
private def neighbor : Matrix (Fin 3) (Fin 1) ℂ := fun i _ => if i = 1 then 1 else 0
private def previous (_ : Fin 1) := neighbor

private lemma outer_orthonormal : IsOrthonormalFrame outer := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [outer, Matrix.mul_apply, Fin.sum_univ_succ]

private lemma neighbor_orthonormal : IsOrthonormalFrame neighbor := by
  ext i j
  fin_cases i
  fin_cases j
  simp [neighbor, Matrix.mul_apply]

private lemma neighbor_contained :
    LinearMap.range neighbor.mulVecLin ≤ LinearMap.range outer.mulVecLin := by
  apply (ProjectKoios.Matrix.range_mulVecLin_le_iff_projector_mul_eq
    outer outer_orthonormal neighbor).mpr
  ext i j
  fin_cases i <;> fin_cases j <;> simp [outer, neighbor, Matrix.mul_apply, Fin.sum_univ_succ]

-- A genuinely rectangular current window: D=3, W=2, N=1.
example : outerWindowNeighborOperator outer ({0} : Finset (Fin 1)) (fun _ => 1)
    previous 0 = !![0, 0; 0, 1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [outerWindowNeighborOperator, frozenNeighborOperator, frameProjector, previous,
      outer, neighbor, Matrix.mul_apply, Fin.sum_univ_succ]

example : IsOrthonormalFrame
    (leadingOuterWindowFrame outer ({0} : Finset (Fin 1)) (fun _ => 1) previous 0 (by omega)) :=
  leadingOuterWindowFrame_isOrthonormal outer outer_orthonormal _ _ _ _ _

example : LinearMap.range
    (leadingOuterWindowFrame outer ({0} : Finset (Fin 1)) (fun _ => 1)
      previous 0 (by omega)).mulVecLin ≤ LinearMap.range outer.mulVecLin :=
  leadingOuterWindowFrame_range_le outer _ _ _ _ _

example : frozenNeighborSpillage ({0} : Finset (Fin 1)) (fun _ => 1) previous 0
    (leadingOuterWindowFrame outer ({0} : Finset (Fin 1)) (fun _ => 1)
      previous 0 (by omega)) = 0 := by
  have hlead := leadingOuterWindowFrame_isOrthonormal outer outer_orthonormal
    ({0} : Finset (Fin 1)) (fun _ => 1) previous 0 (by omega)
  have hle := leadingOuterWindowFrame_minimizes_weighted_spillage outer outer_orthonormal
    ({0} : Finset (Fin 1)) (fun _ => 1) previous 0 (by omega) (by simp)
    (by intro _ _; exact neighbor_orthonormal) neighbor neighbor_orthonormal neighbor_contained
  have hz : frozenNeighborSpillage ({0} : Finset (Fin 1)) (fun _ => 1)
      previous 0 neighbor = 0 := by
    simp [frozenNeighborSpillage, ProjectKoios.Matrix.frameSpillage, previous,
      neighbor, Matrix.mul_apply]
  rw [hz] at hle
  apply le_antisymm hle
  simpa [frozenNeighborSpillage, previous] using ProjectKoios.Matrix.frameSpillage_nonneg
    _ neighbor hlead neighbor_orthonormal

example : frozenNeighborSpillage ({0} : Finset (Fin 1)) (fun _ => 1) previous 0
    (leadingOuterWindowFrame outer ({0} : Finset (Fin 1)) (fun _ => 1)
      previous 0 (by omega)) = 1 -
    outerWindowLeadingEigenvalueSum outer ({0} : Finset (Fin 1)) (fun _ => 1)
      previous 0 (by omega) := by
  simpa using leadingOuterWindowFrame_weighted_spillage outer outer_orthonormal
    ({0} : Finset (Fin 1)) (fun _ => 1) previous 0 (by omega)
    (by intro _ _; exact neighbor_orthonormal)

-- Entry form binds the represented operator, rather than merely naming equation (21).
example (i j : Fin 2) :
    outerWindowNeighborOperator outer ({0} : Finset (Fin 1)) (fun _ => 1) previous 0 i j =
      inner ℂ (WithLp.toLp 2 (outerᵀ i) : EuclideanSpace ℂ (Fin 3))
        (WithLp.toLp 2
          ((frozenNeighborOperator ({0} : Finset (Fin 1)) (fun _ => 1) previous 0 * outer)ᵀ j)) :=
  outerWindowNeighborOperator_apply outer _ _ _ _ _ _

-- The algebraic generic bound also permits an arbitrary Hermitian, nonpositive ambient operator.
example (A : Matrix (Fin 3) (Fin 3) ℂ) (hA : A.IsHermitian) :
    (Matrix.trace (neighborᴴ * A * neighbor)).re ≤
      (Matrix.trace ((outer * ProjectKoios.Matrix.leadingEigenframe (rank := 1) (outerᴴ * A * outer)
        (Matrix.isHermitian_conjTranspose_mul_mul outer hA) (by simp))ᴴ * A *
      (outer * ProjectKoios.Matrix.leadingEigenframe (rank := 1) (outerᴴ * A * outer)
        (Matrix.isHermitian_conjTranspose_mul_mul outer hA) (by simp)))).re :=
  ProjectKoios.Matrix.re_trace_compression_le_lifted_leadingEigenframe A hA outer
    outer_orthonormal (by simp) neighbor neighbor_orthonormal neighbor_contained

-- Ties at a zero operator do not prevent feasibility or a zero objective.
example : frozenNeighborSpillage ({0} : Finset (Fin 1)) (fun _ => 0) previous 0
    (leadingOuterWindowFrame outer ({0} : Finset (Fin 1)) (fun _ => 0)
      previous 0 (by omega)) = 0 := by
  simp [frozenNeighborSpillage]

example : frozenNeighborSpillage (∅ : Finset (Fin 1)) (fun _ => 1) previous 0
    (leadingOuterWindowFrame outer (∅ : Finset (Fin 1)) (fun _ => 1)
      previous 0 (by omega)) = 0 := by
  simp [frozenNeighborSpillage]

example (previousZero : Fin 1 → Matrix (Fin 3) (Fin 0) ℂ) :
    frozenNeighborSpillage ({0} : Finset (Fin 1)) (fun _ => 1) previousZero 0
      (leadingOuterWindowFrame outer ({0} : Finset (Fin 1)) (fun _ => 1)
        previousZero 0 (by simp)) = 0 := by
  simp [frozenNeighborSpillage, ProjectKoios.Matrix.frameSpillage]

example (emptyOuter : Matrix (Fin 0) (Fin 0) ℂ)
    (emptyPrevious : Fin 1 → Matrix (Fin 0) (Fin 0) ℂ) :
    IsOrthonormalFrame (leadingOuterWindowFrame emptyOuter (∅ : Finset (Fin 1))
      (fun _ => 1) emptyPrevious 0 (by simp)) := by
  apply leadingOuterWindowFrame_isOrthonormal
  ext i
  exact Fin.elim0 i

-- Range containment alone does not make B B-star the outer projector when B is not isometric.
private def nonIsometric : Matrix (Fin 1) (Fin 1) ℂ := !![2]

example : LinearMap.range nonIsometric.mulVecLin ≤ LinearMap.range nonIsometric.mulVecLin ∧
    (nonIsometric * nonIsometricᴴ) * nonIsometric ≠ nonIsometric := by
  constructor
  · exact le_rfl
  · intro h
    have he := congrArg (fun M : Matrix (Fin 1) (Fin 1) ℂ => M 0 0) h
    norm_num [nonIsometric, Matrix.mul_apply, Matrix.vecMul, dotProduct,
      Matrix.conjTranspose_apply] at he

private def current : Matrix (Fin 2) (Fin 1) ℂ := fun i _ => if i = 0 then 1 else 0
private noncomputable def tilted : Matrix (Fin 2) (Fin 1) ℂ := fun i _ =>
  ((if i = 0 then 3 / 5 else 4 / 5 : ℝ) : ℂ)
private noncomputable def tiltedPrevious (_ : Fin 1) := tilted

private lemma current_orthonormal : IsOrthonormalFrame current := by
  ext i j
  fin_cases i
  fin_cases j
  simp [current, Matrix.mul_apply]

private lemma tilted_orthonormal : IsOrthonormalFrame tilted := by
  ext i j
  fin_cases i
  fin_cases j
  norm_num [tilted, Matrix.mul_apply]

-- A frozen neighbor may lie outside the current window; its separate compression loses norm.
example : ¬IsOrthonormalFrame (currentᴴ * tilted) := by
  intro h
  have he := congrArg (fun M : Matrix (Fin 1) (Fin 1) ℂ => M 0 0) h
  norm_num [current, tilted, Matrix.mul_apply] at he

example : outerWindowNeighborOperator current ({0} : Finset (Fin 1)) (fun _ => 1)
    tiltedPrevious 0 0 0 = 9 / 25 := by
  norm_num [outerWindowNeighborOperator, frozenNeighborOperator, frameProjector,
    tiltedPrevious, current, tilted, Matrix.mul_apply]

example : frozenNeighborSpillage ({0} : Finset (Fin 1)) (fun _ => 1)
    tiltedPrevious 0 current = 16 / 25 := by
  norm_num [frozenNeighborSpillage, ProjectKoios.Matrix.frameSpillage,
    tiltedPrevious, current, tilted, Matrix.mul_apply, Complex.normSq_apply]

-- The constrained comparison works without requiring tilted to belong to the current window.
example : frozenNeighborSpillage ({0} : Finset (Fin 1)) (fun _ => 1) tiltedPrevious 0
    (leadingOuterWindowFrame current ({0} : Finset (Fin 1)) (fun _ => 1)
      tiltedPrevious 0 (by simp)) ≤ 16 / 25 := by
  have h := leadingOuterWindowFrame_minimizes_weighted_spillage current current_orthonormal
    ({0} : Finset (Fin 1)) (fun _ => 1) tiltedPrevious 0 (by simp) (by simp)
    (by intro _ _; exact tilted_orthonormal) current current_orthonormal le_rfl
  convert h using 1
  norm_num [frozenNeighborSpillage, ProjectKoios.Matrix.frameSpillage,
    tiltedPrevious, current, tilted, Matrix.mul_apply, Complex.normSq_apply]

-- Projected eigenvectors are not ambient eigenvectors when the current range is not invariant.
example : frozenNeighborOperator ({0} : Finset (Fin 1)) (fun _ => 1) tiltedPrevious 0 * current ≠
    current * outerWindowNeighborOperator current ({0} : Finset (Fin 1)) (fun _ => 1)
      tiltedPrevious 0 := by
  intro h
  have he := congrArg (fun M : Matrix (Fin 2) (Fin 1) ℂ => M 1 0) h
  norm_num [outerWindowNeighborOperator, frozenNeighborOperator, frameProjector,
    tiltedPrevious, current, tilted, Matrix.mul_apply] at he

end ProjectKoios.Tests.SMVOuterWindow
