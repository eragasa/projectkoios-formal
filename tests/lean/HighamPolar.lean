import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.PolarDecomposition
import ProjectKoios.Mathematics.ForMathlib.Analysis.Matrix.UnitaryProcrustes

/-! Exact controls for Higham 1986 Lemma 2.1(ii)–(iv), eq. (2.5) and Corollary 2.3; no runtime experiments. -/

noncomputable section
open Matrix
open scoped ComplexOrder MatrixOrder

namespace ProjectKoios.Tests.HighamPolar

private def zeroPolar (n : Type*) [Fintype n] [DecidableEq n] :
    ProjectKoios.Matrix.RectangularPolarDecomposition (0 : Matrix n n ℂ) where
  isometryFactor := 1
  positiveFactor := 0
  isometryFactor_orthonormal := by simp
  positiveFactor_posSemidef := Matrix.PosSemidef.zero
  factorization := by simp

-- The two source equalities compose without any nonsingularity assumption.
example {n : Type*} [Fintype n] [DecidableEq n] {A : Matrix n n ℂ}
    (d : ProjectKoios.Matrix.RectangularPolarDecomposition A) :
    Set.range d.positiveFactor_posSemidef.isHermitian.eigenvalues =
      Set.range (fun i : Fin (Fintype.card n) => A.toEuclideanLin.singularValues i) :=
  d.positiveFactor_spectral_sets.1.trans d.positiveFactor_spectral_sets.2

-- A nonempty zero matrix retains its genuine zero singular value.
example : Set.range (fun i : Fin (Fintype.card (Fin 2)) =>
    (0 : Matrix (Fin 2) (Fin 2) ℂ).toEuclideanLin.singularValues i) = {0} := by
  simp

example : Set.range (zeroPolar (Fin 2)).positiveFactor_posSemidef.isHermitian.eigenvalues =
    Set.range (fun i : Fin (Fintype.card (Fin 2)) =>
      (0 : Matrix (Fin 2) (Fin 2) ℂ).toEuclideanLin.singularValues i) :=
  (zeroPolar (Fin 2)).positiveFactor_spectral_sets.1.trans
    (zeroPolar (Fin 2)).positiveFactor_spectral_sets.2

-- In dimension zero, both source sets are empty, rather than padded by an artificial zero.
example : Set.range (fun i : Fin (Fintype.card (Fin 0)) =>
    (0 : Matrix (Fin 0) (Fin 0) ℂ).toEuclideanLin.singularValues i) = ∅ := by
  simp

example : Set.range (zeroPolar (Fin 0)).positiveFactor_posSemidef.isHermitian.eigenvalues = ∅ := by
  simp

-- Native infinite padding would insert zero even for the invertible one-dimensional identity.
example : (0 : ℝ) ∈ Set.range (1 : Matrix (Fin 1) (Fin 1) ℂ).toEuclideanLin.singularValues := by
  refine ⟨1, ?_⟩
  exact LinearMap.singularValues_of_finrank_le _ (by simp)

example : (0 : ℝ) ∉ Set.range (fun i : Fin (Fintype.card (Fin 1)) =>
    (1 : Matrix (Fin 1) (Fin 1) ℂ).toEuclideanLin.singularValues i) := by
  rintro ⟨i, hi⟩
  have hInjective : Function.Injective (1 : Matrix (Fin 1) (Fin 1) ℂ).toEuclideanLin := by
    rw [Matrix.toLpLin_one]
    exact fun _ _ h => h
  have hPositive := (LinearMap.injective_iff_forall_lt_finrank_singularValues_pos _).mp
    hInjective i.val (by simpa using i.isLt)
  exact (ne_of_gt hPositive) hi

/- The finite condition-number clause must establish positive denominators, not just a raw ratio. -/

example {n : Type*} [Fintype n] [DecidableEq n] [Nonempty n] {A : Matrix n n ℂ}
    (d : ProjectKoios.Matrix.RectangularPolarDecomposition A)
    (hA : Function.Injective A.mulVec) :
    d.positiveFactor.toEuclideanLin.singularValues 0 /
        d.positiveFactor.toEuclideanLin.singularValues (Fintype.card n - 1) =
      A.toEuclideanLin.singularValues 0 /
        A.toEuclideanLin.singularValues (Fintype.card n - 1) :=
  (d.positiveFactor_conditionNumber_eq hA).2.2

