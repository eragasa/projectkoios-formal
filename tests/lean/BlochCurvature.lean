module

import ProjectKoios.CondensedMatter.TightBindingChain.Dispersion
import ProjectKoios.BandGauge.Bloch.ScalarHopping
import Mathlib.Analysis.Real.Pi.Bounds
meta import Lean

/-! Exact-model controls and bounded declaration/axiom audit. No runtime calculator,
floating-point backend, source parser or numerical certificate is exercised. -/

open scoped BigOperators Matrix

namespace BlochCurvatureTests

open ProjectKoios.CondensedMatter.Bloch

noncomputable def oneHop (m : ℤ) (c : ℂ) :
    (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ :=
  Finsupp.single (fun _ => m) (fun _ _ => c)

lemma entry_oneHop (m : ℤ) (c : ℂ) :
    _root_.CondensedMatter.Bloch.entry (oneHop m c) 0 0 = Finsupp.single (fun _ => m) c := by
  classical
  ext r
  change (Finsupp.single (fun _ : Fin 1 => m) (fun _ _ : Fin 1 => c) r) 0 0 = _
  by_cases h : (fun _ : Fin 1 => m) = r <;> simp [h]

example (m : ℤ) (c : ℂ) : scalarDispersion (oneHop m c) 0 = c := by
  rw [scalarDispersion_eq_sum, entry_oneHop]
  simp

example (m : ℤ) (c : ℂ) :
    deriv (scalarDispersion (oneHop m c)) 0 = (2 * Real.pi * (m : ℂ) * Complex.I) * c := by
  rw [deriv_scalarDispersion]
  simp [scalarSlope, entry_oneHop]

example (m : ℤ) (c : ℂ) :
    deriv (deriv (scalarDispersion (oneHop m c))) 0 =
      -((2 * Real.pi : ℝ) : ℂ)^2 * (m : ℂ)^2 * c := by
  rw [scalarDispersion_curvature_zero, entry_oneHop]
  simp only [Finsupp.sum_single_index, mul_zero]
  ring

example : deriv (scalarDispersion (oneHop 1 1)) 0 = 2 * Real.pi * Complex.I := by
  rw [deriv_scalarDispersion]
  simp [scalarSlope, entry_oneHop]

example : deriv (scalarDispersion (oneHop (-1) 1)) 0 = -(2 * Real.pi * Complex.I) := by
  rw [deriv_scalarDispersion]
  simp [scalarSlope, entry_oneHop]

example : deriv (deriv (scalarDispersion (oneHop 1 1))) 0 =
    -((2 * Real.pi : ℝ) : ℂ)^2 := by
  rw [scalarDispersion_curvature_zero, entry_oneHop]
  simp

example : deriv (deriv (scalarDispersion (oneHop (-1) 1))) 0 =
    -((2 * Real.pi : ℝ) : ℂ)^2 := by
  rw [scalarDispersion_curvature_zero, entry_oneHop]
  simp

example (k : ℝ) : (scalarDispersion (oneHop 0 Complex.I) k).im = 1 := by
  rw [scalarDispersion_eq_sum, entry_oneHop]
  simp

example : deriv (deriv (fun k => (scalarDispersion (oneHop 1 Complex.I) k).re)) 0 = 0 := by
  rw [re_scalarDispersion_curvature_zero, entry_oneHop]
  simp

lemma entry_zero : _root_.CondensedMatter.Bloch.entry
    (0 : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) 0 0 = 0 := by
  ext r
  change (0 : Matrix (Fin 1) (Fin 1) ℂ) 0 0 = 0
  rfl

example (k : ℝ) : scalarDispersion 0 k = 0 := by
  rw [scalarDispersion_eq_sum, entry_zero]
  simp

example : deriv (deriv (scalarDispersion 0)) 0 = 0 := by
  rw [scalarDispersion_curvature_zero, entry_zero]
  simp

example (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (k : ℝ) :
    deriv (deriv (physicalScalarDispersion T (-2))) k = (1/4 : ℝ) • scalarCurvature T (k/(-2)) := by
  rw [deriv_deriv_physicalScalarDispersion]
  norm_num

example (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) (k : ℝ) :
    deriv (deriv (physicalScalarDispersion T 0)) k = 0 := by
  rw [deriv_deriv_physicalScalarDispersion]
  simp

def chain : _root_.CondensedMatter.TightBindingChain where
  N := 5
  a := 2
  a_pos := by norm_num
  E0 := 3
  t := 7

example : deriv (deriv (fun k =>
    (physicalScalarDispersion
      (ProjectKoios.CondensedMatter.TightBindingChain.latticeHoppings chain)
      (2 * Real.pi / chain.a) k).re)) 0 = 56 := by
  rw [ProjectKoios.CondensedMatter.TightBindingChain.physical_curvature_zero]
  norm_num [chain]

example (T : _root_.CondensedMatter.TightBindingChain) (k : T.QuantaWaveNumber) :
    scalarDispersion (ProjectKoios.CondensedMatter.TightBindingChain.latticeHoppings T)
      ((k : ℝ) * T.a / (2 * Real.pi)) = (T.energyEigenvalue k : ℂ) :=
  ProjectKoios.CondensedMatter.TightBindingChain.scalarDispersion_eq_energyEigenvalue T k

example (T : _root_.CondensedMatter.TightBindingChain) (k : T.QuantaWaveNumber) :
    _root_.CondensedMatter.FiniteBloch.hopping T.hoppingMatrix
      (fun x (_ : Fin 1) => inner ℂ
        (_root_.CondensedMatter.TightBindingChain.localizedState x : T.HilbertSpace)
        (T.energyEigenstate k)) =
    scalarDispersion (ProjectKoios.CondensedMatter.TightBindingChain.latticeHoppings T)
      ((k : ℝ) * T.a / (2 * Real.pi)) •
      (fun x (_ : Fin 1) => inner ℂ
        (_root_.CondensedMatter.TightBindingChain.localizedState x : T.HilbertSpace)
        (T.energyEigenstate k)) :=
  ProjectKoios.CondensedMatter.TightBindingChain.hopping_energyEigenstate_eq_scalarDispersion T k

example : deriv (deriv (scalarDispersion (oneHop 1 1))) 0 ≠ (-1 : ℂ) := by
  rw [scalarDispersion_curvature_zero, entry_oneHop]
  simp only [Finsupp.sum_single_index, mul_zero, Int.cast_one, one_pow, mul_one]
  intro h
  have hr := congrArg Complex.re h
  norm_num [pow_two] at hr
  nlinarith [Real.pi_gt_three]

example : deriv (deriv (scalarDispersion (oneHop 1 1))) 0 ≠
    ((2 * Real.pi : ℝ) : ℂ)^2 := by
  rw [scalarDispersion_curvature_zero, entry_oneHop]
  simp only [Finsupp.sum_single_index, mul_zero, Int.cast_one, one_pow, mul_one]
  intro h
  have hr := congrArg Complex.re h
  norm_num [pow_two] at hr
  nlinarith [Real.pi_pos]

example : scalarDispersion (oneHop 0 1) (1/2) = scalarDispersion (oneHop 2 1) (1/2) := by
  rw [scalarDispersion_eq_sum, scalarDispersion_eq_sum, entry_oneHop, entry_oneHop]
  simp only [Finsupp.sum_single_index, mul_zero, mul_one]
  norm_num only [Int.cast_zero, Int.cast_ofNat, mul_zero, Complex.ofReal_zero,
    Complex.exp_zero]
  calc
    _ = Complex.exp (2 * Real.pi * Complex.I) := by
      rw [Complex.exp_two_pi_mul_I]
      simp
    _ = _ := by congr 1; push_cast; ring

example : deriv (deriv (scalarDispersion (oneHop 0 1))) 0 ≠
    deriv (deriv (scalarDispersion (oneHop 2 1))) 0 := by
  rw [scalarDispersion_curvature_zero, scalarDispersion_curvature_zero,
    entry_oneHop, entry_oneHop]
  simp only [Finsupp.sum_single_index, mul_zero, Int.cast_zero, Int.cast_ofNat,
    mul_one]
  intro h
  have hr := congrArg Complex.re h
  norm_num [pow_two] at hr

open ProjectKoios.BandGauge.Bloch

example (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ)
    (F : Finset (Fin 1 → ℤ)) :
    ‖deriv (deriv (scalarDispersion (T.filter (· ∈ F)))) 0 -
      deriv (deriv (scalarDispersion (T.filter (· ∈ F)))) 0‖ ≤ 0 := by simp

example (T : (Fin 1 → ℤ) →₀ Matrix (Fin 1) (Fin 1) ℂ) :
    deriv (deriv (scalarDispersion (T.filter (· ∈ (∅ : Finset (Fin 1 → ℤ)))))) 0 = 0 := by
  rw [curvature_zero_filter]
  simp

example : retainedIndices (fun i : Fin 3 => (i.val : ℤ) - 1) 1 = Finset.univ := by
  decide +kernel

example (c : Fin 3 → ℂ) :
    (scalarHoppingFamily (fun i : Fin 3 => (i.val : ℤ) - 1) c {0, 1, 2}
      (fun _ => -1)) 0 0 = c 0 := by
  have hm : Function.Injective (fun i : Fin 3 => (i.val : ℤ) - 1) := by
    intro i j h
    apply Fin.ext
    change (i.val : ℤ) - 1 = (j.val : ℤ) - 1 at h
    omega
  simpa using scalarHoppingFamily_at (fun i : Fin 3 => (i.val : ℤ) - 1) c hm
    {0, 1, 2} 0 (by decide +kernel)

-- A duplicate-label constructor sums blocks; extraction cannot omit injectivity.
example : (scalarHoppingFamily (fun _ : Fin 2 => (1 : ℤ)) ![1, 2] Finset.univ
    (fun _ => 1)) 0 0 = 3 := by
  norm_num [scalarHoppingFamily, Fin.sum_univ_two]

example : ¬ Function.Injective (fun _ : Fin 2 => (1 : ℤ)) := by
  intro h
  have he := h (show (1 : ℤ) = 1 from rfl) (a₁ := 0) (a₂ := 1)
  exact (by decide +kernel : (0 : Fin 2) ≠ 1) he

-- Joint source positions matter, independently of exact-addition reassociation.
example : deriv (deriv (scalarDispersion
    (scalarHoppingFamily (fun i : Fin 2 => (i.val : ℤ)) ![1, 2] Finset.univ))) 0 ≠
    deriv (deriv (scalarDispersion
    (scalarHoppingFamily (fun i : Fin 2 => (i.val : ℤ)) ![2, 1] Finset.univ))) 0 := by
  have hm : Function.Injective (fun i : Fin 2 => (i.val : ℤ)) := by
    intro i j h
    apply Fin.ext
    change (i.val : ℤ) = (j.val : ℤ) at h
    exact_mod_cast h
  rw [scalarHoppingFamily_curvature_zero _ _ hm, scalarHoppingFamily_curvature_zero _ _ hm]
  simp [Fin.sum_univ_two, Complex.ext_iff, pow_two]

example : deriv (deriv (scalarDispersion (oneHop 2 1))) 0 =
    -4 * ((2 * Real.pi : ℝ) : ℂ)^2 := by
  rw [scalarDispersion_curvature_zero, entry_oneHop]
  norm_num
  ring

example : deriv (deriv (fun k => (scalarDispersion (oneHop 2 Complex.I) k).re)) 0 = 0 := by
  rw [re_scalarDispersion_curvature_zero, entry_oneHop]
  simp

example : retainedIndices isolatedBandRepresentatives64 1 = {31, 32, 33} :=
  retainedIndices_isolatedBandRepresentatives64_one

example : [isolatedBandRepresentatives64 31, isolatedBandRepresentatives64 32,
    isolatedBandRepresentatives64 33] = [-1, 0, 1] := by decide +kernel

example (c : Fin 64 → ℂ) :
    deriv (deriv (fun k => (scalarDispersion (scalarHoppingFamily isolatedBandRepresentatives64
      c (retainedIndices isolatedBandRepresentatives64 1)) k).re)) 0 =
      -(2 * Real.pi)^2 * ((c 31).re + (c 33).re) :=
  isolatedBand_range_one_re_curvature c

example : retainedIndices isolatedBandRepresentatives64 32 = Finset.univ := by decide +kernel

example (c : Fin 64 → ℂ) :
    ‖deriv (deriv (scalarDispersion (scalarHoppingFamily isolatedBandRepresentatives64 c
      Finset.univ))) 0 - deriv (deriv (scalarDispersion (scalarHoppingFamily
      isolatedBandRepresentatives64 c (retainedIndices isolatedBandRepresentatives64 1)))) 0‖ ≤
    (2 * Real.pi)^2 * ∑ i ∈ Finset.univ.filter (fun i => (1 : ℤ) < |isolatedBandRepresentatives64 i|),
      (isolatedBandRepresentatives64 i : ℝ)^2 * ‖c i‖ :=
  range_curvature_error_le _ _ strictMono_isolatedBandRepresentatives64 1

example (c : Fin 64 → ℂ) :
    |deriv (deriv (fun k => (scalarDispersion
      (scalarHoppingFamily isolatedBandRepresentatives64 c Finset.univ) k).re)) 0 -
      deriv (deriv (fun k => (scalarDispersion
      (scalarHoppingFamily isolatedBandRepresentatives64 c
        (retainedIndices isolatedBandRepresentatives64 1)) k).re)) 0| ≤
    (2 * Real.pi)^2 * ∑ i ∈ Finset.univ.filter (fun i => (1 : ℤ) < |isolatedBandRepresentatives64 i|),
      (isolatedBandRepresentatives64 i : ℝ)^2 * ‖c i‖ :=
  range_re_curvature_error_le _ _ strictMono_isolatedBandRepresentatives64 1

end BlochCurvatureTests

open Lean Meta in
run_cmd do
  let env ← getEnv
  let own : Array Name := #[`ProjectKoios.CondensedMatter.Bloch.ScalarDispersion,
    `ProjectKoios.CondensedMatter.TightBindingChain.Dispersion,
    `ProjectKoios.BandGauge.Bloch.ScalarHopping]
  let standard : Array Name := #[``propext, ``Classical.choice, ``Quot.sound]
  let mut rows : Array Json := #[]
  let mut proved : Nat := 0
  for moduleName in env.header.moduleNames do
    if [`SciLean, `LeanBLAS, `FloatLib, `LeanCert].any (·.isPrefixOf moduleName) then
      throwError "numerical execution/certificate module in exact-model bridge: {moduleName}"
  for (name, _) in env.constants do
    if let some index := env.getModuleIdxFor? name then
      let owner := env.header.moduleNames[index.toNat]!
      if own.contains owner || (`Physlib.CondensedMatter).isPrefixOf owner ||
          (`PhyslibAlpha.CondensedMatter).isPrefixOf owner then
        let axioms ← collectAxioms name
        for ax in axioms do
          unless standard.contains ax do throwError "nonstandard axiom {ax} in {name}"
        rows := rows.push <| Json.mkObj [("name", toJson name.toString),
          ("module", toJson owner.toString), ("axioms", toJson (axioms.map Name.toString))]
        if own.contains owner && name.toString.startsWith "ProjectKoios." then
          if let some info := env.find? name then
            if ← Lean.Elab.Command.liftTermElabM (isProp info.type) then proved := proved + 1
  unless proved == 48 do throwError "unexpected proved-constant count including helpers: {proved}"
  logInfo m!"BLOCH_CURVATURE_AUDIT {Json.compress <| Json.mkObj [
    ("new_proved_constants_including_helpers", toJson proved), ("rows", toJson rows)]}"
