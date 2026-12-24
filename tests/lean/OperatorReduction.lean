import ProjectKoios.OperatorReduction.FrameRepresentation
import ProjectKoios.BandGauge.Alignment.FiniteFrame
import Physlib.QuantumMechanics.HilbertSpaces.FiniteTarget.Basic

open scoped InnerProductSpace Matrix ComplexConjugate
open ProjectKoios.OperatorReduction

-- Public raw-matrix contracts: only the actually contracted labels are finite.
-- These clients deliberately supply no unused equality, geometry or finiteness instances.
namespace RawMatrixContracts

open ProjectKoios.BandGauge.Alignment

example {Ambient Retained : Type*} (frame : Matrix Ambient Retained ℂ) :
    ComplexFrame Ambient Retained := frame

example {Ambient Retained : Type*} [Fintype Retained]
    (frame : ComplexFrame Ambient Retained) :
    (frameProjector frame).IsHermitian :=
  frameProjector_isHermitian frame

example {Ambient Retained : Type*} [Fintype Ambient]
    (frame : ComplexFrame Ambient Retained) (operator : Matrix Ambient Ambient ℂ)
    (hoperator : operator.IsHermitian) :
    (compressOperator frame operator).IsHermitian :=
  compressOperator_isHermitian frame operator hoperator

example {Ambient Retained : Type*} [Fintype Ambient] [Fintype Retained]
    (frame : ComplexFrame Ambient Retained) (operator : Matrix Ambient Ambient ℂ) :
    reconstructCompressedOperator frame operator =
      frameProjector frame * operator * frameProjector frame :=
  reconstructCompressedOperator_eq_projector_sandwich frame operator

example {Ambient Retained : Type*} [Fintype Retained] [DecidableEq Retained]
    (frame : ComplexFrame Ambient Retained) (gauge : Matrix.unitaryGroup Retained ℂ) :
    frameProjector (rightUnitaryFrame frame gauge) = frameProjector frame :=
  frameProjector_rightUnitaryFrame frame gauge

end RawMatrixContracts

-- Exact model controls, not retained calculation or runtime evidence.
private noncomputable def realFrame :
    FiniteRealFrame (⊤ : Submodule ℝ (EuclideanSpace ℝ (Fin 2))) (Fin 2) where
  embedding := LinearIsometry.id
  range_eq := LinearMap.range_id

private noncomputable def complexPhysicalFrame :
    FiniteComplexFrame
      (⊤ : Submodule ℂ (QuantumMechanics.FiniteHilbertSpace (Fin 2))) (Fin 2) where
  embedding := QuantumMechanics.FiniteHilbertSpace.isometryEquivEuclidean.symm.toLinearIsometry
  range_eq := LinearMap.range_eq_top.mpr
    QuantumMechanics.FiniteHilbertSpace.isometryEquivEuclidean.symm.surjective

private noncomputable def negativeGauge :
    EuclideanSpace ℂ (Fin 2) ≃ₗᵢ[ℂ] EuclideanSpace ℂ (Fin 2) :=
  LinearIsometryEquiv.neg ℂ

private noncomputable def negativePhysicalFrame :=
  complexPhysicalFrame.rightGauge negativeGauge

-- The right action is precomposition; the negative gauge changes every represented state's sign.
example (i : Fin 2) : negativePhysicalFrame.state i = -complexPhysicalFrame.state i := by
  rfl

example : negativePhysicalFrame.embedding.toLinearMap.range =
    complexPhysicalFrame.embedding.toLinearMap.range :=
  complexPhysicalFrame.rightGauge_embedding_range negativeGauge