private def unitPolar (n : Type*) [Fintype n] [DecidableEq n] :
    ProjectKoios.Matrix.RectangularPolarDecomposition (1 : Matrix n n ℂ) where
  isometryFactor := 1
  positiveFactor := 1
  isometryFactor_orthonormal := by simp
  positiveFactor_posSemidef := Matrix.PosSemidef.one
  factorization := by simp

-- The one-dimensional identity has a meaningful condition ratio equal to one.
example : (1 : Matrix (Fin 1) (Fin 1) ℂ).toEuclideanLin.singularValues 0 /
    (1 : Matrix (Fin 1) (Fin 1) ℂ).toEuclideanLin.singularValues 0 = 1 := by
  have hOne : Function.Injective (1 : Matrix (Fin 1) (Fin 1) ℂ).mulVec := by
    intro x y hxy
    simpa only [Matrix.one_mulVec] using hxy
  have hResult := (unitPolar (Fin 1)).positiveFactor_conditionNumber_eq hOne
  have hPositive : 0 < (1 : Matrix (Fin 1) (Fin 1) ℂ).toEuclideanLin.singularValues 0 := by
    simpa using hResult.1
  exact div_self (ne_of_gt hPositive)

-- Totalized division alone produces zero for a singular matrix: it is not a finite κ₂ witness.
example : (0 : Matrix (Fin 1) (Fin 1) ℂ).toEuclideanLin.singularValues 0 /
    (0 : Matrix (Fin 1) (Fin 1) ℂ).toEuclideanLin.singularValues 0 = 0 := by
  simp

example : ¬0 < (0 : Matrix (Fin 1) (Fin 1) ℂ).toEuclideanLin.singularValues
    (Fintype.card (Fin 1) - 1) := by
  simp

example : ¬Function.Injective (0 : Matrix (Fin 1) (Fin 1) ℂ).mulVec := by
  intro h
  have hZeroOne : (0 : Fin 1 → ℂ) = 1 := h (by simp)
  exact zero_ne_one (congrFun hZeroOne (0 : Fin 1))

-- The empty case has no first or last matrix singular value and cannot meet the theorem's guard.
example : ¬Nonempty (Fin 0) := by simp

private def negativePolar :
    ProjectKoios.Matrix.RectangularPolarDecomposition (-1 : Matrix (Fin 1) (Fin 1) ℂ) where
  isometryFactor := -1
  positiveFactor := 1
  isometryFactor_orthonormal := by simp
  positiveFactor_posSemidef := Matrix.PosSemidef.one
  factorization := by simp

-- The input need not be positive: -I has positive polar factor I and the same finite ratio.
example : negativePolar.positiveFactor.toEuclideanLin.singularValues 0 /
      negativePolar.positiveFactor.toEuclideanLin.singularValues 0 =
    (-1 : Matrix (Fin 1) (Fin 1) ℂ).toEuclideanLin.singularValues 0 /
      (-1 : Matrix (Fin 1) (Fin 1) ℂ).toEuclideanLin.singularValues 0 := by
  have hNegative : Function.Injective (-1 : Matrix (Fin 1) (Fin 1) ℂ).mulVec := by
    intro x y hxy
    simpa only [Matrix.neg_mulVec, Matrix.one_mulVec, neg_inj] using hxy
  simpa using (negativePolar.positiveFactor_conditionNumber_eq hNegative).2.2

/- Normality/commutation includes singular and empty matrices; no factor H is cancelled. -/

example {n : Type*} [Fintype n] [DecidableEq n] {A : Matrix n n ℂ}
    (d : ProjectKoios.Matrix.RectangularPolarDecomposition A) (hA : IsStarNormal A) :
    d.isometryFactor * d.positiveFactor = d.positiveFactor * d.isometryFactor :=
  (d.isStarNormal_iff_commute.mp hA).eq

example {n : Type*} [Fintype n] [DecidableEq n] {A : Matrix n n ℂ}
    (d : ProjectKoios.Matrix.RectangularPolarDecomposition A)
    (h : d.isometryFactor * d.positiveFactor = d.positiveFactor * d.isometryFactor) :
    IsStarNormal A :=
  d.isStarNormal_iff_commute.mpr h

