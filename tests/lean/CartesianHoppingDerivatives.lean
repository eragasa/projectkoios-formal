import ProjectKoios.CondensedMatter.Bloch.CartesianHoppingDerivatives

/-! Exact controls for the sign, a mixed component, and equal onsite values with unequal curvature. -/

open ProjectKoios.CondensedMatter.Bloch

namespace ProjectKoios.Tests.CartesianHoppingDerivatives

private def pairR (r : Bool) (_ : Unit) : ℝ := if r then 2 else -2
private noncomputable def halfHopping (_ : Bool) : Matrix Unit Unit ℂ := fun _ _ => (1 : ℂ)/2
private def origin : Unit → ℝ := 0

example : cartesianHoppingSymbol Finset.univ pairR halfHopping origin () () = 1 := by
  norm_num [cartesianHoppingSymbol, cartesianHoppingPhase, halfHopping, origin, Matrix.sum_apply,
    Matrix.smul_apply]

example : deriv (fun t : ℝ =>
    cartesianHoppingSymbol Finset.univ pairR halfHopping (origin + Pi.single () t) () ()) 0 = 0 := by
  rw [deriv_cartesianHoppingSymbol_entry]
  simp [cartesianHoppingSymbol, cartesianHoppingPhase, pairR, halfHopping, origin,
    Matrix.sum_apply, Matrix.smul_apply]

example : deriv (fun t : ℝ => deriv (fun u : ℝ => cartesianHoppingSymbol Finset.univ pairR
    halfHopping ((origin + Pi.single () t) + Pi.single () u) () ()) 0) 0 = -4 := by
  rw [deriv_cartesianHoppingSymbol_mixed_entry]
  norm_num [cartesianHoppingSymbol, cartesianHoppingPhase, pairR, halfHopping, origin,
    Matrix.sum_apply, Matrix.smul_apply]

example : deriv (fun t : ℝ => deriv (fun u : ℝ =>
    cartesianHoppingSymbol ({()} : Finset Unit) (fun (_ : Unit) (a : Bool) => if a then 2 else 3)
      (fun _ => (1 : Matrix Unit Unit ℂ)) (((0 : Bool → ℝ) + Pi.single false t) +
        Pi.single true u) () ()) 0) 0 = -6 := by
  rw [deriv_cartesianHoppingSymbol_mixed_entry]
  norm_num [cartesianHoppingSymbol, cartesianHoppingPhase, Matrix.sum_apply, Matrix.smul_apply]

end ProjectKoios.Tests.CartesianHoppingDerivatives
