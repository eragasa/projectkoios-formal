import ProjectKoios.BandGauge.Fourier.Support.WeightedMeshLift
import Lean.Util.CollectAxioms

/-!
Exact controls for supplied weighted lifts, not a lift-selection or numerical reconstruction.
The two theorem families have independent normalization and adjoint-reindexing premises.
-/

open scoped BigOperators Matrix
open ProjectKoios.BandGauge.Fourier.Support

namespace ProjectKoios.Tests.WeightedMeshLift

private noncomputable def grid (j : ℤ) : Unit → ℝ := fun _ => (j : ℝ) / 6
private def shift (b : Fin 2) : Unit → ℤ := fun _ => if b = 0 then 0 else 1
private def lifted (b : Fin 2) : Unit → ℤ := fun i => 0 + 6 * shift b i
private noncomputable def balanced (_ : Fin 2) : ℝ := 1 / 2
private def signedWeights (b : Fin 2) : ℝ := if b = 0 then 2 else -1

-- A prescribed balanced lift preserves every construction-grid sample.
example (j : ℤ) (c : ℂ) :
    (∑ b : Fin 2, ((balanced b : ℂ) * integerLatticePhase (grid j) (lifted b)) • c) =
      integerLatticePhase (grid j) (fun _ : Unit => 0) • c := by
  have h := weightedLift_synthesis_eq_on_uniformMesh
    ({()} : Finset Unit) (fun _ => (Finset.univ : Finset (Fin 2))) (fun _ => c)
    6 (by decide) (fun _ : Unit => j) (fun _ _ => 0) (fun _ b => shift b) (fun _ => balanced)
    (by intro a ha; norm_num [balanced, Fin.sum_univ_two])
  unfold grid lifted
  simpa using h

-- Signed weights are permitted: the premise is an exact per-term unit sum, not positivity.
example (j : ℤ) (c : ℂ) :
    (∑ b : Fin 2, ((signedWeights b : ℂ) * integerLatticePhase (grid j) (lifted b)) • c) =
      integerLatticePhase (grid j) (fun _ : Unit => 0) • c := by
  have h := weightedLift_synthesis_eq_on_uniformMesh
    ({()} : Finset Unit) (fun _ => (Finset.univ : Finset (Fin 2))) (fun _ => c)
    6 (by decide) (fun _ : Unit => j) (fun _ _ => 0) (fun _ b => shift b)
    (fun _ => signedWeights)
    (by intro a ha; norm_num [signedWeights, Fin.sum_univ_two])
  unfold grid lifted
  simpa using h

-- Unit normalization on the mesh does not preserve the chosen off-mesh extension.
example :
    (1 / 2 : ℂ) * integerLatticePhase (fun _ : Unit => 1 / 12) (fun _ => 0) +
      (1 / 2 : ℂ) * integerLatticePhase (fun _ : Unit => 1 / 12) (fun _ => 6) ≠
      integerLatticePhase (fun _ : Unit => 1 / 12) (fun _ => 0) := by
  obtain ⟨_, hperiod, hzero⟩ := oneDimensional_uniformMesh_alias_separates_at_halfStep 6 (by decide)
  have hstep : (1 : ℝ) / (2 * ((6 : ℕ) : ℝ)) = 1 / 12 := by norm_num
  rw [hstep] at hperiod hzero
  norm_num at hperiod hzero
  rw [hperiod, hzero]
  norm_num

private def pairedDisplacement (a : Fin 2) : Unit → ℤ := fun _ => if a = 0 then 3 else -3
private def pairedBlock {n : Type*} (C : Matrix n n ℂ) (a : Fin 2) : Matrix n n ℂ :=
  if a = 0 then C else Cᴴ

-- A supplied adjoint pair works for arbitrary blocks and entry indices, even with
-- nonnormalized negative weights. No Fintype n or Hermiticity of each block is assumed.
example {n : Type*} (C : Matrix n n ℂ) (k : Unit → ℝ) :
    (∑ a : Fin 2, ((-2 : ℂ) * integerLatticePhase k (pairedDisplacement a)) •
      pairedBlock C a).IsHermitian := by
  apply weightedIntegerSynthesis_isHermitian_of_inversionPairing k pairedDisplacement
    (pairedBlock C) (fun _ => -2) (Equiv.swap (0 : Fin 2) 1)
  · intro a
    fin_cases a <;> funext i <;> simp [pairedDisplacement]
  · intro a
    rfl
  · intro a
    fin_cases a <;> simp [pairedBlock]

private def imaginaryBlock : Matrix (Fin 1) (Fin 1) ℂ := !![Complex.I]

-- A self-paired zero displacement still requires a Hermitian block. Normalization alone
-- does not turn this imaginary one-by-one block into a Hermitian matrix.
example (k : Unit → ℝ) :
    ¬ (∑ _a : Unit, ((1 : ℂ) * integerLatticePhase k (fun _ : Unit => 0)) •
      imaginaryBlock).IsHermitian := by
  intro h
  have he := congrArg (fun A : Matrix (Fin 1) (Fin 1) ℂ => (A 0 0).im) h.eq
  norm_num [integerLatticePhase, imaginaryBlock] at he

end ProjectKoios.Tests.WeightedMeshLift

open Lean Meta in
run_cmd do
  let env ← getEnv
  let owner := `ProjectKoios.BandGauge.Fourier.Support.WeightedMeshLift
  let standard : Array Name := #[``propext, ``Classical.choice, ``Quot.sound]
  let mut rows : Array Json := #[]
  let mut proved : Nat := 0
  for (name, info) in env.constants do
    if let some index := env.getModuleIdxFor? name then
      if env.header.moduleNames[index.toNat]! == owner then
        let axioms ← collectAxioms name
        for ax in axioms do
          unless standard.contains ax do throwError "nonstandard axiom {ax} in {name}"
        rows := rows.push <| Json.mkObj [("name", toJson name.toString),
          ("axioms", toJson (axioms.map Name.toString))]
        if ← Lean.Elab.Command.liftTermElabM (isProp info.type) then proved := proved + 1
  unless rows.size > 0 do throwError "weighted-lift owner was not inspected"
  logInfo m!"WEIGHTED_LIFT_AUDIT {Json.compress <| Json.mkObj [
    ("proved_constants_including_private_and_generated", toJson proved), ("rows", toJson rows)]}"