-- Even a freely chosen unitary completion for the zero matrix satisfies the criterion.
example {n : Type*} [Fintype n] [DecidableEq n] (U : Matrix n n ℂ) (hU : Uᴴ * U = 1) :
    Commute U (0 : Matrix n n ℂ) := by
  let d : ProjectKoios.Matrix.RectangularPolarDecomposition (0 : Matrix n n ℂ) :=
    { isometryFactor := U
      positiveFactor := 0
      isometryFactor_orthonormal := hU
      positiveFactor_posSemidef := Matrix.PosSemidef.zero
      factorization := by simp }
  exact d.isStarNormal_iff_commute.mp inferInstance

-- The theorem does not inherit the nonempty guard required only by the finite condition ratio.
example {A : Matrix (Fin 0) (Fin 0) ℂ}
    (d : ProjectKoios.Matrix.RectangularPolarDecomposition A) :
    Commute d.isometryFactor d.positiveFactor := by
  exact d.isStarNormal_iff_commute.mp ⟨Subsingleton.elim _ _⟩

private def phasePolar :
    ProjectKoios.Matrix.RectangularPolarDecomposition (!![Complex.I] : Matrix (Fin 1) (Fin 1) ℂ) where
  isometryFactor := !![Complex.I]
  positiveFactor := 1
  isometryFactor_orthonormal := by
    ext i j
    fin_cases i
    fin_cases j
    norm_num [Matrix.mul_apply]
  positiveFactor_posSemidef := Matrix.PosSemidef.one
  factorization := by simp

-- Normality is not Hermiticity: the unitary phase i has commuting polar factors.
example : IsStarNormal (!![Complex.I] : Matrix (Fin 1) (Fin 1) ℂ) ∧
    ¬(!![Complex.I] : Matrix (Fin 1) (Fin 1) ℂ).IsHermitian := by
  refine ⟨phasePolar.isStarNormal_iff_commute.mpr (by simp [phasePolar, commute_iff_eq]), ?_⟩
  intro h
  have hi := congrArg (fun M : Matrix (Fin 1) (Fin 1) ℂ => (M 0 0).im) h.eq
  norm_num at hi

private def singularNormalPolar :
    ProjectKoios.Matrix.RectangularPolarDecomposition
      (diagonal ![1, 0] : Matrix (Fin 2) (Fin 2) ℂ) where
  isometryFactor := diagonal ![1, -1]
  positiveFactor := diagonal ![1, 0]
  isometryFactor_orthonormal := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]
  positiveFactor_posSemidef :=
    Matrix.posSemidef_diagonal_iff.mpr (by intro i; fin_cases i <;> norm_num)
  factorization := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]

-- Nonzero singular input, with a nonidentity completion in its null direction.
example : IsStarNormal (diagonal ![1, 0] : Matrix (Fin 2) (Fin 2) ℂ) ∧
    ¬Function.Injective (diagonal ![1, 0] : Matrix (Fin 2) (Fin 2) ℂ).mulVec := by
  refine ⟨singularNormalPolar.isStarNormal_iff_commute.mpr ?_, ?_⟩
  · change Commute (diagonal ![1, -1] : Matrix (Fin 2) (Fin 2) ℂ) (diagonal ![1, 0])
    rw [commute_iff_eq, Matrix.diagonal_mul_diagonal, Matrix.diagonal_mul_diagonal]
    congr 1
    ext i
    exact mul_comm _ _
  · intro h
    have heq : (![0, 1] : Fin 2 → ℂ) = 0 := h (by
      ext i
      fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_two])
    have hi := congrFun heq 1
    norm_num at hi

private def singularNonnormalPolar :
    ProjectKoios.Matrix.RectangularPolarDecomposition
      (!![0, 0; 1, 0] : Matrix (Fin 2) (Fin 2) ℂ) where
  isometryFactor := !![0, 1; 1, 0]
  positiveFactor := diagonal ![1, 0]
  isometryFactor_orthonormal := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]
  positiveFactor_posSemidef :=
    Matrix.posSemidef_diagonal_iff.mpr (by intro i; fin_cases i <;> norm_num)
  factorization := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]

private lemma singularNonnormalPolar_not_commute :
    ¬Commute singularNonnormalPolar.isometryFactor singularNonnormalPolar.positiveFactor := by
  intro h
  have hEntry := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℂ => M 0 1) h.eq
  norm_num [singularNonnormalPolar, Matrix.mul_apply, Fin.sum_univ_two] at hEntry