-- Existence and uniqueness require no finite-dimensional or complete ambient state space.
example {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {S : Submodule ℂ H} (frame other : FiniteComplexFrame S (Fin 2)) :
    ∃! gauge : EuclideanSpace ℂ (Fin 2) ≃ₗᵢ[ℂ] EuclideanSpace ℂ (Fin 2),
      other.embedding = frame.embedding.comp gauge.toLinearIsometry :=
  frame.existsUnique_gaugeBetween other

example : negativePhysicalFrame.coordinateMatrix
      (QuantumMechanics.FiniteHilbertSpace.basisFun (Fin 2)) =
    complexPhysicalFrame.coordinateMatrix
        (QuantumMechanics.FiniteHilbertSpace.basisFun (Fin 2)) *
      FiniteFrame.retainedGaugeMatrix negativeGauge :=
  complexPhysicalFrame.coordinateMatrix_rightGauge _ negativeGauge

example : FiniteFrame.retainedGaugeMatrix
      (complexPhysicalFrame.gaugeBetween negativePhysicalFrame) =
    (complexPhysicalFrame.coordinateMatrix
      (QuantumMechanics.FiniteHilbertSpace.basisFun (Fin 2)))ᴴ *
      negativePhysicalFrame.coordinateMatrix
        (QuantumMechanics.FiniteHilbertSpace.basisFun (Fin 2)) :=
  complexPhysicalFrame.retainedGaugeMatrix_gaugeBetween negativePhysicalFrame _

-- Integrated boundary replay: zero retained rank and the full (not only negative) action order.
example {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    {S : Submodule ℝ H} (frame other : FiniteRealFrame S (Fin 0)) :
    ∃! gauge : EuclideanSpace ℝ (Fin 0) ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin 0),
      other.embedding = frame.embedding.comp gauge.toLinearIsometry :=
  frame.existsUnique_gaugeBetween other

example {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {S : Submodule ℂ H} (frame : FiniteComplexFrame S (Fin 2))
    (gauge₁ gauge₂ : EuclideanSpace ℂ (Fin 2) ≃ₗᵢ[ℂ] EuclideanSpace ℂ (Fin 2)) :
    (frame.rightGauge gauge₁).rightGauge gauge₂ =
      frame.rightGauge (gauge₂.trans gauge₁) :=
  frame.rightGauge_trans gauge₁ gauge₂

-- A raw matrix does not supply the semantic frame's isometry and selected-range contract.
example : True := by
  fail_if_success
    have bad : FiniteRealFrame (⊤ : Submodule ℝ (EuclideanSpace ℝ (Fin 2))) (Fin 2) :=
      (1 : Matrix (Fin 2) (Fin 2) ℝ)
  trivial

-- The isometric embedding alone cannot be bound to the wrong retained subspace.
example : (LinearIsometry.id : EuclideanSpace ℝ (Fin 2) →ₗᵢ[ℝ]
    EuclideanSpace ℝ (Fin 2)).toLinearMap.range ≠ ⊥ := by
  change (LinearMap.id : EuclideanSpace ℝ (Fin 2) →ₗ[ℝ]
    EuclideanSpace ℝ (Fin 2)).range ≠ ⊥
  rw [LinearMap.range_id]
  exact top_ne_bot

example (i : Fin 2) : ‖realFrame.state i‖ = 1 := realFrame.norm_state i

example : Orthonormal ℝ realFrame.state := realFrame.orthonormal_state

example : Submodule.span ℝ (Set.range realFrame.state) = ⊤ := realFrame.span_state

-- No finite-dimensional hypothesis on the ambient state space is needed for finite retained rank.
example {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {S : Submodule ℂ H} (frame : FiniteComplexFrame S (Fin 2)) :
    Module.finrank ℂ S = 2 := by
  simpa using frame.finrank_retainedSpace

example (i : Fin 2) : complexPhysicalFrame.state i =
    QuantumMechanics.FiniteHilbertSpace.basisFun (Fin 2) i := by
  rfl

example (i : Fin 2) : ‖complexPhysicalFrame.state i‖ = 1 :=
  complexPhysicalFrame.norm_state i

example : (complexPhysicalFrame.coordinateMatrix
    (QuantumMechanics.FiniteHilbertSpace.basisFun (Fin 2)))ᴴ *
    complexPhysicalFrame.coordinateMatrix
      (QuantumMechanics.FiniteHilbertSpace.basisFun (Fin 2)) = 1 :=
  complexPhysicalFrame.coordinateMatrix_conjTranspose_mul_self _

example : ProjectKoios.BandGauge.Alignment.IsOrthonormalFrame
    (complexPhysicalFrame.coordinateMatrix
      (QuantumMechanics.FiniteHilbertSpace.basisFun (Fin 2))) :=
  complexPhysicalFrame.coordinateMatrix_conjTranspose_mul_self _

-- The existing mathematical compression API now has an exact scientific-state representation binding.
example (operator : QuantumMechanics.FiniteHilbertSpace (Fin 2) →ₗ[ℂ]
    QuantumMechanics.FiniteHilbertSpace (Fin 2)) :
    ProjectKoios.BandGauge.Alignment.compressOperator
        (complexPhysicalFrame.coordinateMatrix
          (QuantumMechanics.FiniteHilbertSpace.basisFun (Fin 2)))
        (LinearMap.toMatrix
          (QuantumMechanics.FiniteHilbertSpace.basisFun (Fin 2)).toBasis
          (QuantumMechanics.FiniteHilbertSpace.basisFun (Fin 2)).toBasis operator) =
      complexPhysicalFrame.retainedOperatorMatrix operator :=
  (complexPhysicalFrame.retainedOperatorMatrix_eq_coordinate_compression _ operator).symm

example (operator : QuantumMechanics.FiniteHilbertSpace (Fin 2) →ₗ[ℂ]
    QuantumMechanics.FiniteHilbertSpace (Fin 2)) (i j : Fin 2) :
    complexPhysicalFrame.retainedOperatorMatrix operator i j =
      inner ℂ (complexPhysicalFrame.state i) (operator (complexPhysicalFrame.state j)) :=
  complexPhysicalFrame.retainedOperatorMatrix_apply operator i j

-- Choosing different ambient coordinates must not redefine the actual frame states or subspace.
private noncomputable def swappedBasis : OrthonormalBasis (Fin 2) ℝ
    (EuclideanSpace ℝ (Fin 2)) :=
  (EuclideanSpace.basisFun (Fin 2) ℝ).reindex (Equiv.swap 0 1)

example : realFrame.coordinateMatrix swappedBasis ≠
    realFrame.coordinateMatrix (EuclideanSpace.basisFun (Fin 2) ℝ) := by
  intro h
  have hentry := congrArg (fun M => M 0 0) h
  simp only [FiniteFrame.coordinateMatrix_apply, OrthonormalBasis.repr_apply_apply] at hentry
  change inner ℝ (swappedBasis 0) ((EuclideanSpace.basisFun (Fin 2) ℝ) 0) =
    inner ℝ ((EuclideanSpace.basisFun (Fin 2) ℝ) 0)
      ((EuclideanSpace.basisFun (Fin 2) ℝ) 0) at hentry
  have hswap : swappedBasis 0 = (EuclideanSpace.basisFun (Fin 2) ℝ) 1 := by
    simp [swappedBasis, OrthonormalBasis.reindex_apply]
  rw [hswap] at hentry
  simp [EuclideanSpace.inner_single_left] at hentry

private noncomputable def emptyFrame :
    FiniteRealFrame (⊤ : Submodule ℝ (EuclideanSpace ℝ (Fin 0))) (Fin 0) where
  embedding := LinearIsometry.id
  range_eq := LinearMap.range_id

example : Module.finrank ℝ (⊤ : Submodule ℝ (EuclideanSpace ℝ (Fin 0))) = 0 :=
  emptyFrame.finrank_retainedSpace

example : emptyFrame.coordinateMatrix (EuclideanSpace.basisFun (Fin 0) ℝ) =
    (0 : Matrix (Fin 0) (Fin 0) ℝ) := by
  ext i
  exact Fin.elim0 i

-- Native interoperability keeps the existing representation and works at empty retained rank too.
example : FiniteFrame.ofOrthonormalBasis realFrame.toOrthonormalBasis = realFrame :=
  realFrame.ofOrthonormalBasis_toOrthonormalBasis

example : (FiniteFrame.ofOrthonormalBasis emptyFrame.toOrthonormalBasis).toOrthonormalBasis =
    emptyFrame.toOrthonormalBasis :=
  FiniteFrame.toOrthonormalBasis_ofOrthonormalBasis _

example : FiniteDimensional ℂ (⊤ : Submodule ℂ
    (QuantumMechanics.FiniteHilbertSpace (Fin 2))) :=
  complexPhysicalFrame.finiteDimensional_retainedSpace

-- The finite ambient basis itself supplies the old Gram theorem's instance; its signature is kept.
example {H I A : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [Fintype I] [DecidableEq I] [Fintype A] [DecidableEq A]
    {S : Submodule ℂ H} (frame : FiniteComplexFrame S I) (b : OrthonormalBasis A ℂ H) :
    (frame.coordinateMatrix b)ᴴ * frame.coordinateMatrix b = 1 := by
  let := b.toBasis.finiteDimensional_of_finite
  exact frame.coordinateMatrix_conjTranspose_mul_self b

-- A proper retained subspace: one non-real state in a two-dimensional parent, not a basis change.
namespace ProperComplexReduction

private noncomputable def v (_ : Fin 1) : EuclideanSpace ℂ (Fin 2) :=
  Complex.I • EuclideanSpace.basisFun (Fin 2) ℂ 0

private lemma hv : Orthonormal ℂ v := by
  rw [orthonormal_subsingleton_iff]
  intro i
  simp [v, norm_smul]

private noncomputable def properSpace : Submodule ℂ (EuclideanSpace ℂ (Fin 2)) := by
  classical
  exact Submodule.span ℂ ((Finset.univ : Finset (Fin 1)).image v : Set _)

private noncomputable def properFrame :
    FiniteComplexFrame properSpace (Finset.univ : Finset (Fin 1)) := by
  classical
  exact FiniteFrame.ofOrthonormalBasis (OrthonormalBasis.span hv Finset.univ)

private def label : (Finset.univ : Finset (Fin 1)) := ⟨0, Finset.mem_univ _⟩

private lemma proper_state (i : (Finset.univ : Finset (Fin 1))) :
    properFrame.state i = Complex.I • EuclideanSpace.basisFun (Fin 2) ℂ 0 := by
  classical
  change (FiniteFrame.ofOrthonormalBasis (OrthonormalBasis.span hv Finset.univ)).state i = _
  rw [FiniteFrame.state_ofOrthonormalBasis, OrthonormalBasis.span_apply]
  rfl

private lemma proper_coords (a : Fin 2) (i : (Finset.univ : Finset (Fin 1))) :
    properFrame.coordinateMatrix (EuclideanSpace.basisFun (Fin 2) ℂ) a i =
      if a = 0 then Complex.I else 0 := by
  rw [FiniteFrame.coordinateMatrix_apply, OrthonormalBasis.repr_apply_apply, proper_state,
    inner_smul_right, (EuclideanSpace.basisFun (Fin 2) ℂ).inner_eq_ite]
  split_ifs <;> simp_all

example : Module.finrank ℂ properSpace = 1 := by
  simpa using properFrame.finrank_retainedSpace

example : properSpace ≠ ⊤ := by
  have hdim : Module.finrank ℂ properSpace = 1 := by
    simpa using properFrame.finrank_retainedSpace
  intro h
  rw [h] at hdim
  norm_num at hdim

private def parentMatrix : Matrix (Fin 2) (Fin 2) ℂ := !![2, Complex.I; -Complex.I, 3]

private noncomputable def parentOperator := Matrix.toLin
  (EuclideanSpace.basisFun (Fin 2) ℂ).toBasis
  (EuclideanSpace.basisFun (Fin 2) ℂ).toBasis parentMatrix

example : properFrame.operatorMatrixElements parentOperator label label = 2 := by
  rw [← ProjectKoios.BandGauge.Alignment.compressOperator_coordinateMatrix_eq_matrixElements
    properFrame (EuclideanSpace.basisFun (Fin 2) ℂ) parentOperator]
  simp only [parentOperator, LinearMap.toMatrix_toLin]
  norm_num [ProjectKoios.BandGauge.Alignment.compressOperator, Matrix.mul_apply,
    Matrix.conjTranspose_apply, proper_coords, Fin.sum_univ_two, parentMatrix]
  ring_nf
  norm_num

example : properFrame.coordinateMatrix (EuclideanSpace.basisFun (Fin 2) ℂ) 0 label = Complex.I := by
  simp [proper_coords]

example : properFrame.coordinateMatrix (EuclideanSpace.basisFun (Fin 2) ℂ) 1 label = 0 := by
  simp [proper_coords]

-- These clients deliberately have no ambient finite-dimensionality or completeness hypothesis.
example {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {S : Submodule ℂ H} (frame : FiniteComplexFrame S (Fin 1)) (T : H →ₗ[ℂ] H) :
    frame.operatorMatrixElements T 0 0 = inner ℂ (frame.state 0) (T (frame.state 0)) := rfl

example {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {S : Submodule ℂ H} (frame : FiniteComplexFrame S (Fin 1)) : FiniteDimensional ℂ S :=
  frame.finiteDimensional_retainedSpace

end ProperComplexReduction
