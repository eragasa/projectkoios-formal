import ProjectKoios.Papers.SouzaMarzariVanderbilt2001.MixedOuterWindow
import Mathlib.Tactic

open scoped ComplexOrder Matrix MatrixOrder
open ProjectKoios.Papers.SouzaMarzariVanderbilt2001

private def P : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, 0]
private def Q : Matrix (Fin 2) (Fin 2) ℂ := !![0, 0; 0, 1]

private lemma half_mix : mixProjectorInput (1 / 2) P Q = (1 / 2 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℂ) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [mixProjectorInput, P, Q, Matrix.smul_apply, Matrix.one_apply]

example : mixProjectorInput 1 P Q = P := mixProjectorInput_one P Q

-- A mixture of distinct rank-one projectors is not a projector.
example : mixProjectorInput (1 / 2) P Q * mixProjectorInput (1 / 2) P Q ≠
    mixProjectorInput (1 / 2) P Q := by
  rw [half_mix, Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, smul_smul]
  intro h
  have h00 := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℂ => (M 0 0).re) h
  norm_num [Matrix.smul_apply, Matrix.one_apply, Complex.smul_re] at h00

-- The second step uses the previous mixed input, not just the original input.
example : (mixedInputHistory (1 / 2) (fun _ => P) Q 2 0 0).re = 3 / 4 := by
  norm_num [mixedInputHistory, mixProjectorInput, P, Q, Matrix.smul_apply, Complex.smul_re]

-- Compress the mixed half-identity onto a specified one-dimensional outer window.
example : (mixedOuterWindowOperator (!![1; 0] : Matrix (Fin 2) (Fin 1) ℂ)
    ({0} : Finset ℕ) (fun _ => 1) (fun _ => mixProjectorInput (1 / 2) P Q) 0 0 0).re = 1 / 2 := by
  rw [mixedOuterWindowOperator, mixedNeighborOperator, Finset.sum_singleton, half_mix]
  norm_num [Matrix.mul_apply, Matrix.smul_apply, Matrix.one_apply, Fin.sum_univ_two,
    Matrix.conjTranspose_apply, Complex.smul_re]