-- A polar witness alone does not assert that its two factors commute.
example : ¬Commute singularNonnormalPolar.isometryFactor singularNonnormalPolar.positiveFactor :=
  singularNonnormalPolar_not_commute

-- A nonzero nilpotent matrix is rejected by the same iff, without assuming nonsingularity.
example : ¬IsStarNormal (!![0, 0; 1, 0] : Matrix (Fin 2) (Fin 2) ℂ) :=
  singularNonnormalPolar.isStarNormal_iff_commute.not.mpr singularNonnormalPolar_not_commute

/- Higham 1986 Theorem 2.2, eq. (2.5): multiplicity-sensitive, exact endpoint values. -/

open ProjectKoios.Matrix

example {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n]
    (B A : Matrix m n ℂ) (U : Matrix.unitaryGroup n ℂ)
    (H : Matrix n n ℂ) (hH : H.PosSemidef) (h : Bᴴ * A = (U : Matrix n n ℂ) * H) :
    frobeniusPower (B * (U : Matrix n n ℂ) - A) =
      ∑ i : Fin (Fintype.card n), (A.toEuclideanLin.singularValues i ^ 2 -
        2 * (Bᴴ * A).toEuclideanLin.singularValues i + B.toEuclideanLin.singularValues i ^ 2) :=
  (rightUnitary_frobeniusPower_polar_values B A U H hH h).1

example {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n]
    (B A : Matrix m n ℂ) (U : Matrix.unitaryGroup n ℂ)
    (H : Matrix n n ℂ) (hH : H.PosSemidef) (h : Bᴴ * A = (U : Matrix n n ℂ) * H) :
    frobeniusPower (B * (U : Matrix n n ℂ) + A) =
      ∑ i : Fin (Fintype.card n), (A.toEuclideanLin.singularValues i ^ 2 +
        2 * (Bᴴ * A).toEuclideanLin.singularValues i + B.toEuclideanLin.singularValues i ^ 2) :=
  (rightUnitary_frobeniusPower_polar_values B A U H hH h).2

-- Repeated singular values must be counted twice: equality of spectral sets is insufficient.
example : (∑ i : Fin (Fintype.card (Fin 2)),
    (1 : Matrix (Fin 2) (Fin 2) ℂ).toEuclideanLin.singularValues i) = 2 := by
  have h := (trace_sqrt_gram_re_eq_sum_singularValues (1 : Matrix (Fin 2) (Fin 2) ℂ)).symm
  refine h.trans ?_
  norm_num [Matrix.trace, Fin.sum_univ_two]

example : (∑ i : Fin (Fintype.card (Fin 2)),
    (1 : Matrix (Fin 2) (Fin 2) ℂ).toEuclideanLin.singularValues i ^ 2) = 2 := by
  have h := (trace_gram_re_eq_sum_sq_singularValues (1 : Matrix (Fin 2) (Fin 2) ℂ)).symm
  refine h.trans ?_
  norm_num [Matrix.trace, Fin.sum_univ_two]

private lemma self_endpoint_sums {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n]
    (A : Matrix m n ℂ) :
    (∑ i : Fin (Fintype.card n), (A.toEuclideanLin.singularValues i ^ 2 -
      2 * (Aᴴ * A).toEuclideanLin.singularValues i + A.toEuclideanLin.singularValues i ^ 2)) = 0 ∧
    (∑ i : Fin (Fintype.card n), (A.toEuclideanLin.singularValues i ^ 2 +
      2 * (Aᴴ * A).toEuclideanLin.singularValues i + A.toEuclideanLin.singularValues i ^ 2)) =
      4 * frobeniusPower A := by
  have h := rightUnitary_frobeniusPower_polar_values A A 1 (Aᴴ * A)
    (Matrix.posSemidef_conjTranspose_mul_self A) (by simp)
  change frobeniusPower (A * 1 - A) = _ ∧ frobeniusPower (A * 1 + A) = _ at h
  simp only [Matrix.mul_one, sub_self] at h
  have hDouble : frobeniusPower (A + A) = 4 * frobeniusPower A := by
    simp only [frobeniusPower, Matrix.conjTranspose_add, Matrix.add_mul, Matrix.mul_add,
      Matrix.trace_add, Complex.add_re]
    ring
  constructor
  · exact h.1.symm.trans (by simp [frobeniusPower])
  · exact h.2.symm.trans hDouble

