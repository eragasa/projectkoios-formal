import ProjectKoios.Numerics.Certificates.SMVInitializationControls

/-! Dimension-generic clients for the paper's matrix predicates; no particular realization. -/
open scoped ComplexOrder Matrix MatrixOrder Matrix.Norms.Frobenius
open ProjectKoios.Numerics.Certificates
open ProjectKoios.Numerics.Certificates.SMVInitialization
open ProjectKoios.Papers.SouzaMarzariVanderbilt2001

variable {d m n k : ℕ} (c : Certificate d m n k)

-- Admissible acceptance: all matrix conditions and the prescribed residual bound suffice.
example (h : c.MatrixConditions) (hb : 0 ≤ c.toleranceSq)
    (hD : c.reconstructionPower ≤ c.floor ^ 2 * c.toleranceSq) : c.check = true :=
  c.check_iff_matrixConditions.mpr ⟨h, hb, hD⟩

example (h : c.MatrixConditions) (hD : c.reconstructionPower = 0) :
    ({ c with toleranceSq := 0 }).check = true := c.check_zero_residual h hD

-- The actual rational computation is the squared Frobenius residual, not another norm.
example (h : c.MatrixConditions) :
    (c.reconstructionPower : ℝ) =
      ‖ComplexBinary64.denote c.candidate * ComplexBinary64.denote c.root -
        projectedTrialFrame (ComplexBinary64.denote c.outerFrame)
          (ComplexBinary64.denote c.trials)‖ ^ 2 :=
  c.reconstructionPower_eq_norm_sq h.outer_valid h.trials_valid h.candidate_valid h.root_valid

-- Rank-deficient projected trials reject, irrespective of unprojected trial independence.
example (hRank : (trialProjectionCoefficients (ComplexBinary64.denote c.outerFrame)
    (ComplexBinary64.denote c.trials)).rank < n) : c.check = false :=
  c.check_false_of_projected_rank_loss hRank

-- The zero-budget wrong-frame control uses the actual input-derived frame.
example (hb : c.toleranceSq = 0)
    (hne : ComplexBinary64.denote c.candidate ≠ lowdinInitialFrame
      (ComplexBinary64.denote c.outerFrame) (ComplexBinary64.denote c.trials)) :
    c.check = false := c.check_false_of_zero_budget_wrong_frame hb hne

-- This also directly covers a supplied strictly positive residual at zero budget.
example (hb : c.toleranceSq = 0) (hD : 0 < c.reconstructionPower) : c.check = false := by
  apply c.check_false_of_residual_gt
  simpa only [hb, mul_zero] using hD

-- Preset inclusive-boundary pair: same matrix data, two distinct nonnegative budgets.
example (h : c.MatrixConditions) {bLower bUpper : ℚ}
    (hLower : 0 ≤ bLower) (hlt : bLower < bUpper)
    (hD : c.reconstructionPower = c.floor ^ 2 * bUpper) :
    ({ c with toleranceSq := bUpper }).check = true ∧
      ({ c with toleranceSq := bLower }).check = false :=
  ⟨c.check_at_boundary h (hLower.trans hlt.le) hD, c.check_below_boundary h hlt hD⟩

-- An accepted root reconstructs the ordered trials through the proved Löwdin frame.
example (h : c.check = true) :
    ProjectKoios.BandGauge.Alignment.IsOrthonormalFrame
      (lowdinInitialFrame (ComplexBinary64.denote c.outerFrame)
        (ComplexBinary64.denote c.trials)) ∧
    lowdinInitialFrame (ComplexBinary64.denote c.outerFrame)
      (ComplexBinary64.denote c.trials) * ComplexBinary64.denote c.root =
        projectedTrialFrame (ComplexBinary64.denote c.outerFrame)
          (ComplexBinary64.denote c.trials) := c.lowdin_frame_of_check h
