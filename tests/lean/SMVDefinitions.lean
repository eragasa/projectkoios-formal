import ProjectKoios.Papers.SouzaMarzariVanderbilt2001.Definitions

open scoped BigOperators Matrix
open MeasureTheory

namespace ProjectKoios.Tests.SMVDefinitions

open ProjectKoios.BandGauge.Alignment
open ProjectKoios.BandGauge.Fourier.Torus
open ProjectKoios.Papers.SouzaMarzariVanderbilt2001

-- The normalized Wannier transform sends the zero Bloch-state field to zero.
example (cell : Fin 3 → ℤ) :
    wannierState
      (fun (_ : Fin 1) (_ : NormalizedProductTorus (Fin 3)) => (0 : ℂ)) 0 cell = 0 := by
  simp [wannierState]

-- The identity scalar gauge acts trivially.
example (state : ℤ → ℂ) (momentum : ℤ) :
    scalarGaugeAction (fun _ : ℤ => (1 : unitary ℂ)) state momentum = state momentum := by
  simp [scalarGaugeAction]

-- The identity composite gauge acts on the right and leaves the frame unchanged.
example (frame : ℤ → ComplexFrame (Fin 2) (Fin 1)) (momentum : ℤ) :
    compositeGaugeAction
      (fun _ : ℤ => (1 : Matrix.unitaryGroup (Fin 1) ℂ)) frame momentum =
        frame momentum := by
  simp [compositeGaugeAction, rightUnitaryFrame]

-- The zero Wannier family has zero spread for every supplied measure and coordinate.
example [MeasurableSpace ℝ] (measure : Measure ℝ)
    (position : ℝ → EuclideanSpace ℝ (Fin 3)) :
    totalQuadraticSpread (Band := Fin 2) measure position (fun _ _ => (0 : ℂ)) = 0 := by
  simp [totalQuadraticSpread, wannierSquaredPositionMoment, wannierPositionMean]

-- The named overlap fixes the source orientation from k to k+b.
example (frame : ℤ → ComplexFrame (Fin 2) (Fin 1)) (k b : ℤ) :
    neighborOverlap frame k b = (frame k)ᴴ * frame (k + b) := by
  rfl

-- An empty displacement inventory contributes zero to the finite gauge-invariant spread.
example (weight : ZMod 1 → ℝ) (frame : ZMod 1 → ComplexFrame (Fin 2) (Fin 1)) :
    finiteGaugeInvariantSpread (∅ : Finset (ZMod 1)) weight frame = 0 := by
  simp [finiteGaugeInvariantSpread]

end ProjectKoios.Tests.SMVDefinitions