private def tall34 : Matrix (Fin 2) (Fin 1) ℂ := !![3; 4]
private def wide34 : Matrix (Fin 1) (Fin 2) ℂ := !![3, 4]

-- Genuinely tall and wide maps both have endpoint values zero and 100.
example :
    (∑ i : Fin (Fintype.card (Fin 1)), (tall34.toEuclideanLin.singularValues i ^ 2 -
      2 * (tall34ᴴ * tall34).toEuclideanLin.singularValues i +
      tall34.toEuclideanLin.singularValues i ^ 2)) = 0 ∧
    (∑ i : Fin (Fintype.card (Fin 1)), (tall34.toEuclideanLin.singularValues i ^ 2 +
      2 * (tall34ᴴ * tall34).toEuclideanLin.singularValues i +
      tall34.toEuclideanLin.singularValues i ^ 2)) = 100 := by
  have h := self_endpoint_sums tall34
  have hPower : frobeniusPower tall34 = 25 := by
    norm_num [frobeniusPower_eq_sum, tall34, Fin.sum_univ_two]
  simpa only [hPower, show (4 : ℝ) * 25 = 100 by norm_num] using h

example :
    (∑ i : Fin (Fintype.card (Fin 2)), (wide34.toEuclideanLin.singularValues i ^ 2 -
      2 * (wide34ᴴ * wide34).toEuclideanLin.singularValues i +
      wide34.toEuclideanLin.singularValues i ^ 2)) = 0 ∧
    (∑ i : Fin (Fintype.card (Fin 2)), (wide34.toEuclideanLin.singularValues i ^ 2 +
      2 * (wide34ᴴ * wide34).toEuclideanLin.singularValues i +
      wide34.toEuclideanLin.singularValues i ^ 2)) = 100 := by
  have h := self_endpoint_sums wide34
  have hPower : frobeniusPower wide34 = 25 := by
    norm_num [frobeniusPower_eq_sum, wide34, Fin.sum_univ_two]
  simpa only [hPower, show (4 : ℝ) * 25 = 100 by norm_num] using h

example : (∑ i : Fin (Fintype.card (Fin 2)),
    (0 : Matrix (Fin 0) (Fin 2) ℂ).toEuclideanLin.singularValues i ^ 2) = 0 := by simp

example : (∑ i : Fin (Fintype.card (Fin 0)),
    (0 : Matrix (Fin 2) (Fin 0) ℂ).toEuclideanLin.singularValues i) = 0 := by simp

private def leftFrame : Matrix (Fin 2) (Fin 1) ℂ := !![1; 0]
private def rightFrame : Matrix (Fin 2) (Fin 1) ℂ := !![0; 1]

-- Full-column-rank fitting matrices can have a singular cross matrix.
example :
    (∑ i : Fin (Fintype.card (Fin 1)), (rightFrame.toEuclideanLin.singularValues i ^ 2 -
      2 * (leftFrameᴴ * rightFrame).toEuclideanLin.singularValues i +
      leftFrame.toEuclideanLin.singularValues i ^ 2)) = 2 := by
  have hCross : leftFrameᴴ * rightFrame = (1 : Matrix (Fin 1) (Fin 1) ℂ) * 0 := by
    ext i j
    fin_cases i
    fin_cases j
    norm_num [leftFrame, rightFrame, Matrix.mul_apply, Fin.sum_univ_two]
  have h := (rightUnitary_frobeniusPower_polar_values leftFrame rightFrame 1 0
    Matrix.PosSemidef.zero hCross).1.symm
  refine h.trans ?_
  norm_num [frobeniusPower_eq_sum, leftFrame, rightFrame, Fin.sum_univ_two]

private def phaseGauge : Matrix.unitaryGroup (Fin 1) ℂ :=
  ⟨phasePolar.isometryFactor, Matrix.mem_unitaryGroup_iff'.mpr phasePolar.isometryFactor_orthonormal⟩
private def phaseMatrix : Matrix (Fin 1) (Fin 1) ℂ := !![Complex.I]

