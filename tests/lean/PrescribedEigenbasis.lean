import ProjectKoios.Mathematics.Analysis.InnerProductSpace.Spectrum

/-! Prescribed-basis coordinates: actual action, different labels, empty and repeated complex levels. -/
open scoped Matrix ComplexConjugate
namespace PrescribedEigenbasisControls
open ProjectKoios.OrthonormalBasis

variable {𝕜 E ι κ : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

example (b : OrthonormalBasis ι 𝕜 E) (T : E →ₗ[𝕜] E) (e : ι → 𝕜)
    (h : ∀ i, T (b i) = e i • b i) :
    LinearMap.toMatrix b.toBasis b.toBasis T = Matrix.diagonal e :=
  toMatrix_eq_diagonal_of_apply_eq_smul b T e h

example (a : OrthonormalBasis κ 𝕜 E) (b : OrthonormalBasis ι 𝕜 E)
    (T : E →ₗ[𝕜] E) (e : ι → 𝕜) (h : ∀ i, T (b i) = e i • b i) :
    LinearMap.toMatrix a.toBasis a.toBasis T * a.toBasis.toMatrix b =
      a.toBasis.toMatrix b * Matrix.diagonal e :=
  toMatrix_mul_basisToMatrix_of_apply_eq_smul a b T e h

example (a : OrthonormalBasis κ 𝕜 E) (b : OrthonormalBasis ι 𝕜 E)
    (T : E →ₗ[𝕜] E) (e : ι → 𝕜) (h : ∀ i, T (b i) = e i • b i) :
    LinearMap.toMatrix a.toBasis a.toBasis T =
      a.toBasis.toMatrix b * Matrix.diagonal e * (a.toBasis.toMatrix b)ᴴ :=
  toMatrix_eq_basisToMatrix_diagonal_conjTranspose_of_apply_eq_smul a b T e h

example : LinearMap.toMatrix (EuclideanSpace.basisFun (Fin 2) ℂ).toBasis
    (EuclideanSpace.basisFun (Fin 2) ℂ).toBasis
    (Complex.I • (LinearMap.id : EuclideanSpace ℂ (Fin 2) →ₗ[ℂ] EuclideanSpace ℂ (Fin 2))) =
      Matrix.diagonal (fun _ => Complex.I) :=
  toMatrix_eq_diagonal_of_apply_eq_smul _ _ _ (fun _ => rfl)

example : Complex.I ≠ star Complex.I := by
  intro h
  have hi := congrArg Complex.im h
  norm_num at hi

example (a b : OrthonormalBasis (Fin 2) ℂ (EuclideanSpace ℂ (Fin 2))) :
    LinearMap.toMatrix a.toBasis a.toBasis
        (Complex.I • (LinearMap.id : EuclideanSpace ℂ (Fin 2) →ₗ[ℂ] EuclideanSpace ℂ (Fin 2))) =
      a.toBasis.toMatrix b * Matrix.diagonal (fun _ => Complex.I) * (a.toBasis.toMatrix b)ᴴ :=
  toMatrix_eq_basisToMatrix_diagonal_conjTranspose_of_apply_eq_smul a b _ _ (fun _ => rfl)

example : LinearMap.toMatrix (EuclideanSpace.basisFun (Fin 0) ℂ).toBasis
    (EuclideanSpace.basisFun (Fin 0) ℂ).toBasis
    (LinearMap.id : EuclideanSpace ℂ (Fin 0) →ₗ[ℂ] EuclideanSpace ℂ (Fin 0)) =
      Matrix.diagonal (fun i : Fin 0 => Fin.elim0 i) :=
  toMatrix_eq_diagonal_of_apply_eq_smul _ _ _ (fun i => Fin.elim0 i)

example (b : OrthonormalBasis (Fin 2) ℂ (EuclideanSpace ℂ (Fin 2))) :
    LinearMap.toMatrix b.toBasis b.toBasis
      (0 : EuclideanSpace ℂ (Fin 2) →ₗ[ℂ] EuclideanSpace ℂ (Fin 2)) =
        Matrix.diagonal (fun _ => 0) :=
  toMatrix_eq_diagonal_of_apply_eq_smul _ _ _ (fun _ => by simp)

example : True := by
  fail_if_success have _ : OrthonormalBasis (Fin 3) ℂ (EuclideanSpace ℂ (Fin 8)) :=
    EuclideanSpace.basisFun (Fin 3) ℂ
  trivial

end PrescribedEigenbasisControls
