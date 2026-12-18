import ProjectKoios.Mathematics.LinearAlgebra.Matrix.Basis
import Mathlib.Tactic.NormNum

/-! Algebraic basis coordinates need no inner product or field; the transpose need not be inverse. -/
namespace AlgebraicEigenbasisControls
open ProjectKoios.Module.Basis

variable {R M ι κ : Type*} [CommSemiring R] [AddCommMonoid M] [Module R M]
    [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

example (b : Module.Basis ι R M) (T : M →ₗ[R] M) (e : ι → R)
    (h : ∀ i, T (b i) = e i • b i) :
    LinearMap.toMatrix b b T = Matrix.diagonal e :=
  matrix_diagonal b T e h

example (a : Module.Basis κ R M) (b : Module.Basis ι R M)
    (T : M →ₗ[R] M) (e : ι → R) (h : ∀ i, T (b i) = e i • b i) :
    LinearMap.toMatrix a a T * a.toMatrix b = a.toMatrix b * Matrix.diagonal e :=
  matrix_intertwining a b T e h

example : LinearMap.toMatrix (Pi.basisFun ℕ (Fin 2)) (Pi.basisFun ℕ (Fin 2))
    (3 • (LinearMap.id : (Fin 2 → ℕ) →ₗ[ℕ] (Fin 2 → ℕ))) = Matrix.diagonal (fun _ => 3) :=
  matrix_diagonal _ _ _ (fun _ => rfl)

example : LinearMap.toMatrix (Pi.basisFun ℕ (Fin 0)) (Pi.basisFun ℕ (Fin 0))
    (LinearMap.id : (Fin 0 → ℕ) →ₗ[ℕ] (Fin 0 → ℕ)) =
      Matrix.diagonal (fun i : Fin 0 => Fin.elim0 i) :=
  matrix_diagonal _ _ _ (fun i => Fin.elim0 i)

noncomputable def scaledBasis : Module.Basis (Fin 2) ℚ (Fin 2 → ℚ) :=
  (Pi.basisFun ℚ (Fin 2)).unitsSMul (fun _ => Units.mk0 (2 : ℚ) (by norm_num))

example : (Pi.basisFun ℚ (Fin 2)).toMatrix scaledBasis 0 0 = 2 := by
  simp [scaledBasis]

example : LinearMap.toMatrix scaledBasis scaledBasis
    (LinearMap.id : (Fin 2 → ℚ) →ₗ[ℚ] (Fin 2 → ℚ)) = Matrix.diagonal (fun _ => 1) :=
  matrix_diagonal _ _ _ (fun _ => by simp)

example : let U := (Pi.basisFun ℚ (Fin 2)).toMatrix scaledBasis
    U.transpose * U ≠ 1 := by
  intro U h
  have hc := congrArg (fun A : Matrix (Fin 2) (Fin 2) ℚ => A 0 0) h
  norm_num [U, scaledBasis, Module.Basis.toMatrix_apply, Matrix.mul_apply, Fin.sum_univ_two] at hc

end AlgebraicEigenbasisControls