-- A non-real, nonidentity polar unitary gives the correct subtractive and additive signs.
example :
    (∑ i : Fin (Fintype.card (Fin 1)), (phaseMatrix.toEuclideanLin.singularValues i ^ 2 -
      2 * ((1 : Matrix (Fin 1) (Fin 1) ℂ)ᴴ * phaseMatrix).toEuclideanLin.singularValues i +
      (1 : Matrix (Fin 1) (Fin 1) ℂ).toEuclideanLin.singularValues i ^ 2)) = 0 ∧
    (∑ i : Fin (Fintype.card (Fin 1)), (phaseMatrix.toEuclideanLin.singularValues i ^ 2 +
      2 * ((1 : Matrix (Fin 1) (Fin 1) ℂ)ᴴ * phaseMatrix).toEuclideanLin.singularValues i +
      (1 : Matrix (Fin 1) (Fin 1) ℂ).toEuclideanLin.singularValues i ^ 2)) = 4 := by
  have hCross : (1 : Matrix (Fin 1) (Fin 1) ℂ)ᴴ * phaseMatrix =
      (phaseGauge : Matrix (Fin 1) (Fin 1) ℂ) * 1 := by simp [phaseGauge, phasePolar, phaseMatrix]
  have h := rightUnitary_frobeniusPower_polar_values 1 phaseMatrix phaseGauge 1
    Matrix.PosSemidef.one hCross
  constructor
  · refine h.1.symm.trans ?_
    norm_num [phaseGauge, phasePolar, phaseMatrix, frobeniusPower_eq_sum]
  · refine h.2.symm.trans ?_
    norm_num [phaseGauge, phasePolar, phaseMatrix, frobeniusPower_eq_sum, Complex.norm_def,
      Complex.normSq_apply]

open scoped Matrix.Norms.Frobenius

-- The nearest-unitary bound is unsquared and permits singular inputs.
example {n : Type*} [Fintype n] [DecidableEq n] (A : Matrix n n ℂ)
    (U Z : Matrix.unitaryGroup n ℂ) (H : Matrix n n ℂ) (hH : H.PosSemidef)
    (hA : A = (U : Matrix n n ℂ) * H) :
    ‖A - (U : Matrix n n ℂ)‖ ≤ ‖A - (Z : Matrix n n ℂ)‖ :=
  (frobenius_polar_unitary_extrema A U Z H hH hA).2.1

-- The farthest residual is A + U, i.e. distance from A to -U.
example {n : Type*} [Fintype n] [DecidableEq n] (A : Matrix n n ℂ)
    (U Z : Matrix.unitaryGroup n ℂ) (H : Matrix n n ℂ) (hH : H.PosSemidef)
    (hA : A = (U : Matrix n n ℂ) * H) :
    ‖A - (Z : Matrix n n ℂ)‖ ≤ ‖A + (U : Matrix n n ℂ)‖ :=
  (frobenius_polar_unitary_extrema A U Z H hH hA).2.2.1

-- Zero input: every unitary has the same distance, so no uniqueness is implied.
example (Z : Matrix.unitaryGroup (Fin 2) ℂ) :
    ‖(Z : Matrix (Fin 2) (Fin 2) ℂ)‖ = Real.sqrt 2 := by
  have h := frobenius_polar_unitary_extrema (0 : Matrix (Fin 2) (Fin 2) ℂ)
    1 Z 0 Matrix.PosSemidef.zero (by simp)
  have hLower : ‖(1 : Matrix (Fin 2) (Fin 2) ℂ)‖ ≤ ‖(Z : Matrix (Fin 2) (Fin 2) ℂ)‖ := by
    simpa using h.2.1
  have hUpper : ‖(Z : Matrix (Fin 2) (Fin 2) ℂ)‖ ≤ ‖(1 : Matrix (Fin 2) (Fin 2) ℂ)‖ := by
    simpa using h.2.2.1
  calc
    _ = ‖(1 : Matrix (Fin 2) (Fin 2) ℂ)‖ := le_antisymm hUpper hLower
    _ = _ := by
      norm_num [Matrix.frobenius_norm_def, Fin.sum_univ_two, Real.sqrt_eq_rpow]

-- Empty square indices are included without importing a nonempty convention.
example (A : Matrix (Fin 0) (Fin 0) ℂ) (U Z : Matrix.unitaryGroup (Fin 0) ℂ) :
    ‖A - (U : Matrix (Fin 0) (Fin 0) ℂ)‖ ≤ ‖A - (Z : Matrix (Fin 0) (Fin 0) ℂ)‖ :=
  (frobenius_polar_unitary_extrema A U Z 0 Matrix.PosSemidef.zero (Subsingleton.elim _ _)).2.1

