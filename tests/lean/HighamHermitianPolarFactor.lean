import ProjectKoios.Mathematics.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import ProjectKoios.Mathematics.Analysis.Matrix.Order
import ProjectKoios.Papers.Higham1986.HermitianPolarFactor

open Matrix ProjectKoios.Matrix ProjectKoios.Papers.Higham1986
open scoped ComplexOrder Matrix MatrixOrder Matrix.Norms.L2Operator

-- A negative scalar eigenvalue is removed, not reflected into the positive part.
example : (algebraMap ℝ (Matrix (Fin 1) (Fin 1) ℂ) (-3))⁺ = 0 := by
  rw [CFC.posPart_algebraMap]
  norm_num [posPart_def]

example : (algebraMap ℝ (Matrix (Fin 1) (Fin 1) ℂ) (-3))⁻ =
    algebraMap ℝ (Matrix (Fin 1) (Fin 1) ℂ) 3 := by
  rw [CFC.negPart_algebraMap]
  norm_num [negPart_def]

example : (algebraMap ℝ (Matrix (Fin 1) (Fin 1) ℂ) 5)⁺ =
    algebraMap ℝ (Matrix (Fin 1) (Fin 1) ℂ) 5 := by
  rw [CFC.posPart_algebraMap]
  norm_num [posPart_def]

-- The minimum remains meaningful on a zero-dimensional space, even without an eigenvalue.
example : IsMinOn (fun B => ‖(0 : Matrix (Fin 0) (Fin 0) ℂ) - B‖)
    {B | B.PosSemidef} (0 : Matrix (Fin 0) (Fin 0) ℂ) := by
  simpa using (posPart_isMinOn_norm_sub_posSemidef
    (isHermitian_zero : (0 : Matrix (Fin 0) (Fin 0) ℂ).IsHermitian)).2.1

-- A client may use a last position in an explicitly two-dimensional spectrum.
example (A : Matrix (Fin 2) (Fin 2) ℂ) (hA : A.IsHermitian)
    (p : RectangularPolarDecomposition A) :
    ‖A - (1 / 2 : ℝ) • (A + p.positiveFactor)‖ =
      max 0 (-hA.eigenvalues₀ (Fin.cast (Fintype.card_fin 2).symm (Fin.last 1))) := by
  refine (polarMidpoint_minimizes hA p _ ?_).2.2.1
  intro i
  exact Fin.le_last (Fin.cast (Fintype.card_fin 2) i)