private def positiveTwo : Matrix (Fin 1) (Fin 1) ℂ := diagonal ![2]

-- A = 2I has nearest and farthest distances 1 and 3, not their squares.
example :
    Real.sqrt (∑ i : Fin (Fintype.card (Fin 1)),
      (positiveTwo.toEuclideanLin.singularValues i - 1) ^ 2) = 1 ∧
    Real.sqrt (∑ i : Fin (Fintype.card (Fin 1)),
      (positiveTwo.toEuclideanLin.singularValues i + 1) ^ 2) = 3 := by
  have hH : positiveTwo.PosSemidef :=
    Matrix.posSemidef_diagonal_iff.mpr (by intro i; fin_cases i; norm_num)
  have h := frobenius_polar_unitary_extrema positiveTwo 1 (-1) positiveTwo hH (by simp)
  constructor
  · refine h.1.trans ?_
    norm_num [Matrix.frobenius_norm_def, positiveTwo]
  · refine h.2.2.2.symm.trans ?_
    norm_num [Matrix.frobenius_norm_def, positiveTwo]

-- A genuinely complex polar phase needs no Hermiticity hypothesis.
example :
    Real.sqrt (∑ i : Fin (Fintype.card (Fin 1)),
      (phaseMatrix.toEuclideanLin.singularValues i - 1) ^ 2) = 0 ∧
    Real.sqrt (∑ i : Fin (Fintype.card (Fin 1)),
      (phaseMatrix.toEuclideanLin.singularValues i + 1) ^ 2) = 2 := by
  have h := frobenius_polar_unitary_extrema phaseMatrix phaseGauge 1 1 Matrix.PosSemidef.one
    (by simp [phaseMatrix, phaseGauge, phasePolar])
  constructor
  · refine h.1.trans ?_
    norm_num [Matrix.frobenius_norm_def, phaseMatrix, phaseGauge, phasePolar]
  · refine h.2.2.2.symm.trans ?_
    norm_num [Matrix.frobenius_norm_def, phaseMatrix, phaseGauge, phasePolar,
      Complex.norm_def, Complex.normSq_apply]

private def singularGauge : Matrix.unitaryGroup (Fin 2) ℂ :=
  ⟨singularNormalPolar.isometryFactor,
    Matrix.mem_unitaryGroup_iff'.mpr singularNormalPolar.isometryFactor_orthonormal⟩

-- Nonzero singular input and a nonidentity null-direction unitary completion.
example :
    Real.sqrt (∑ i : Fin (Fintype.card (Fin 2)),
      ((diagonal ![1, 0] : Matrix (Fin 2) (Fin 2) ℂ).toEuclideanLin.singularValues i - 1) ^ 2) = 1 ∧
    Real.sqrt (∑ i : Fin (Fintype.card (Fin 2)),
      ((diagonal ![1, 0] : Matrix (Fin 2) (Fin 2) ℂ).toEuclideanLin.singularValues i + 1) ^ 2) =
      Real.sqrt 5 := by
  have h := frobenius_polar_unitary_extrema _ singularGauge 1 _
    singularNormalPolar.positiveFactor_posSemidef singularNormalPolar.factorization
  constructor
  · refine h.1.trans ?_
    norm_num [Matrix.frobenius_norm_def, singularGauge, singularNormalPolar, Fin.sum_univ_two]
  · refine h.2.2.2.symm.trans ?_
    norm_num [Matrix.frobenius_norm_def, singularGauge, singularNormalPolar, Fin.sum_univ_two,
      Real.sqrt_eq_rpow]

-- The upper endpoint is attained by the actual unitary competitor -U.
example {n : Type*} [Fintype n] [DecidableEq n] (A : Matrix n n ℂ)
    (U : Matrix.unitaryGroup n ℂ) (H : Matrix n n ℂ) (hH : H.PosSemidef)
    (hA : A = (U : Matrix n n ℂ) * H) :
    ‖A - (-(U : Matrix n n ℂ))‖ =
      Real.sqrt (∑ i : Fin (Fintype.card n), (A.toEuclideanLin.singularValues i + 1) ^ 2) := by
  simpa only [sub_neg_eq_add] using (frobenius_polar_unitary_extrema A U (-U) H hH hA).2.2.2

end ProjectKoios.Tests.HighamPolar
